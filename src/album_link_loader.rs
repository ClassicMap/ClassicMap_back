//! 비교 영상 → 앨범·트랙 연결 적재기.
//!
//! 입력은 둘이다.
//! - 연결 파일(`links.jsonl`): 매처·검수가 낸 영상별 제안 한 줄씩
//! - 애플뮤직 스냅숏(`catalog.jsonl` + `catalog.jsonl.manifest.json`): `fetch_album_link_catalog` 가 받은 앨범·트랙
//!
//! 처리
//! 1. 영상(performance_sources)은 id 로 찾고 YouTube 영상 id 가 같은지 맞대 본다(다르면 입력 오류).
//! 2. `PUBLISH` 제안: 앨범이 DB 에 없으면 스냅숏으로 넣고(같은 애플 앨범 줄이 있으면 넣지 않음), 트랙을 넣은 뒤
//!    판·트랙이 정해지면 PUBLISHED(영상의 대표), 못 정하면 APPROVED 로 둔다.
//!    같은 애플 앨범이 DB 에 여러 줄이면 우리 연주자가 참여자로 든 줄을 고르고, 빠진 연주자는 참여자로 더한다.
//! 3. `REVIEW` 제안: REVIEW_REQUIRED 로 둔다. 앨범이 DB 에 있으면 판·트랙만 찾아 채운다(앨범은 새로 넣지 않음).
//! 4. 사람이 손댄 줄(검수 시각이 있거나 REJECTED)은 바꾸지 않는다.
//! 5. 그 밖의 APPROVED 줄(검수에서 승인했지만 앨범이 없던 줄)도 스냅숏에 앨범이 있으면 넣고 공개한다.
//!
//! 첫 SQL 전에 모든 줄을 검증하고 한 트랜잭션으로 넣는다. 같은 입력을 다시 넣으면 바뀌는 것이 없다.

use serde::{Deserialize, Serialize};
use serde_json::Value;
use sqlx::{MySql, Transaction};
use std::{
    collections::{HashMap, HashSet},
    fmt, fs,
    path::{Path, PathBuf},
};

use crate::album_link::catalog::{parse_catalog, verify_manifest, Catalog};
use crate::album_link::store::{self, is_apple_id, StoredLink, MATCH_METHODS};
use crate::db::DbPool;

pub const PROPOSALS: [&str; 2] = ["PUBLISH", "REVIEW"];
const MAX_VIDEO_ID_LEN: usize = 255;

