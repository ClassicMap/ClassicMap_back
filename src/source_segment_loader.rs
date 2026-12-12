//! 원본 구간 적재기.
//!
//! 악장 경계 도구가 낸 JSONL(`segments.jsonl`)을 `source_segments` 에 넣는다. 첫 SQL 전에 모든
//! 줄을 검증하고, 한 트랜잭션에서 넣는다. 같은 입력을 다시 넣으면 바뀌는 것이 없다.
//!
//! - 기본은 DRAFT 로 넣는다. `--publish` 면 PUBLISHED 로 올린다. 이미 PUBLISHED 인 줄을 DRAFT 로
//!   내리지는 않는다.
//! - 쓴 뒤의 DB 상태로 건드린 (원본, 작품)마다 검사한다. 하나라도 어기면 전체를 되돌린다.
//!   - WORK 줄(piece_part_id NULL)이 있다.
//!   - 악장 줄은 WORK 안에 있고, 악장끼리 겹치지 않는다.
//!   - 공개된 줄끼리만으로도 위가 맞고, 악장 줄이 공개면 WORK 줄도 공개다.
//!   - 그 원본에 지금 공개된 파일이 있으면 줄은 한 파일 안에 든다.
//!   - 그 원본·작품의 공개 연주 띠(`performances.start_ms~end_ms`)는 WORK 안에 있다. 구간에
//!     악장이 적혀 있고(하위 파트면 최상위 악장으로 올라감) 그 악장 줄이 있으면 띠는 그 안에 있다.
//! - 이미 PUBLISHED 인 줄의 내용은 `--publish` 로만 바꾼다.
//! - 「다악장은 악장마다 구간 1개 이상」은 아직 정하지 않은 규칙이라 경고로만 남긴다.
//! - 다악장 작품의 모든 구간이 같은 원본 세트(3~6개)를 쓰는지도 경고로만 남긴다(전환 도중 섞일 수 있음).
//! - 노트가 없는 구간의 공개는 막지 않는다. 공개 판단은 파이프라인이 한다.

use serde::{Deserialize, Serialize};
use serde_json::Value;
use sqlx::{FromRow, MySql, Transaction};
use std::{
    collections::{BTreeMap, BTreeSet, HashMap, HashSet},
    fmt, fs,
    path::PathBuf,
};

use crate::{
    assembled_source_loader::is_media_source, db::DbPool, media_file_loader::DURATION_TOLERANCE_MS,
};

/// 다악장 작품 한 곡의 연주자(원본) 수 범위(사용자 결정 2026-12-04)
pub const MIN_SOURCE_SET: usize = 3;
pub const MAX_SOURCE_SET: usize = 6;
/// track: 이어 붙인 원본의 트랙 이음매(202612122302)
const METHODS: [&str; 6] = ["chapters", "onset", "manual", "detect", "whole", "track"];
const CONFIDENCES: [&str; 3] = ["high", "medium", "low"];

#[derive(Debug, Clone)]
pub struct SegmentLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    pub limit: Option<usize>,
    pub run_id: Option<String>,
    pub publish: bool,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct SourceSegmentRecord {
    pub performance_source_id: u64,
    pub video_id: String,
    pub piece_id: i32,
    /// 없으면 작품 전체(WORK) 줄
    #[serde(default)]
    pub piece_part_id: Option<u64>,
    pub start_ms: u32,
    pub end_ms: u32,
    pub start_method: String,
    pub end_method: String,
    #[serde(default)]
    pub attacca_in: bool,
    pub confidence: String,
    pub evidence: Value,
}

