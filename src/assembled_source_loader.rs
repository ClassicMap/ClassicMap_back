//! 이어 붙인 원본 적재기.
//!
//! 같은 녹음의 악장 트랙(YouTube 앨범 트랙)을 파일 하나로 이은 것을 「새 원본」으로 넣는다.
//! 입력 JSONL(`assembled-sources.jsonl`)의 한 줄이 이어 붙인 원본 하나다.
//!
//! - `performance_sources`: provider `classicmap_assembled`, provider_video_id 는 `__a` + 소문자
//!   16진 8자(11자). 클리퍼와 클립 키가 YouTube id 와 같은 꼴로 받는다. 권리는 다른 후보처럼
//!   `unknown` 으로 넣고, 연주 발행 차례(`seed_publish.sh`)가 바꾼다.
//! - `assembled_source_items`: 조각마다 한 행(어느 트랙의 어디를, 이은 파일의 어디에).
//! - 첫 SQL 전에 모든 줄을 검증하고 한 트랙잭션에서 넣는다. 같은 입력을 다시 넣으면 바뀌는 것이
//!   없다(두 번째 dry-run 계획 0).
//! - 이미 있는 원본의 내용이 입력과 다르면, 그 원본에 연주가 하나도 없을 때만 고친다. 연주가 있으면
//!   거부한다(발행된 띠의 시각이 조각 위치에 기대고 있다).
//! - 확신도 LOW 는 받지 않는다(잇지 않는다). MEDIUM 은 근거에 `humanReviewed: true` 가 있어야 한다.

use serde::{Deserialize, Serialize};
use serde_json::Value;
use sqlx::{FromRow, MySql, Transaction};
use std::{collections::HashSet, fmt, fs, path::PathBuf};

use crate::db::DbPool;

/// 이어 붙인 원본의 provider 값
pub const ASSEMBLED_PROVIDER: &str = "classicmap_assembled";
/// 원본 길이(초 단위 × 1000)와 조각 끝을 맞대는 오차. 원본 파일 적재기와 같다
pub const ASSEMBLED_DURATION_TOLERANCE_MS: u32 = 2_000;
const MAX_ITEMS: usize = 64;

/// `__a` + 소문자 16진 8자. YouTube id 와 같은 11자 꼴이라 클리퍼·클립 키 검사를 그대로 지난다
pub fn is_assembled_video_id(value: &str) -> bool {
    value.len() == 11
        && value.starts_with("__a")
        && value[3..]
            .bytes()
            .all(|byte| byte.is_ascii_digit() || (b'a'..=b'f').contains(&byte))
}

fn is_youtube_video_id(value: &str) -> bool {
    value.len() == 11
        && value
            .bytes()
            .all(|byte| byte.is_ascii_alphanumeric() || byte == b'_' || byte == b'-')
}

/// 원본 파일·원본 구간을 받을 수 있는 원본인지. YouTube 원본과 이어 붙인 원본만 받는다
pub fn is_media_source(provider: &str, provider_video_id: &str) -> bool {
    provider == "youtube"
        || (provider == ASSEMBLED_PROVIDER && is_assembled_video_id(provider_video_id))
}

/// 이어 붙인 원본의 `source_url`. 조각 영상을 차례로 트는 YouTube 주소다
pub fn assembled_source_url(video_ids: &[&str]) -> String {
    format!(
        "https://www.youtube.com/watch_videos?video_ids={}",
        video_ids.join(",")
    )
}