#[derive(Debug, Clone)]
pub struct AlbumLinkLoadOptions {
    pub input_path: PathBuf,
    /// 없으면 DB 에 이미 있는 앨범·트랙으로만 잇는다
    pub catalog_path: Option<PathBuf>,
    pub dry_run: bool,
    pub limit: Option<usize>,
    pub run_id: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize, Serialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct AlbumLinkRecord {
    pub video_id: String,
    pub performance_source_id: u64,
    pub apple_album_id: String,
    #[serde(default)]
    pub apple_track_id: Option<String>,
    /// 매처가 고른 앨범 줄. 같은 애플 앨범 줄 가운데 하나여야 한다(아니면 입력 오류)
    #[serde(default)]
    pub recording_id: Option<i32>,
    /// 크레딧이 없는 영상일 때만 쓰는 연주자
    #[serde(default)]
    pub artist_id: Option<i32>,
    pub proposal: String,
    pub match_method: String,
    pub evidence: Value,
}

impl AlbumLinkRecord {
    pub fn validate(&self) -> Result<(), String> {
        if self.video_id.is_empty() || self.video_id.len() > MAX_VIDEO_ID_LEN {
            return Err("videoId 는 1~255자여야 함".to_string());
        }
        if self.performance_source_id == 0 {
            return Err("performanceSourceId 는 양수여야 함".to_string());
        }
        if !is_apple_id(&self.apple_album_id) {
            return Err("appleAlbumId 는 숫자여야 함".to_string());
        }
        if let Some(track) = &self.apple_track_id {
            if !is_apple_id(track) {
                return Err("appleTrackId 는 숫자여야 함".to_string());
            }
        }
        if self.recording_id.is_some_and(|id| id <= 0) || self.artist_id.is_some_and(|id| id <= 0) {
            return Err("recordingId·artistId 는 양수여야 함".to_string());
        }
        if !PROPOSALS.contains(&self.proposal.as_str()) {
            return Err(format!(
                "proposal 은 {} 중 하나여야 함",
                PROPOSALS.join("·")
            ));
        }
        if !MATCH_METHODS.contains(&self.match_method.as_str()) {
            return Err(format!(
                "matchMethod 는 {} 중 하나여야 함",
                MATCH_METHODS.join("·")
            ));
        }
        if !self.evidence.is_object() {
            return Err("evidence 는 객체여야 함".to_string());
        }
        Ok(())
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AlbumLinkMutationCounts {
    pub links_inserted: u64,
    pub links_updated: u64,
    pub recordings_inserted: u64,
    pub tracks_inserted: u64,
    pub tracks_updated: u64,
    pub contributors_inserted: u64,
    pub platform_links_inserted: u64,
    pub approved_promoted: u64,
    pub total: u64,
}

impl AlbumLinkMutationCounts {
    fn finish(mut self) -> Self {
        self.total = self.links_inserted
            + self.links_updated
            + self.recordings_inserted
            + self.tracks_inserted
            + self.tracks_updated
            + self.contributors_inserted
            + self.platform_links_inserted
            + self.approved_promoted;
        self
    }

    fn add_album(&mut self, write: store::AlbumWrite) {
        self.recordings_inserted += u64::from(write.recording_inserted);
        self.contributors_inserted += write.contributors_inserted;
        self.platform_links_inserted += write.platform_links_inserted;
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AlbumLinkStatusCounts {
    pub published: usize,
    pub approved: usize,
    pub review_required: usize,
    pub kept_reviewed: usize,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AlbumLinkNote {
    pub video_id: String,
    pub apple_album_id: String,
    pub code: &'static str,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AlbumLinkLoadReport {
    pub status: &'static str,
    pub input_path: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub catalog_path: Option<String>,
    pub row_count: usize,
    pub catalog_album_count: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub statuses: AlbumLinkStatusCounts,
    pub mutations: AlbumLinkMutationCounts,
    pub planned_mutations: AlbumLinkMutationCounts,
    /// 줄을 넣지 못했거나(SOURCE_NOT_FOUND) 공개를 기다리는 까닭(ALBUM_NOT_IN_CATALOG 등)
    pub notes: Vec<AlbumLinkNote>,
}

#[derive(Debug)]
pub enum AlbumLinkLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl AlbumLinkLoadError {
    pub const fn code(&self) -> &'static str {
        match self {
            Self::Input { code, .. } => code,
            Self::Database(_) => "DATABASE_ERROR",
        }
    }

    pub const fn line(&self) -> Option<usize> {
        match self {
            Self::Input { line, .. } => *line,
            Self::Database(_) => None,
        }
    }

    pub const fn exit_code(&self) -> i32 {
        match self {
            Self::Input { .. } => 2,
            Self::Database(_) => 3,
        }
    }

    fn input(code: &'static str, message: impl Into<String>, line: Option<usize>) -> Self {
        Self::Input {
            code,
            message: message.into(),
            line,
        }
    }
}

impl fmt::Display for AlbumLinkLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for AlbumLinkLoadError {}

impl From<sqlx::Error> for AlbumLinkLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// 연결 파일을 읽어 검증한다. 같은 (영상, 앨범) 이나 한 영상의 PUBLISH 두 줄은 거부한다
pub fn parse_records(
    text: &str,
    limit: Option<usize>,
) -> Result<Vec<(usize, AlbumLinkRecord)>, AlbumLinkLoadError> {
    let mut records = Vec::new();
    let mut keys = HashSet::new();
    let mut published_sources = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: AlbumLinkRecord = serde_json::from_str(line).map_err(|error| {
            AlbumLinkLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        record.validate().map_err(|message| {
            AlbumLinkLoadError::input("INVALID_LINK", message, Some(line_number))
        })?;
        if !keys.insert((record.performance_source_id, record.apple_album_id.clone())) {
            return Err(AlbumLinkLoadError::input(
                "DUPLICATE_LINK",
                "같은 영상·앨범이 두 번 나옴",
                Some(line_number),
            ));
        }
        if record.proposal == "PUBLISH" && !published_sources.insert(record.performance_source_id) {
            return Err(AlbumLinkLoadError::input(
                "DUPLICATE_PUBLISH",
                "한 영상에 PUBLISH 제안이 두 줄",
                Some(line_number),
            ));
        }
        records.push((line_number, record));
    }
    if let Some(limit) = limit {
        if records.len() > limit {
            return Err(AlbumLinkLoadError::input(
                "LIMIT_EXCEEDED",
                format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                None,
            ));
        }
    }
    Ok(records)
}

/// 스냅숏과 manifest(`<catalog>.manifest.json`)를 읽고 SHA-256 을 맞대 본다
pub fn read_catalog(path: &Path) -> Result<Catalog, AlbumLinkLoadError> {
    let bytes = fs::read(path).map_err(|error| {
        AlbumLinkLoadError::input(
            "CATALOG_READ_ERROR",
            format!("스냅숏을 읽을 수 없음: {error}"),
            None,
        )
    })?;
    let manifest_path = manifest_path(path);
    let manifest = fs::read_to_string(&manifest_path).map_err(|error| {
        AlbumLinkLoadError::input(
            "CATALOG_MANIFEST_MISSING",
            format!(
                "manifest({}) 를 읽을 수 없음: {error}",
                manifest_path.display()
            ),
            None,
        )
    })?;
    verify_manifest(&bytes, &manifest)
        .map_err(|message| AlbumLinkLoadError::input("CATALOG_MANIFEST_MISMATCH", message, None))?;
    let text = String::from_utf8(bytes).map_err(|_| {
        AlbumLinkLoadError::input("CATALOG_READ_ERROR", "스냅숏이 UTF-8 이 아님", None)
    })?;
    parse_catalog(&text).map_err(|(message, line)| {
        AlbumLinkLoadError::input("INVALID_CATALOG", message, Some(line))
    })
}

pub fn manifest_path(catalog_path: &Path) -> PathBuf {
    let mut name = catalog_path.as_os_str().to_owned();
    name.push(".manifest.json");
    PathBuf::from(name)
}

#[derive(Debug, sqlx::FromRow)]
struct SourceRow {
    provider: String,
    provider_video_id: String,
}

struct Resolved {
    recording: Option<i32>,
    track: Option<u64>,
    note: Option<&'static str>,
}

struct Run<'a> {
    catalog: &'a Catalog,
    planned: AlbumLinkMutationCounts,
    statuses: AlbumLinkStatusCounts,
    notes: Vec<AlbumLinkNote>,
    unchanged: usize,
    touched: HashSet<u64>,
}

pub struct AlbumLinkLoader;

impl AlbumLinkLoader {
    pub async fn load(
        pool: &DbPool,
        options: &AlbumLinkLoadOptions,
    ) -> Result<AlbumLinkLoadReport, AlbumLinkLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            AlbumLinkLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options.limit)?;
        let catalog = match &options.catalog_path {
            Some(path) => read_catalog(path)?,
            None => Catalog::empty(),
        };

        let mut transaction = pool.begin().await?;
        let mut run = Run {
            catalog: &catalog,
            planned: AlbumLinkMutationCounts::default(),
            statuses: AlbumLinkStatusCounts::default(),
            notes: Vec::new(),
            unchanged: 0,
            touched: HashSet::new(),
        };
        for (line, record) in &records {
            Self::load_record(&mut transaction, &mut run, *line, record).await?;
        }
        Self::promote_approved(&mut transaction, &mut run).await?;

        let planned = run.planned.clone().finish();
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            AlbumLinkMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };
        Ok(AlbumLinkLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            catalog_path: options
                .catalog_path
                .as_ref()
                .map(|path| path.to_string_lossy().into_owned()),
            row_count: records.len(),
            catalog_album_count: catalog.albums.len(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            unchanged: run.unchanged,
            statuses: run.statuses,
            mutations,
            planned_mutations: planned,
            notes: run.notes,
        })
    }

    async fn load_record(
        transaction: &mut Transaction<'_, MySql>,
        run: &mut Run<'_>,
        line: usize,
        record: &AlbumLinkRecord,
    ) -> Result<(), AlbumLinkLoadError> {
        let note = |code| AlbumLinkNote {
            video_id: record.video_id.clone(),
            apple_album_id: record.apple_album_id.clone(),
            code,
        };
        let source = sqlx::query_as::<_, SourceRow>(
            "SELECT CAST(provider AS CHAR CHARACTER SET utf8mb4) AS provider,
                    CAST(provider_video_id AS CHAR CHARACTER SET utf8mb4) AS provider_video_id
             FROM performance_sources WHERE id = ? FOR UPDATE",
        )
        .bind(record.performance_source_id)
        .fetch_optional(&mut **transaction)
        .await?;
        let Some(source) = source else {
            run.notes.push(note("SOURCE_NOT_FOUND"));
            return Ok(());
        };
        if source.provider != "youtube" || source.provider_video_id != record.video_id {
            return Err(AlbumLinkLoadError::input(
                "SOURCE_MISMATCH",
                format!(
                    "performanceSourceId {} 는 {}:{} 영상임(입력 {})",
                    record.performance_source_id,
                    source.provider,
                    source.provider_video_id,
                    record.video_id
                ),
                Some(line),
            ));
        }

        let existing = store::link_by_key(
            transaction,
            record.performance_source_id,
            &record.apple_album_id,
        )
        .await?;
        // 사람이 손댄 줄은 그대로 둔다. 승인했지만 앨범을 기다리는 줄은 아래 공개 단계가 맡는다
        if existing.as_ref().is_some_and(StoredLink::reviewed_by_human) {
            run.statuses.kept_reviewed += 1;
            return Ok(());
        }

        let mut artists = store::primary_artists(transaction, record.performance_source_id).await?;
        if artists.is_empty() {
            if let Some(artist_id) = record.artist_id {
                if store::artist_exists(transaction, artist_id).await? {
                    artists.push(artist_id);
                }
            }
        }

        let publish = record.proposal == "PUBLISH";
        let rows = store::recordings_of_album(transaction, &record.apple_album_id).await?;
        if let Some(hint) = record.recording_id {
            if !rows.is_empty() && !rows.contains(&hint) {
                return Err(AlbumLinkLoadError::input(
                    "RECORDING_MISMATCH",
                    format!(
                        "recordingId {hint} 는 애플 앨범 {} 의 줄({rows:?})이 아님",
                        record.apple_album_id
                    ),
                    Some(line),
                ));
            }
        }
        let resolved = Self::resolve(
            transaction,
            run,
            &record.apple_album_id,
            record.apple_track_id.as_deref(),
            record.recording_id,
            &artists,
            publish,
        )
        .await?;
        if let Some(code) = resolved.note {
            run.notes.push(note(code));
        }

        let published = publish
            && resolved.recording.is_some()
            && (record.apple_track_id.is_none() || resolved.track.is_some());
        let status = match (publish, published) {
            (true, true) => "PUBLISHED",
            (true, false) => "APPROVED",
            (false, _) => "REVIEW_REQUIRED",
        };
        let mut primary = false;
        if published {
            let other = store::other_primary(
                transaction,
                record.performance_source_id,
                existing.as_ref().map(|link| link.id),
            )
            .await?;
            if other.is_some() {
                run.notes.push(note("OTHER_PRIMARY_KEPT"));
            } else {
                primary = true;
            }
            if let Some(recording_id) = resolved.recording {
                run.planned.contributors_inserted +=
                    store::ensure_contributors(transaction, recording_id, &artists).await?;
            }
        }
        match status {
            "PUBLISHED" => run.statuses.published += 1,
            "APPROVED" => run.statuses.approved += 1,
            _ => run.statuses.review_required += 1,
        }

        let wanted = (
            record.apple_track_id.clone(),
            resolved.recording,
            resolved.track,
            status.to_string(),
            record.match_method.clone(),
            record.evidence.clone(),
            primary,
        );
        match existing {
            Some(existing) => {
                run.touched.insert(existing.id);
                let stored = (
                    existing.apple_track_id.clone(),
                    existing.recording_id,
                    existing.track_id,
                    existing.link_status.clone(),
                    existing.match_method.clone(),
                    existing.evidence.0.clone(),
                    existing.is_primary,
                );
                if stored == wanted {
                    run.unchanged += 1;
                } else {
                    sqlx::query(
                        "UPDATE performance_source_album_links
                         SET apple_track_id = ?, recording_id = ?, track_id = ?, link_status = ?,
                             match_method = ?, evidence = ?, is_primary = ?
                         WHERE id = ?",
                    )
                    .bind(&wanted.0)
                    .bind(wanted.1)
                    .bind(wanted.2)
                    .bind(&wanted.3)
                    .bind(&wanted.4)
                    .bind(sqlx::types::Json(&wanted.5))
                    .bind(wanted.6)
                    .bind(existing.id)
                    .execute(&mut **transaction)
                    .await?;
                    run.planned.links_updated += 1;
                }
            }
            None => {
                let inserted = sqlx::query(
                    "INSERT INTO performance_source_album_links
                         (performance_source_id, apple_album_id, apple_track_id, recording_id, track_id,
                          link_status, match_method, evidence, is_primary)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
                )
                .bind(record.performance_source_id)
                .bind(&record.apple_album_id)
                .bind(&wanted.0)
                .bind(wanted.1)
                .bind(wanted.2)
                .bind(&wanted.3)
                .bind(&wanted.4)
                .bind(sqlx::types::Json(&wanted.5))
                .bind(wanted.6)
                .execute(&mut **transaction)
                .await?;
                run.touched.insert(inserted.last_insert_id());
                run.planned.links_inserted += 1;
            }
        }
        Ok(())
    }

    /// 판·트랙 찾기. `insert` 면 DB 에 없는 앨범을 스냅숏으로 넣는다. 트랙은 앨범 줄이 있으면 스냅숏으로 채운다
    async fn resolve(
        transaction: &mut Transaction<'_, MySql>,
        run: &mut Run<'_>,
        apple_album_id: &str,
        apple_track_id: Option<&str>,
        hint: Option<i32>,
        artists: &[i32],
        insert: bool,
    ) -> Result<Resolved, AlbumLinkLoadError> {
        let catalog_album = run.catalog.albums.get(apple_album_id);
        let mut rows = store::recordings_of_album(transaction, apple_album_id).await?;
        let mut note = None;
        if rows.is_empty() {
            match (insert, catalog_album, artists.first()) {
                (false, _, _) => {}
                (true, None, _) => note = Some("ALBUM_NOT_IN_CATALOG"),
                (true, Some(album), _) if album.row.is_none() => note = Some("ALBUM_UNUSABLE"),
                (true, Some(_), None) => note = Some("NO_PERFORMER_FOR_NEW_ALBUM"),
                (true, Some(album), Some(artist_id)) => {
                    if let Some((recording_id, write)) =
                        store::insert_album(transaction, album, *artist_id, &run.catalog.storefront)
                            .await?
                    {
                        run.planned.add_album(write);
                        rows.push(recording_id);
                    }
                }
            }
        }
        let recording = match hint.filter(|id| rows.contains(id)) {
            Some(id) => Some(id),
            None => store::pick_recording(transaction, &rows, artists).await?,
        };
        let mut track = None;
        if let Some(recording_id) = recording {
            if let Some(album) = catalog_album {
                let (inserted, updated) =
                    store::upsert_tracks(transaction, recording_id, &album.tracks).await?;
                run.planned.tracks_inserted += inserted;
                run.planned.tracks_updated += updated;
            }
            if let Some(apple_track) = apple_track_id {
                track = store::track_id(transaction, recording_id, apple_track).await?;
                if track.is_none() && note.is_none() {
                    note = Some("TRACK_NOT_LOADED");
                }
            }
        }
        Ok(Resolved {
            recording,
            track,
            note,
        })
    }

    /// 검수에서 승인했지만 앨범·트랙이 없어 기다리던 줄을 스냅숏으로 공개한다
    async fn promote_approved(
        transaction: &mut Transaction<'_, MySql>,
        run: &mut Run<'_>,
    ) -> Result<(), AlbumLinkLoadError> {
        let waiting: Vec<StoredLink> = store::approved_links(transaction)
            .await?
            .into_iter()
            .filter(|link| !run.touched.contains(&link.id))
            .collect();
        let mut by_source: HashMap<u64, Vec<i32>> = HashMap::new();
        for link in waiting {
            let artists = match by_source.get(&link.performance_source_id) {
                Some(artists) => artists.clone(),
                None => {
                    let artists =
                        store::primary_artists(transaction, link.performance_source_id).await?;
                    by_source.insert(link.performance_source_id, artists.clone());
                    artists
                }
            };
            let resolved = Self::resolve(
                transaction,
                run,
                &link.apple_album_id,
                link.apple_track_id.as_deref(),
                link.recording_id,
                &artists,
                true,
            )
            .await?;
            let ready = resolved.recording.is_some()
                && (link.apple_track_id.is_none() || resolved.track.is_some());
            if !ready {
                if resolved.recording != link.recording_id || resolved.track != link.track_id {
                    sqlx::query(
                        "UPDATE performance_source_album_links SET recording_id = ?, track_id = ? WHERE id = ?",
                    )
                    .bind(resolved.recording)
                    .bind(resolved.track)
                    .bind(link.id)
                    .execute(&mut **transaction)
                    .await?;
                    run.planned.links_updated += 1;
                }
                continue;
            }
            let primary =
                store::other_primary(transaction, link.performance_source_id, Some(link.id))
                    .await?
                    .is_none();
            if let Some(recording_id) = resolved.recording {
                run.planned.contributors_inserted +=
                    store::ensure_contributors(transaction, recording_id, &artists).await?;
            }
            sqlx::query(
                "UPDATE performance_source_album_links
                 SET recording_id = ?, track_id = ?, link_status = 'PUBLISHED', is_primary = ?
                 WHERE id = ?",
            )
            .bind(resolved.recording)
            .bind(resolved.track)
            .bind(primary)
            .bind(link.id)
            .execute(&mut **transaction)
            .await?;
            run.planned.approved_promoted += 1;
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const LINE: &str = r#"{"videoId":"06-puNWFuMQ","performanceSourceId":12,"appleAlbumId":"1452366102","appleTrackId":"1452366107","recordingId":4056,"artistId":41,"proposal":"PUBLISH","matchMethod":"topic_edition_track","evidence":{"why":"같은 판"}}"#;

    #[test]
    fn valid_line_is_parsed() {
        let records = parse_records(LINE, None).expect("입력");
        assert_eq!(records[0].0, 1);
        assert_eq!(records[0].1.apple_track_id.as_deref(), Some("1452366107"));
    }

    #[test]
    fn optional_fields_can_be_left_out() {
        let line = r#"{"videoId":"v","performanceSourceId":1,"appleAlbumId":"1","proposal":"REVIEW","matchMethod":"other_edition","evidence":{}}"#;
        let records = parse_records(line, None).expect("입력");
        assert!(records[0].1.recording_id.is_none());
    }

    #[test]
    fn bad_values_are_rejected() {
        assert!(parse_records(&LINE.replace("\"PUBLISH\"", "\"AUTO\""), None).is_err());
        assert!(parse_records(&LINE.replace("topic_edition_track", "name_only"), None).is_err());
        assert!(parse_records(&LINE.replace("\"1452366102\"", "\"14a\""), None).is_err());
        assert!(parse_records(&LINE.replace("{\"why\":\"같은 판\"}", "[]"), None).is_err());
        assert!(parse_records(&LINE.replacen('{', r#"{"extra":1,"#, 1), None).is_err());
        assert!(parse_records(
            &LINE.replace("\"performanceSourceId\":12", "\"performanceSourceId\":0"),
            None
        )
        .is_err());
    }

    #[test]
    fn duplicates_and_limit_are_rejected() {
        assert!(parse_records(&format!("{LINE}\n{LINE}"), None).is_err());
        let other_album = LINE.replace("1452366102", "999");
        assert!(parse_records(&format!("{LINE}\n{other_album}"), None).is_err());
        let other_review = other_album.replace("\"PUBLISH\"", "\"REVIEW\"");
        assert!(parse_records(&format!("{LINE}\n{other_review}"), None).is_ok());
        assert!(parse_records(LINE, Some(0)).is_err());
    }

    #[test]
    fn manifest_sits_next_to_catalog() {
        assert_eq!(
            manifest_path(Path::new("/x/catalog.jsonl")),
            PathBuf::from("/x/catalog.jsonl.manifest.json")
        );
    }
}