impl SourceSegmentRecord {
    fn validate(&self) -> Result<(), String> {
        if self.video_id.len() != 11
            || !self
                .video_id
                .bytes()
                .all(|byte| byte.is_ascii_alphanumeric() || byte == b'_' || byte == b'-')
        {
            return Err("videoId 는 YouTube 영상 id 11자여야 함".to_string());
        }
        if self.piece_id <= 0 {
            return Err("pieceId 는 양의 정수여야 함".to_string());
        }
        if self.end_ms <= self.start_ms {
            return Err("endMs 는 startMs 보다 커야 함".to_string());
        }
        for (field, value) in [
            ("startMethod", &self.start_method),
            ("endMethod", &self.end_method),
        ] {
            if !METHODS.contains(&value.as_str()) {
                return Err(format!("{field} 는 {} 중 하나여야 함", METHODS.join("|")));
            }
        }
        if !CONFIDENCES.contains(&self.confidence.as_str()) {
            return Err("confidence 는 high|medium|low 중 하나여야 함".to_string());
        }
        if !self.evidence.is_array() {
            return Err("evidence 는 JSON 배열이어야 함".to_string());
        }
        if self.piece_part_id.is_none() && self.attacca_in {
            return Err("WORK 줄은 attaccaIn 일 수 없음".to_string());
        }
        Ok(())
    }