#[derive(Debug, Clone)]
pub struct AssembledSourceLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    /// 입력이 이 줄 수를 넘으면 적재하지 않는다
    pub limit: Option<usize>,
    pub run_id: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct AssembledItemRecord {
    pub order: u16,
    pub provider: String,
    pub video_id: String,
    #[serde(default)]
    pub piece_part_id: Option<u64>,
    pub track_start_ms: u32,
    pub track_end_ms: u32,
    pub assembled_start_ms: u32,
    pub assembled_end_ms: u32,
    /// 트랙 하나의 근거(제목·앨범·채널·소리 점검 값)
    pub evidence: Value,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct AssembledSourceRecord {
    pub assembled_video_id: String,
    pub piece_id: i32,
    pub source_url: String,
    pub duration_ms: u32,
    pub confidence: String,
    pub items: Vec<AssembledItemRecord>,
}

impl AssembledSourceRecord {
    fn validate(&self) -> Result<(), String> {
        if !is_assembled_video_id(&self.assembled_video_id) {
            return Err("assembledVideoId 는 `__a` + 소문자 16진 8자여야 함".to_string());
        }
        if self.piece_id <= 0 {
            return Err("pieceId 는 양의 정수여야 함".to_string());
        }
        if self.confidence != "HIGH" && self.confidence != "MEDIUM" {
            return Err("confidence 는 HIGH 또는 MEDIUM 이어야 함(LOW 는 잇지 않음)".to_string());
        }
        if self.items.len() < 2 || self.items.len() > MAX_ITEMS {
            return Err(format!("items 는 2~{MAX_ITEMS}개여야 함"));
        }
        let mut videos = HashSet::new();
        let mut expected_start = 0_u32;
        for (index, item) in self.items.iter().enumerate() {
            let at = index + 1;
            if usize::from(item.order) != at {
                return Err(format!(
                    "items[{index}].order 는 {at} 이어야 함(1부터 차례대로)"
                ));
            }
            if item.provider != "youtube" || !is_youtube_video_id(&item.video_id) {
                return Err(format!("items[{index}] 는 YouTube 영상 id 11자여야 함"));
            }
            if is_assembled_video_id(&item.video_id) {
                return Err(format!(
                    "items[{index}] 에 이어 붙인 원본 id 를 넣을 수 없음"
                ));
            }
            if !videos.insert(item.video_id.as_str()) {
                return Err(format!(
                    "items[{index}].videoId {} 가 두 번 나옴",
                    item.video_id
                ));
            }
            if item.piece_part_id == Some(0) {
                return Err(format!("items[{index}].piecePartId 는 양의 정수여야 함"));
            }
            if item.track_end_ms <= item.track_start_ms {
                return Err(format!("items[{index}] 트랙 범위가 비었음"));
            }
            if item.assembled_start_ms != expected_start {
                return Err(format!(
                    "items[{index}].assembledStartMs 는 앞 조각 끝({expected_start})과 같아야 함"
                ));
            }
            if item.assembled_end_ms.checked_sub(item.assembled_start_ms)
                != Some(item.track_end_ms - item.track_start_ms)
            {
                return Err(format!(
                    "items[{index}] 이은 범위 길이가 트랙 범위 길이와 다름"
                ));
            }
            if !item.evidence.is_object() {
                return Err(format!("items[{index}].evidence 는 객체여야 함"));
            }
            if self.confidence == "MEDIUM"
                && item.evidence.get("humanReviewed") != Some(&Value::Bool(true))
            {
                return Err(format!(
                    "items[{index}] MEDIUM 확신도는 evidence.humanReviewed 가 true 여야 함"
                ));
            }
            expected_start = item.assembled_end_ms;
        }
        if expected_start.abs_diff(self.duration_ms) > ASSEMBLED_DURATION_TOLERANCE_MS {
            return Err(format!(
                "마지막 조각 끝({expected_start})이 durationMs({})와 {ASSEMBLED_DURATION_TOLERANCE_MS}ms 넘게 다름",
                self.duration_ms
            ));
        }
        let ids = self
            .items
            .iter()
            .map(|item| item.video_id.as_str())
            .collect::<Vec<_>>();
        if self.source_url != assembled_source_url(&ids) {
            return Err(
                "sourceUrl 은 조각 영상 id 를 차례로 적은 watch_videos 주소여야 함".to_string(),
            );
        }
        Ok(())
    }
}

#[derive(Debug, Clone)]
struct ValidatedRecord {
    line: usize,
    record: AssembledSourceRecord,
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AssembledSourceMutationCounts {
    pub sources_inserted: u64,
    pub sources_updated: u64,
    pub items_inserted: u64,
    pub items_deleted: u64,
    pub total: u64,
}

impl AssembledSourceMutationCounts {
    fn finish(mut self) -> Self {
        self.total =
            self.sources_inserted + self.sources_updated + self.items_inserted + self.items_deleted;
        self
    }
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AssembledSourceLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub mutations: AssembledSourceMutationCounts,
    pub planned_mutations: AssembledSourceMutationCounts,
}

#[derive(Debug)]
pub enum AssembledSourceLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl AssembledSourceLoadError {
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

impl fmt::Display for AssembledSourceLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for AssembledSourceLoadError {}

impl From<sqlx::Error> for AssembledSourceLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

fn parse_records(
    text: &str,
    options: &AssembledSourceLoadOptions,
) -> Result<Vec<ValidatedRecord>, AssembledSourceLoadError> {
    let mut records = Vec::new();
    let mut ids = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: AssembledSourceRecord = serde_json::from_str(line).map_err(|error| {
            AssembledSourceLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        record.validate().map_err(|message| {
            AssembledSourceLoadError::input("INVALID_ASSEMBLED_SOURCE", message, Some(line_number))
        })?;
        if !ids.insert(record.assembled_video_id.clone()) {
            return Err(AssembledSourceLoadError::input(
                "DUPLICATE_ASSEMBLED_SOURCE",
                format!(
                    "assembledVideoId {} 가 두 번 나옴",
                    record.assembled_video_id
                ),
                Some(line_number),
            ));
        }
        records.push(ValidatedRecord {
            line: line_number,
            record,
        });
    }
    if records.is_empty() {
        return Err(AssembledSourceLoadError::input(
            "EMPTY_INPUT",
            "입력에 줄이 없음",
            None,
        ));
    }
    if let Some(limit) = options.limit {
        if records.len() > limit {
            return Err(AssembledSourceLoadError::input(
                "LIMIT_EXCEEDED",
                format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                None,
            ));
        }
    }
    Ok(records)
}

#[derive(Debug, FromRow)]
struct StoredSource {
    id: u64,
    source_url: Option<String>,
    source_duration_ms: Option<u32>,
}

#[derive(Debug, FromRow)]
struct StoredItem {
    item_order: u16,
    provider: String,
    provider_video_id: String,
    piece_part_id: Option<u64>,
    track_start_ms: u32,
    track_end_ms: u32,
    assembled_start_ms: u32,
    assembled_end_ms: u32,
    confidence: String,
    evidence: String,
}

fn same_item(
    record: &AssembledSourceRecord,
    item: &AssembledItemRecord,
    stored: &StoredItem,
) -> bool {
    stored.item_order == item.order
        && stored.provider == item.provider
        && stored.provider_video_id == item.video_id
        && stored.piece_part_id == item.piece_part_id
        && stored.track_start_ms == item.track_start_ms
        && stored.track_end_ms == item.track_end_ms
        && stored.assembled_start_ms == item.assembled_start_ms
        && stored.assembled_end_ms == item.assembled_end_ms
        && stored.confidence == record.confidence
        && serde_json::from_str::<Value>(&stored.evidence)
            .ok()
            .as_ref()
            == Some(&item.evidence)
}

pub struct AssembledSourceLoader;

impl AssembledSourceLoader {
    pub async fn load(
        pool: &DbPool,
        options: &AssembledSourceLoadOptions,
    ) -> Result<AssembledSourceLoadReport, AssembledSourceLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            AssembledSourceLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options)?;

        let mut transaction = pool.begin().await?;
        let mut planned = AssembledSourceMutationCounts::default();
        let mut unchanged = 0;
        for item in &records {
            match Self::apply(&mut transaction, item, &mut planned).await {
                Ok(false) => unchanged += 1,
                Ok(true) => {}
                Err(error) => {
                    transaction.rollback().await?;
                    return Err(error);
                }
            }
        }

        let planned = planned.finish();
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            AssembledSourceMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };
        Ok(AssembledSourceLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            unchanged,
            mutations,
            planned_mutations: planned,
        })
    }

    /// 한 줄을 적용하고 바뀐 것이 있었는지 돌려준다
    async fn apply(
        transaction: &mut Transaction<'_, MySql>,
        validated: &ValidatedRecord,
        planned: &mut AssembledSourceMutationCounts,
    ) -> Result<bool, AssembledSourceLoadError> {
        let record = &validated.record;
        let line = Some(validated.line);

        let piece = sqlx::query_scalar::<_, i32>("SELECT id FROM pieces WHERE id = ?")
            .bind(record.piece_id)
            .fetch_optional(&mut **transaction)
            .await?;
        if piece.is_none() {
            return Err(AssembledSourceLoadError::input(
                "PIECE_NOT_FOUND",
                format!("작품 {} 이 없음", record.piece_id),
                line,
            ));
        }
        for item in &record.items {
            if let Some(part_id) = item.piece_part_id {
                let owner =
                    sqlx::query_scalar::<_, i32>("SELECT piece_id FROM piece_parts WHERE id = ?")
                        .bind(part_id)
                        .fetch_optional(&mut **transaction)
                        .await?;
                if owner != Some(record.piece_id) {
                    return Err(AssembledSourceLoadError::input(
                        "PART_NOT_IN_PIECE",
                        format!("악장 {part_id} 이 작품 {} 의 악장이 아님", record.piece_id),
                        line,
                    ));
                }
            }
            // 조각 영상이 다른 이어 붙인 원본에 이미 쓰였으면 같은 녹음이 두 원본에 들어간다
            let other = sqlx::query_scalar::<_, String>(
                "SELECT CAST(source.provider_video_id AS CHAR CHARACTER SET utf8mb4)
                 FROM assembled_source_items item
                 JOIN performance_sources source ON source.id = item.assembled_source_id
                 WHERE item.provider = ? AND item.provider_video_id = ?
                   AND source.provider_video_id <> ?
                 LIMIT 1",
            )
            .bind(&item.provider)
            .bind(&item.video_id)
            .bind(&record.assembled_video_id)
            .fetch_optional(&mut **transaction)
            .await?;
            if let Some(other) = other {
                return Err(AssembledSourceLoadError::input(
                    "ITEM_ALREADY_ASSEMBLED",
                    format!(
                        "트랙 {} 은 이미 이어 붙인 원본 {other} 에 있음",
                        item.video_id
                    ),
                    line,
                ));
            }
        }

        let stored = sqlx::query_as::<_, StoredSource>(
            "SELECT id, source_url, source_duration_ms
             FROM performance_sources
             WHERE provider = ? AND provider_video_id = ?
             FOR UPDATE",
        )
        .bind(ASSEMBLED_PROVIDER)
        .bind(&record.assembled_video_id)
        .fetch_optional(&mut **transaction)
        .await?;

        let Some(source) = stored else {
            let inserted = sqlx::query(
                "INSERT INTO performance_sources (
                    provider, provider_video_id, source_url, source_duration_ms,
                    availability_status, rights_mode, last_checked_at
                 ) VALUES (?, ?, ?, ?, 'AVAILABLE', 'unknown', CURRENT_TIMESTAMP(6))",
            )
            .bind(ASSEMBLED_PROVIDER)
            .bind(&record.assembled_video_id)
            .bind(&record.source_url)
            .bind(record.duration_ms)
            .execute(&mut **transaction)
            .await?;
            planned.sources_inserted += 1;
            Self::insert_items(transaction, inserted.last_insert_id(), record, planned).await?;
            return Ok(true);
        };

        let items = sqlx::query_as::<_, StoredItem>(
            "SELECT item_order,
                    CAST(provider AS CHAR CHARACTER SET utf8mb4) AS provider,
                    CAST(provider_video_id AS CHAR CHARACTER SET utf8mb4) AS provider_video_id,
                    piece_part_id, track_start_ms, track_end_ms,
                    assembled_start_ms, assembled_end_ms,
                    CAST(confidence AS CHAR CHARACTER SET utf8mb4) AS confidence,
                    CAST(evidence AS CHAR CHARACTER SET utf8mb4) AS evidence
             FROM assembled_source_items
             WHERE assembled_source_id = ?
             ORDER BY item_order
             FOR UPDATE",
        )
        .bind(source.id)
        .fetch_all(&mut **transaction)
        .await?;
        let same_source = source.source_url.as_deref() == Some(record.source_url.as_str())
            && source.source_duration_ms == Some(record.duration_ms);
        let same_items = items.len() == record.items.len()
            && record
                .items
                .iter()
                .zip(&items)
                .all(|(item, stored)| same_item(record, item, stored));
        if same_source && same_items {
            return Ok(false);
        }

        let performances = sqlx::query_scalar::<_, i64>(
            "SELECT COUNT(*) FROM performances WHERE performance_source_id = ?",
        )
        .bind(source.id)
        .fetch_one(&mut **transaction)
        .await?;
        if performances > 0 {
            return Err(AssembledSourceLoadError::input(
                "ASSEMBLED_SOURCE_CONFLICT",
                format!(
                    "이어 붙인 원본 {} 의 내용이 입력과 다른데 연주 {performances}개가 기대고 있어 바꾸지 않음",
                    record.assembled_video_id
                ),
                line,
            ));
        }
        if !same_source {
            sqlx::query(
                "UPDATE performance_sources SET source_url = ?, source_duration_ms = ? WHERE id = ?",
            )
            .bind(&record.source_url)
            .bind(record.duration_ms)
            .bind(source.id)
            .execute(&mut **transaction)
            .await?;
            planned.sources_updated += 1;
        }
        if !same_items {
            let deleted =
                sqlx::query("DELETE FROM assembled_source_items WHERE assembled_source_id = ?")
                    .bind(source.id)
                    .execute(&mut **transaction)
                    .await?;
            planned.items_deleted += deleted.rows_affected();
            Self::insert_items(transaction, source.id, record, planned).await?;
        }
        Ok(true)
    }

    async fn insert_items(
        transaction: &mut Transaction<'_, MySql>,
        source_id: u64,
        record: &AssembledSourceRecord,
        planned: &mut AssembledSourceMutationCounts,
    ) -> Result<(), AssembledSourceLoadError> {
        for item in &record.items {
            sqlx::query(
                "INSERT INTO assembled_source_items (
                    assembled_source_id, item_order, provider, provider_video_id, piece_part_id,
                    track_start_ms, track_end_ms, assembled_start_ms, assembled_end_ms,
                    confidence, evidence
                 ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, CAST(? AS JSON))",
            )
            .bind(source_id)
            .bind(item.order)
            .bind(&item.provider)
            .bind(&item.video_id)
            .bind(item.piece_part_id)
            .bind(item.track_start_ms)
            .bind(item.track_end_ms)
            .bind(item.assembled_start_ms)
            .bind(item.assembled_end_ms)
            .bind(&record.confidence)
            .bind(item.evidence.to_string())
            .execute(&mut **transaction)
            .await?;
            planned.items_inserted += 1;
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn options(limit: Option<usize>) -> AssembledSourceLoadOptions {
        AssembledSourceLoadOptions {
            input_path: PathBuf::from("assembled-sources.jsonl"),
            dry_run: true,
            limit,
            run_id: None,
        }
    }

    fn line(confidence: &str, evidence: &str, second_start: u32) -> String {
        format!(
            r#"{{"assembledVideoId":"__a0123abcd","pieceId":121,"sourceUrl":"https://www.youtube.com/watch_videos?video_ids=hp1G3qUY5X8,X0meyGAtLwI","durationMs":30000,"confidence":"{confidence}","items":[{{"order":1,"provider":"youtube","videoId":"hp1G3qUY5X8","piecePartId":38285,"trackStartMs":0,"trackEndMs":10000,"assembledStartMs":0,"assembledEndMs":10000,"evidence":{evidence}}},{{"order":2,"provider":"youtube","videoId":"X0meyGAtLwI","trackStartMs":0,"trackEndMs":20000,"assembledStartMs":{second_start},"assembledEndMs":{},"evidence":{evidence}}}]}}"#,
            second_start + 20_000
        )
    }

    #[test]
    fn assembled_ids_are_distinct_from_track_ids() {
        assert!(is_assembled_video_id("__a0123abcd"));
        assert!(!is_assembled_video_id("__a0123ABCD"));
        assert!(!is_assembled_video_id("hp1G3qUY5X8"));
        assert!(is_media_source("youtube", "hp1G3qUY5X8"));
        assert!(is_media_source(ASSEMBLED_PROVIDER, "__a0123abcd"));
        assert!(!is_media_source(ASSEMBLED_PROVIDER, "hp1G3qUY5X8"));
        assert!(!is_media_source("vimeo", "__a0123abcd"));
    }

    #[test]
    fn contiguous_items_are_parsed() {
        let text = line("HIGH", "{}", 10_000);
        let records = parse_records(&text, &options(None)).expect("통과");
        assert_eq!(records.len(), 1);
        assert_eq!(records[0].record.items.len(), 2);
    }

    #[test]
    fn gaps_low_confidence_and_unreviewed_medium_are_rejected() {
        assert!(parse_records(&line("HIGH", "{}", 10_001), &options(None)).is_err());
        assert!(parse_records(&line("LOW", "{}", 10_000), &options(None)).is_err());
        assert!(parse_records(&line("MEDIUM", "{}", 10_000), &options(None)).is_err());
        let reviewed = line("MEDIUM", r#"{"humanReviewed":true}"#, 10_000);
        assert!(parse_records(&reviewed, &options(None)).is_ok());
    }

    #[test]
    fn url_limit_and_duplicates_are_checked() {
        let wrong_url = line("HIGH", "{}", 10_000).replace("hp1G3qUY5X8,X0meyGAtLwI", "x");
        assert!(parse_records(&wrong_url, &options(None)).is_err());
        let one = line("HIGH", "{}", 10_000);
        let two = format!("{one}\n{one}");
        assert!(parse_records(&two, &options(None)).is_err());
        assert!(parse_records(&one, &options(Some(0))).is_err());
    }
}