    fn slot(&self) -> (u64, i32, u64) {
        (
            self.performance_source_id,
            self.piece_id,
            self.piece_part_id.unwrap_or(0),
        )
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SegmentMutationCounts {
    pub inserted: u64,
    pub updated: u64,
    pub published: u64,
    pub total: u64,
}

impl SegmentMutationCounts {
    fn finish(mut self) -> Self {
        self.total = self.inserted + self.updated;
        self
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SegmentWarning {
    pub code: &'static str,
    /// 작품 단위 경고면 없다
    #[serde(skip_serializing_if = "Option::is_none")]
    pub performance_source_id: Option<u64>,
    pub piece_id: i32,
    pub message: String,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SegmentLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub dry_run: bool,
    pub publish: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub mutations: SegmentMutationCounts,
    pub planned_mutations: SegmentMutationCounts,
    pub warnings: Vec<SegmentWarning>,
}

#[derive(Debug)]
pub enum SegmentLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl SegmentLoadError {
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

impl fmt::Display for SegmentLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for SegmentLoadError {}

impl From<sqlx::Error> for SegmentLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// JSONL 을 읽어 검증한다. 빈 줄은 건너뛴다. 같은 (원본, 작품, 악장)이 두 번 나오면 거부한다
pub fn parse_records(
    text: &str,
    limit: Option<usize>,
) -> Result<Vec<(usize, SourceSegmentRecord)>, SegmentLoadError> {
    let mut records = Vec::new();
    let mut seen = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: SourceSegmentRecord = serde_json::from_str(line).map_err(|error| {
            SegmentLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        record.validate().map_err(|message| {
            SegmentLoadError::input("INVALID_SEGMENT", message, Some(line_number))
        })?;
        if !seen.insert(record.slot()) {
            return Err(SegmentLoadError::input(
                "DUPLICATE_SEGMENT",
                format!(
                    "원본 {} 작품 {} 악장 {:?} 가 두 번 나옴",
                    record.performance_source_id, record.piece_id, record.piece_part_id
                ),
                Some(line_number),
            ));
        }
        records.push((line_number, record));
    }
    if let Some(limit) = limit {
        if records.len() > limit {
            return Err(SegmentLoadError::input(
                "LIMIT_EXCEEDED",
                format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                None,
            ));
        }
    }
    Ok(records)
}

#[derive(Debug, FromRow)]
struct StoredSegment {
    id: u64,
    start_ms: u32,
    end_ms: u32,
    start_method: String,
    end_method: String,
    attacca_in: bool,
    confidence: String,
    evidence: String,
    editorial_status: String,
}

fn same_as_stored(record: &SourceSegmentRecord, stored: &StoredSegment) -> bool {
    stored.start_ms == record.start_ms
        && stored.end_ms == record.end_ms
        && stored.start_method == record.start_method
        && stored.end_method == record.end_method
        && stored.attacca_in == record.attacca_in
        && stored.confidence == record.confidence
        && serde_json::from_str::<Value>(&stored.evidence)
            .ok()
            .as_ref()
            == Some(&record.evidence)
}

#[derive(Debug, Clone, FromRow)]
struct GroupSegment {
    piece_part_id: Option<u64>,
    start_ms: u32,
    end_ms: u32,
    editorial_status: String,
}

#[derive(Debug, FromRow)]
struct PublicBand {
    performance_id: i32,
    start_ms: u32,
    end_ms: u32,
    sector_part_id: Option<u64>,
}

fn contains(outer: &GroupSegment, start_ms: u32, end_ms: u32) -> bool {
    outer.start_ms <= start_ms && end_ms <= outer.end_ms
}

/// 악장 줄이 WORK 안에 있고 서로 겹치지 않는지. `parts` 는 시작 순이어야 한다
fn check_parts(
    group: &str,
    work: &GroupSegment,
    parts: &[GroupSegment],
) -> Result<(), SegmentLoadError> {
    for part in parts {
        if !contains(work, part.start_ms, part.end_ms) {
            return Err(SegmentLoadError::input(
                "PART_OUTSIDE_WORK",
                format!("{group}: 악장 {:?} 범위가 WORK 밖임", part.piece_part_id),
                None,
            ));
        }
    }
    // 시작 순이므로 이웃끼리만 보면 된다. 맞닿는 것(끝 = 다음 시작)은 겹침이 아니다
    for pair in parts.windows(2) {
        if pair[1].start_ms < pair[0].end_ms {
            return Err(SegmentLoadError::input(
                "PARTS_OVERLAP",
                format!(
                    "{group}: 악장 {:?} 와 {:?} 가 겹침",
                    pair[0].piece_part_id, pair[1].piece_part_id
                ),
                None,
            ));
        }
    }
    Ok(())
}

/// parent_part_id 를 따라 올라가 최상위 악장을 찾는다. 고리나 끊긴 줄이면 None
async fn top_level_part(
    transaction: &mut Transaction<'_, MySql>,
    part_id: u64,
) -> Result<Option<u64>, sqlx::Error> {
    let mut current = part_id;
    for _ in 0..16 {
        let parent = sqlx::query_scalar::<_, Option<u64>>(
            "SELECT parent_part_id FROM piece_parts WHERE id = ?",
        )
        .bind(current)
        .fetch_optional(&mut **transaction)
        .await?;
        match parent {
            None => return Ok(None),
            Some(None) => return Ok(Some(current)),
            Some(Some(next)) => current = next,
        }
    }
    Ok(None)
}

pub struct SourceSegmentLoader;

impl SourceSegmentLoader {
    pub async fn load(
        pool: &DbPool,
        options: &SegmentLoadOptions,
    ) -> Result<SegmentLoadReport, SegmentLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            SegmentLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options.limit)?;

        let mut transaction = pool.begin().await?;
        let result = Self::apply_all(&mut transaction, &records, options.publish).await;
        let (planned, unchanged, warnings) = match result {
            Ok(value) => value,
            Err(error) => {
                transaction.rollback().await?;
                return Err(error);
            }
        };
        let planned = planned.finish();
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            SegmentMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };

        Ok(SegmentLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            dry_run: options.dry_run,
            publish: options.publish,
            run_id: options.run_id.clone(),
            unchanged,
            mutations,
            planned_mutations: planned,
            warnings,
        })
    }

    async fn apply_all(
        transaction: &mut Transaction<'_, MySql>,
        records: &[(usize, SourceSegmentRecord)],
        publish: bool,
    ) -> Result<(SegmentMutationCounts, usize, Vec<SegmentWarning>), SegmentLoadError> {
        let mut planned = SegmentMutationCounts::default();
        let mut unchanged = 0;
        let mut groups = BTreeSet::new();
        for (line, record) in records {
            if !Self::apply(transaction, *line, record, publish, &mut planned).await? {
                unchanged += 1;
            }
            groups.insert((record.performance_source_id, record.piece_id));
        }
        let mut warnings = Vec::new();
        let mut pieces = BTreeSet::new();
        for (source_id, piece_id) in groups {
            Self::check_group(transaction, source_id, piece_id, &mut warnings).await?;
            pieces.insert(piece_id);
        }
        for piece_id in pieces {
            Self::check_source_sets(transaction, piece_id, &mut warnings).await?;
        }
        Ok((planned, unchanged, warnings))
    }

    /// 한 줄을 적용하고 바뀐 것이 있었는지 돌려준다
    async fn apply(
        transaction: &mut Transaction<'_, MySql>,
        line: usize,
        record: &SourceSegmentRecord,
        publish: bool,
        planned: &mut SegmentMutationCounts,
    ) -> Result<bool, SegmentLoadError> {
        let line = Some(line);
        let source = sqlx::query_as::<_, (String, String, Option<u32>)>(
            "SELECT CAST(provider AS CHAR CHARACTER SET utf8mb4),
                    CAST(provider_video_id AS CHAR CHARACTER SET utf8mb4),
                    source_duration_ms
             FROM performance_sources WHERE id = ? FOR UPDATE",
        )
        .bind(record.performance_source_id)
        .fetch_optional(&mut **transaction)
        .await?
        .ok_or_else(|| {
            SegmentLoadError::input(
                "SOURCE_NOT_FOUND",
                format!("원본 {} 이 없음", record.performance_source_id),
                line,
            )
        })?;
        let (provider, video_id, duration) = source;
        if !is_media_source(&provider, &video_id) || video_id != record.video_id {
            return Err(SegmentLoadError::input(
                "SOURCE_MISMATCH",
                format!(
                    "원본 {} 의 영상 id 가 {} 가 아님",
                    record.performance_source_id, record.video_id
                ),
                line,
            ));
        }
        let duration = duration.ok_or_else(|| {
            SegmentLoadError::input(
                "SOURCE_DURATION_MISSING",
                format!("원본 {} 의 길이가 없음", record.performance_source_id),
                line,
            )
        })?;
        // 원본 길이는 초 단위 값 × 1000 이라 파일 적재기와 같은 오차만큼 끝을 넘어도 받는다
        if record.end_ms > duration.saturating_add(DURATION_TOLERANCE_MS) {
            return Err(SegmentLoadError::input(
                "SEGMENT_OUTSIDE_SOURCE",
                format!("endMs({})가 원본 길이({duration})를 넘음", record.end_ms),
                line,
            ));
        }
        let piece = sqlx::query_scalar::<_, i32>("SELECT id FROM pieces WHERE id = ?")
            .bind(record.piece_id)
            .fetch_optional(&mut **transaction)
            .await?;
        if piece.is_none() {
            return Err(SegmentLoadError::input(
                "PIECE_NOT_FOUND",
                format!("작품 {} 이 없음", record.piece_id),
                line,
            ));
        }
        if let Some(part_id) = record.piece_part_id {
            let parent = sqlx::query_scalar::<_, Option<u64>>(
                "SELECT parent_part_id FROM piece_parts WHERE id = ? AND piece_id = ?",
            )
            .bind(part_id)
            .bind(record.piece_id)
            .fetch_optional(&mut **transaction)
            .await?;
            match parent {
                None => {
                    return Err(SegmentLoadError::input(
                        "PART_NOT_FOUND",
                        format!("작품 {} 의 악장 {part_id} 이 없음", record.piece_id),
                        line,
                    ));
                }
                Some(Some(_)) => {
                    return Err(SegmentLoadError::input(
                        "PART_NOT_TOP_LEVEL",
                        format!("악장 {part_id} 은 최상위 악장이 아님"),
                        line,
                    ));
                }
                Some(None) => {}
            }
        }

        let stored = sqlx::query_as::<_, StoredSegment>(
            "SELECT id, start_ms, end_ms,
                    CAST(start_method AS CHAR CHARACTER SET utf8mb4) AS start_method,
                    CAST(end_method AS CHAR CHARACTER SET utf8mb4) AS end_method,
                    attacca_in,
                    CAST(confidence AS CHAR CHARACTER SET utf8mb4) AS confidence,
                    CAST(evidence AS CHAR CHARACTER SET utf8mb4) AS evidence,
                    CAST(editorial_status AS CHAR CHARACTER SET utf8mb4) AS editorial_status
             FROM source_segments
             WHERE performance_source_id = ? AND piece_id = ? AND part_slot = ?
             FOR UPDATE",
        )
        .bind(record.performance_source_id)
        .bind(record.piece_id)
        .bind(record.piece_part_id.unwrap_or(0))
        .fetch_optional(&mut **transaction)
        .await?;
        let evidence = record.evidence.to_string();

        match stored {
            None => {
                sqlx::query(
                    "INSERT INTO source_segments (
                        performance_source_id, piece_id, piece_part_id, start_ms, end_ms,
                        start_method, end_method, attacca_in, confidence, evidence, editorial_status
                     ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, CAST(? AS JSON), ?)",
                )
                .bind(record.performance_source_id)
                .bind(record.piece_id)
                .bind(record.piece_part_id)
                .bind(record.start_ms)
                .bind(record.end_ms)
                .bind(&record.start_method)
                .bind(&record.end_method)
                .bind(record.attacca_in)
                .bind(&record.confidence)
                .bind(&evidence)
                .bind(if publish { "PUBLISHED" } else { "DRAFT" })
                .execute(&mut **transaction)
                .await?;
                planned.inserted += 1;
                if publish {
                    planned.published += 1;
                }
                Ok(true)
            }
            Some(segment) if segment.editorial_status == "RETIRED" => Err(SegmentLoadError::input(
                "SEGMENT_RETIRED",
                format!("구간 {} 은 RETIRED 라 적재기가 바꾸지 않음", segment.id),
                line,
            )),
            Some(segment) => {
                let publish_now = publish && segment.editorial_status != "PUBLISHED";
                if !publish_now && same_as_stored(record, &segment) {
                    return Ok(false);
                }
                // 공개된 줄의 내용은 --publish 로 다시 공개할 때만 바꾼다
                if segment.editorial_status == "PUBLISHED" && !publish {
                    return Err(SegmentLoadError::input(
                        "PUBLISHED_SEGMENT_CONFLICT",
                        format!(
                            "구간 {} 은 PUBLISHED 라 --publish 없이 내용을 바꾸지 않음",
                            segment.id
                        ),
                        line,
                    ));
                }
                sqlx::query(
                    "UPDATE source_segments
                     SET start_ms = ?, end_ms = ?, start_method = ?, end_method = ?,
                         attacca_in = ?, confidence = ?, evidence = CAST(? AS JSON),
                         editorial_status = IF(?, 'PUBLISHED', editorial_status)
                     WHERE id = ?",
                )
                .bind(record.start_ms)
                .bind(record.end_ms)
                .bind(&record.start_method)
                .bind(&record.end_method)
                .bind(record.attacca_in)
                .bind(&record.confidence)
                .bind(&evidence)
                .bind(publish_now)
                .bind(segment.id)
                .execute(&mut **transaction)
                .await?;
                planned.updated += 1;
                if publish_now {
                    planned.published += 1;
                }
                Ok(true)
            }
        }
    }

    /// 다악장 작품은 모든 구간이 같은 원본 세트(3~6개)를 쓴다(사용자 결정 2026-12-04).
    /// 연주자 전환 도중에는 섞인 상태가 잠깐 있을 수 있어 경고로만 남긴다
    async fn check_source_sets(
        transaction: &mut Transaction<'_, MySql>,
        piece_id: i32,
        warnings: &mut Vec<SegmentWarning>,
    ) -> Result<(), SegmentLoadError> {
        let top_parts = sqlx::query_scalar::<_, i64>(
            "SELECT COUNT(*) FROM piece_parts WHERE piece_id = ? AND parent_part_id IS NULL",
        )
        .bind(piece_id)
        .fetch_one(&mut **transaction)
        .await?;
        if top_parts < 2 {
            return Ok(());
        }
        let rows = sqlx::query_as::<_, (i32, u64)>(
            "SELECT DISTINCT sector_id, performance_source_id
             FROM performances
             WHERE piece_id = ? AND publish_status = 'PUBLISHED'
               AND performance_source_id IS NOT NULL
             ORDER BY sector_id, performance_source_id",
        )
        .bind(piece_id)
        .fetch_all(&mut **transaction)
        .await?;
        let mut sets: BTreeMap<i32, BTreeSet<u64>> = BTreeMap::new();
        for (sector_id, source_id) in rows {
            sets.entry(sector_id).or_default().insert(source_id);
        }
        let describe =
            |set: &BTreeSet<u64>| set.iter().map(u64::to_string).collect::<Vec<_>>().join(",");
        let distinct = sets.values().collect::<BTreeSet<_>>();
        if distinct.len() > 1 {
            let detail = sets
                .iter()
                .map(|(sector_id, set)| format!("구간 {sector_id}: [{}]", describe(set)))
                .collect::<Vec<_>>()
                .join("; ");
            warnings.push(SegmentWarning {
                code: "MIXED_SOURCE_SETS",
                performance_source_id: None,
                piece_id,
                message: format!("구간마다 공개 연주의 원본 세트가 다름. {detail}"),
            });
        }
        for set in distinct {
            if !(MIN_SOURCE_SET..=MAX_SOURCE_SET).contains(&set.len()) {
                warnings.push(SegmentWarning {
                    code: "SOURCE_SET_SIZE",
                    performance_source_id: None,
                    piece_id,
                    message: format!(
                        "원본 세트 [{}] 가 {}개라 {MIN_SOURCE_SET}~{MAX_SOURCE_SET}개 밖임",
                        describe(set),
                        set.len()
                    ),
                });
            }
        }
        Ok(())
    }

    /// 쓴 뒤의 상태로 (원본, 작품) 하나를 검사한다
    async fn check_group(
        transaction: &mut Transaction<'_, MySql>,
        source_id: u64,
        piece_id: i32,
        warnings: &mut Vec<SegmentWarning>,
    ) -> Result<(), SegmentLoadError> {
        let segments = sqlx::query_as::<_, GroupSegment>(
            "SELECT piece_part_id, start_ms, end_ms,
                    CAST(editorial_status AS CHAR CHARACTER SET utf8mb4) AS editorial_status
             FROM source_segments
             WHERE performance_source_id = ? AND piece_id = ? AND editorial_status <> 'RETIRED'
             ORDER BY start_ms, end_ms",
        )
        .bind(source_id)
        .bind(piece_id)
        .fetch_all(&mut **transaction)
        .await?;
        let group = format!("원본 {source_id} 작품 {piece_id}");
        let work = segments
            .iter()
            .find(|segment| segment.piece_part_id.is_none())
            .cloned()
            .ok_or_else(|| {
                SegmentLoadError::input(
                    "WORK_SEGMENT_MISSING",
                    format!("{group}: WORK 줄(piecePartId 없음)이 없음"),
                    None,
                )
            })?;
        let parts = segments
            .iter()
            .filter(|segment| segment.piece_part_id.is_some())
            .cloned()
            .collect::<Vec<_>>();
        check_parts(&group, &work, &parts)?;
        // 공개된 줄끼리만으로도 맞아야 한다. 악장 줄이 공개면 WORK 줄도 공개여야 한다
        let published_parts = parts
            .iter()
            .filter(|part| part.editorial_status == "PUBLISHED")
            .cloned()
            .collect::<Vec<_>>();
        if !published_parts.is_empty() {
            if work.editorial_status != "PUBLISHED" {
                return Err(SegmentLoadError::input(
                    "PUBLISHED_PART_WITHOUT_WORK",
                    format!("{group}: 공개된 악장 줄이 있는데 WORK 줄이 공개가 아님"),
                    None,
                ));
            }
            check_parts(&group, &work, &published_parts)?;
        }

        // 지금 공개된 파일이 있으면 줄은 한 파일 안에 들어야 한다
        let files = sqlx::query_as::<_, (u32, u32)>(
            "SELECT source_start_ms, source_start_ms + duration_ms
             FROM media_files
             WHERE performance_source_id = ? AND status = 'PUBLISHED' AND is_current = TRUE",
        )
        .bind(source_id)
        .fetch_all(&mut **transaction)
        .await?;
        if !files.is_empty() {
            for segment in &segments {
                let inside = files
                    .iter()
                    .any(|(from, to)| *from <= segment.start_ms && segment.end_ms <= *to);
                if !inside {
                    return Err(SegmentLoadError::input(
                        "SEGMENT_OUTSIDE_FILE",
                        format!(
                            "{group}: 줄({}~{})이 지금 공개된 파일 범위 밖임",
                            segment.start_ms, segment.end_ms
                        ),
                        None,
                    ));
                }
            }
        }

        let bands = sqlx::query_as::<_, PublicBand>(
            "SELECT performance.id AS performance_id,
                    performance.start_ms,
                    performance.end_ms,
                    sector.piece_part_id AS sector_part_id
             FROM performances performance
             JOIN performance_sectors sector ON sector.id = performance.sector_id
             WHERE performance.performance_source_id = ?
               AND performance.piece_id = ?
               AND performance.publish_status = 'PUBLISHED'
               AND performance.start_ms IS NOT NULL
               AND performance.end_ms IS NOT NULL
             ORDER BY performance.id",
        )
        .bind(source_id)
        .bind(piece_id)
        .fetch_all(&mut **transaction)
        .await?;
        let mut top_level_of: HashMap<u64, Option<u64>> = HashMap::new();
        for band in &bands {
            if !contains(&work, band.start_ms, band.end_ms) {
                return Err(SegmentLoadError::input(
                    "BAND_OUTSIDE_WORK",
                    format!(
                        "{group}: 공개 연주 {} 의 띠({}~{})가 WORK 밖임",
                        band.performance_id, band.start_ms, band.end_ms
                    ),
                    None,
                ));
            }
            // 구간이 하위 파트에 걸려 있으면 최상위 악장으로 올라가서 본다
            let sector_top_part = match band.sector_part_id {
                None => None,
                Some(part_id) => match top_level_of.get(&part_id) {
                    Some(top) => *top,
                    None => {
                        let top = top_level_part(transaction, part_id).await?;
                        top_level_of.insert(part_id, top);
                        top
                    }
                },
            };
            let own_part = sector_top_part.and_then(|part_id| {
                parts
                    .iter()
                    .find(|part| part.piece_part_id == Some(part_id))
            });
            match (sector_top_part, own_part) {
                (Some(_), Some(part)) if !contains(part, band.start_ms, band.end_ms) => {
                    return Err(SegmentLoadError::input(
                        "BAND_OUTSIDE_PART",
                        format!(
                            "{group}: 공개 연주 {} 의 띠가 구간 악장 {:?} 범위 밖임",
                            band.performance_id, part.piece_part_id
                        ),
                        None,
                    ));
                }
                (Some(part_id), None) if !parts.is_empty() => warnings.push(SegmentWarning {
                    code: "SECTOR_PART_WITHOUT_SEGMENT",
                    performance_source_id: Some(source_id),
                    piece_id,
                    message: format!(
                        "공개 연주 {} 의 구간 악장 {part_id} 에 악장 줄이 없음",
                        band.performance_id
                    ),
                }),
                (None, _)
                    if !parts.is_empty()
                        && !parts
                            .iter()
                            .any(|part| contains(part, band.start_ms, band.end_ms)) =>
                {
                    warnings.push(SegmentWarning {
                        code: "BAND_ACROSS_PARTS",
                        performance_source_id: Some(source_id),
                        piece_id,
                        message: format!(
                            "공개 연주 {} 의 띠가 한 악장 안에 들지 않음",
                            band.performance_id
                        ),
                    });
                }
                _ => {}
            }
        }

        // 「다악장은 악장마다 구간 1개 이상」은 사용자 결정 전이라 경고만 남긴다
        let top_parts = sqlx::query_scalar::<_, u64>(
            "SELECT id FROM piece_parts
             WHERE piece_id = ? AND parent_part_id IS NULL
             ORDER BY sequence_number, id",
        )
        .bind(piece_id)
        .fetch_all(&mut **transaction)
        .await?;
        if top_parts.len() >= 2 {
            let missing_segments = top_parts
                .iter()
                .filter(|part_id| {
                    !parts
                        .iter()
                        .any(|part| part.piece_part_id == Some(**part_id))
                })
                .map(u64::to_string)
                .collect::<Vec<_>>();
            if !missing_segments.is_empty() {
                warnings.push(SegmentWarning {
                    code: "PARTS_WITHOUT_SEGMENT",
                    performance_source_id: Some(source_id),
                    piece_id,
                    message: format!("악장 줄이 없는 최상위 악장: {}", missing_segments.join(",")),
                });
            }
            let sector_parts = sqlx::query_scalar::<_, u64>(
                "SELECT DISTINCT piece_part_id FROM performance_sectors
                 WHERE piece_id = ? AND piece_part_id IS NOT NULL",
            )
            .bind(piece_id)
            .fetch_all(&mut **transaction)
            .await?;
            let missing_sectors = top_parts
                .iter()
                .filter(|part_id| !sector_parts.contains(part_id))
                .map(u64::to_string)
                .collect::<Vec<_>>();
            if !missing_sectors.is_empty() {
                warnings.push(SegmentWarning {
                    code: "PARTS_WITHOUT_SECTOR",
                    performance_source_id: Some(source_id),
                    piece_id,
                    message: format!(
                        "비교 구간이 걸리지 않은 최상위 악장: {}",
                        missing_sectors.join(",")
                    ),
                });
            }
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::parse_records;

    fn line(part: &str, extra: &str) -> String {
        format!(
            r#"{{"performanceSourceId":31,"videoId":"NWWbA5H5pEs","pieceId":75,"piecePartId":{part},"startMs":4000,"endMs":470000,"startMethod":"chapters","endMethod":"onset","confidence":"high","evidence":[{{"kind":"chapters","atMs":4000}}]{extra}}}"#
        )
    }

    #[test]
    fn work_and_part_rows_are_parsed() {
        let text = format!(
            "{}\n\n{}",
            line("null", ""),
            line("4318", r#","attaccaIn":true"#)
        );
        let records = parse_records(&text, None).expect("적재 입력");
        assert_eq!(records.len(), 2);
        assert!(records[1].1.attacca_in);
    }

    #[test]
    fn invalid_values_are_rejected() {
        assert!(parse_records(&line("null", r#","attaccaIn":true"#), None).is_err());
        assert!(parse_records(
            &line("1", "").replace("\"chapters\",\"endMethod\"", "\"guess\",\"endMethod\""),
            None
        )
        .is_err());
        assert!(parse_records(&line("1", "").replace("\"high\"", "\"sure\""), None).is_err());
        assert!(parse_records(
            &line("1", "").replace("\"endMs\":470000", "\"endMs\":4000"),
            None
        )
        .is_err());
        assert!(parse_records(
            &line("1", "").replace("[{\"kind\":\"chapters\",\"atMs\":4000}]", "{}"),
            None
        )
        .is_err());
    }

    #[test]
    fn duplicates_unknown_fields_and_limit_are_rejected() {
        let row = line("1", "");
        assert!(parse_records(&format!("{row}\n{row}"), None).is_err());
        assert!(parse_records(&line("1", r#","extra":1"#), None).is_err());
        assert!(parse_records(&row, Some(0)).is_err());
        assert!(parse_records(&row, Some(1)).is_ok());
    }
}
