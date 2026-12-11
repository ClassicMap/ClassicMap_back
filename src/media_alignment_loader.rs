//! 원본 파일(전곡) 악장 단위 정렬 지도 적재기.
//!
//! `scripts/build_media_alignments.py` 가 낸 JSONL 을 `media_alignments` 에 넣는다.
//! 첫 SQL 전에 모든 줄을 검증하고, 한 트랜잭션에서 넣는다. 같은 입력을 다시 넣으면
//! 바뀌는 것이 없다(두 번째 dry-run 의 계획 변경 수는 0 이다).
//!
//! 악장을 한 단위로 다룬다. 한 악장의 줄은 모두 같은 기준 원본을 가리켜야 하고, 기준 원본 자신의 줄은 없다.
//! 악장을 넣으면 입력에 없거나 건너뛴 원본의 옛 줄은 지운다(기준이 바뀐 옛 지도가 섞이지 않게).
//! 한 작품은 방식·간격이 하나라서, 입력에 없는 같은 작품 다른 악장이 다른 방식으로 들어 있으면 그 악장을 건너뛴다
//! (방식을 바꿀 때는 작품의 모든 악장을 한 입력으로 넣는다).
//! 기준 원본의 지금 파일 해시가 다르거나 기준 범위가 기준의 공개 원본 구간과 다르면 그 악장 전체를 건너뛰고
//! 옛 줄은 그대로 둔다. 원본 하나의 해시·구간이 맞지 않으면 그 줄만 건너뛴다.

use serde::{Deserialize, Serialize};
use sqlx::{FromRow, MySql, Transaction};
use std::{
    collections::{BTreeMap, HashMap, HashSet},
    fmt, fs,
    path::PathBuf,
};

use crate::db::DbPool;

/// 악장 하나 최대 2시간을 0.5초 간격으로 둔 점 수
pub const MAX_POSITIONS: usize = 14_401;
/// 무효 구간 이유 최대 길이
const MAX_REASON_LEN: usize = 64;

#[derive(Debug, Clone)]
pub struct MediaAlignmentLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    /// 입력이 이 줄 수를 넘으면 적재하지 않는다
    pub limit: Option<usize>,
    pub run_id: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct AlignmentRun {
    pub reference_start_ms: u32,
    pub positions_ms: Vec<u32>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct InvalidRange {
    pub reference_start_ms: u32,
    pub reference_end_ms: u32,
    pub reason: String,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct MediaAlignmentRecord {
    pub piece_id: i32,
    pub part_id: u64,
    pub source_id: u64,
    pub reference_source_id: u64,
    pub analyzer_version: String,
    pub media_sha256: String,
    pub reference_media_sha256: String,
    pub step_ms: u16,
    pub reference_start_ms: u32,
    pub reference_end_ms: u32,
    pub runs: Vec<AlignmentRun>,
    pub invalid: Vec<InvalidRange>,
    pub cost: f64,
}

fn is_sha256(value: &str) -> bool {
    value.len() == 64
        && value
            .bytes()
            .all(|byte| byte.is_ascii_digit() || (b'a'..=b'f').contains(&byte))
}

impl MediaAlignmentRecord {
    /// 기준 범위를 step 간격으로 덮는 점 수. 끝점이 격자에 걸리지 않으면 그 앞 점까지다
    pub fn expected_points(&self) -> usize {
        ((self.reference_end_ms - self.reference_start_ms) / u32::from(self.step_ms)) as usize + 1
    }

    pub fn validate(&self) -> Result<(), String> {
        let version = self.analyzer_version.trim();
        if version.is_empty() || version.len() > 32 || version != self.analyzer_version {
            return Err("analyzerVersion 은 앞뒤 공백 없는 1~32자여야 함".to_string());
        }
        if !is_sha256(&self.media_sha256) || !is_sha256(&self.reference_media_sha256) {
            return Err(
                "mediaSha256·referenceMediaSha256 은 소문자 16진수 64자여야 함".to_string(),
            );
        }
        if self.source_id == self.reference_source_id {
            return Err("기준 원본 자신의 줄은 넣지 않음".to_string());
        }
        if self.step_ms == 0 {
            return Err("stepMs 는 0보다 커야 함".to_string());
        }
        if self.reference_end_ms <= self.reference_start_ms {
            return Err("referenceEndMs 는 referenceStartMs 보다 커야 함".to_string());
        }
        let expected = self.expected_points();
        if expected > MAX_POSITIONS {
            return Err(format!("기준 범위가 너무 김: 점 {expected}개"));
        }
        self.validate_runs(expected)?;
        self.validate_invalid()?;
        if !self.cost.is_finite() || !(0.0..10.0).contains(&self.cost) {
            return Err("cost 는 0 이상 10 미만이어야 함".to_string());
        }
        Ok(())
    }

    /// 조각은 기준 시각 순으로 빈틈없이 이어지고, 조각 안에서는 줄지 않는다
    fn validate_runs(&self, expected: usize) -> Result<(), String> {
        let step = u32::from(self.step_ms);
        let mut next_start = self.reference_start_ms;
        let mut points = 0usize;
        if self.runs.is_empty() {
            return Err("runs 가 비었음".to_string());
        }
        for (index, run) in self.runs.iter().enumerate() {
            if run.positions_ms.is_empty() {
                return Err(format!("runs[{index}] 점이 없음"));
            }
            if run.reference_start_ms != next_start {
                return Err(format!(
                    "runs[{index}] 시작({})이 앞 조각에 이어지지 않음(기대 {next_start})",
                    run.reference_start_ms
                ));
            }
            if run.positions_ms.windows(2).any(|pair| pair[1] < pair[0]) {
                return Err(format!("runs[{index}] positionsMs 가 줄어듦"));
            }
            points += run.positions_ms.len();
            if points > expected {
                return Err(format!("runs 점 수가 기준 범위({expected}점)를 넘음"));
            }
            let length = u32::try_from(run.positions_ms.len()).unwrap_or(u32::MAX);
            next_start = next_start.saturating_add(length.saturating_mul(step));
        }
        if points != expected {
            return Err(format!(
                "runs 점 수({points})가 기준 범위로 셈한 값({expected})과 맞지 않음"
            ));
        }
        Ok(())
    }

    /// 무효 구간은 기준 범위 안에 시작 순으로 겹치지 않게 둔다
    fn validate_invalid(&self) -> Result<(), String> {
        let mut previous_end = self.reference_start_ms;
        for (index, range) in self.invalid.iter().enumerate() {
            if range.reference_end_ms <= range.reference_start_ms {
                return Err(format!("invalid[{index}] 끝이 시작보다 커야 함"));
            }
            if range.reference_start_ms < previous_end && index > 0 {
                return Err(format!(
                    "invalid[{index}] 가 앞 구간과 겹치거나 순서가 틀림"
                ));
            }
            if range.reference_start_ms < self.reference_start_ms
                || range.reference_end_ms > self.reference_end_ms
            {
                return Err(format!("invalid[{index}] 가 기준 범위 밖임"));
            }
            let reason = range.reason.trim();
            if reason.is_empty() || reason.len() > MAX_REASON_LEN {
                return Err(format!(
                    "invalid[{index}] reason 은 1~{MAX_REASON_LEN}자여야 함"
                ));
            }
            previous_end = range.reference_end_ms;
        }
        Ok(())
    }

    fn positions(&self) -> impl Iterator<Item = u32> + '_ {
        self.runs
            .iter()
            .flat_map(|run| run.positions_ms.iter().copied())
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentMutationCounts {
    pub inserted: u64,
    pub updated: u64,
    pub deleted: u64,
    pub total: u64,
}

impl MediaAlignmentMutationCounts {
    fn finish(mut self) -> Self {
        self.total = self.inserted + self.updated + self.deleted;
        self
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SkippedMediaAlignment {
    pub part_id: u64,
    /// 악장 전체를 건너뛰면 없다
    #[serde(skip_serializing_if = "Option::is_none")]
    pub source_id: Option<u64>,
    pub reason: &'static str,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaAlignmentLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub part_count: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub mutations: MediaAlignmentMutationCounts,
    pub planned_mutations: MediaAlignmentMutationCounts,
    pub skipped: Vec<SkippedMediaAlignment>,
}

#[derive(Debug)]
pub enum MediaAlignmentLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl MediaAlignmentLoadError {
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

impl fmt::Display for MediaAlignmentLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for MediaAlignmentLoadError {}

impl From<sqlx::Error> for MediaAlignmentLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// 한 악장 줄들이 함께 가져야 하는 값
#[derive(Debug, Clone, PartialEq, Eq)]
struct PartKey {
    piece_id: i32,
    reference_source_id: u64,
    reference_media_sha256: String,
    reference_start_ms: u32,
    reference_end_ms: u32,
    analyzer_version: String,
    step_ms: u16,
}

impl From<&MediaAlignmentRecord> for PartKey {
    fn from(record: &MediaAlignmentRecord) -> Self {
        Self {
            piece_id: record.piece_id,
            reference_source_id: record.reference_source_id,
            reference_media_sha256: record.reference_media_sha256.clone(),
            reference_start_ms: record.reference_start_ms,
            reference_end_ms: record.reference_end_ms,
            analyzer_version: record.analyzer_version.clone(),
            step_ms: record.step_ms,
        }
    }
}

/// JSONL 을 읽어 검증한다. 빈 줄은 건너뛴다.
/// 같은 (악장, 원본)이 두 번 나오거나, 한 악장의 줄이 기준·범위·방식을 달리하거나,
/// 한 작품의 줄이 방식·간격을 달리하면 거부한다
pub fn parse_records(
    text: &str,
    limit: Option<usize>,
) -> Result<Vec<MediaAlignmentRecord>, MediaAlignmentLoadError> {
    let mut records = Vec::new();
    let mut seen = HashSet::new();
    let mut parts: HashMap<u64, PartKey> = HashMap::new();
    let mut methods: HashMap<i32, (String, u16)> = HashMap::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: MediaAlignmentRecord = serde_json::from_str(line).map_err(|error| {
            MediaAlignmentLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        record.validate().map_err(|message| {
            MediaAlignmentLoadError::input("INVALID_ALIGNMENT", message, Some(line_number))
        })?;
        if !seen.insert((record.part_id, record.source_id)) {
            return Err(MediaAlignmentLoadError::input(
                "DUPLICATE_ALIGNMENT",
                format!(
                    "partId {} sourceId {} 가 두 번 나옴",
                    record.part_id, record.source_id
                ),
                Some(line_number),
            ));
        }
        let key = PartKey::from(&record);
        if let Some(first) = parts.get(&record.part_id) {
            if *first != key {
                return Err(MediaAlignmentLoadError::input(
                    "MIXED_PART",
                    format!(
                        "partId {} 의 줄이 작품·기준 원본·기준 범위·방식·간격 중 하나를 달리함",
                        record.part_id
                    ),
                    Some(line_number),
                ));
            }
        } else {
            parts.insert(record.part_id, key);
        }
        let method = (record.analyzer_version.clone(), record.step_ms);
        if let Some(first) = methods.get(&record.piece_id) {
            if *first != method {
                return Err(MediaAlignmentLoadError::input(
                    "MIXED_METHOD",
                    format!(
                        "pieceId {} 의 줄이 analyzerVersion·stepMs 를 달리함",
                        record.piece_id
                    ),
                    Some(line_number),
                ));
            }
        } else {
            methods.insert(record.piece_id, method);
        }
        records.push(record);
    }
    if let Some(limit) = limit {
        if records.len() > limit {
            return Err(MediaAlignmentLoadError::input(
                "LIMIT_EXCEEDED",
                format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                None,
            ));
        }
    }
    Ok(records)
}

#[derive(Debug, FromRow)]
struct StoredMediaAlignment {
    performance_source_id: u64,
    piece_id: i32,
    reference_source_id: u64,
    analyzer_version: String,
    media_sha256: String,
    reference_media_sha256: String,
    step_ms: u16,
    reference_start_ms: u32,
    reference_end_ms: u32,
    runs: String,
    invalid: String,
    cost: f64,
}

/// DB 에 든 값이 이 기록과 같은지. 비용은 열의 정밀도까지만 견준다
fn same_as_stored(record: &MediaAlignmentRecord, stored: &StoredMediaAlignment) -> bool {
    let Ok(runs) = serde_json::from_str::<Vec<AlignmentRun>>(&stored.runs) else {
        return false;
    };
    let Ok(invalid) = serde_json::from_str::<Vec<InvalidRange>>(&stored.invalid) else {
        return false;
    };
    stored.piece_id == record.piece_id
        && stored.reference_source_id == record.reference_source_id
        && stored.analyzer_version == record.analyzer_version
        && stored.media_sha256 == record.media_sha256
        && stored.reference_media_sha256 == record.reference_media_sha256
        && stored.step_ms == record.step_ms
        && stored.reference_start_ms == record.reference_start_ms
        && stored.reference_end_ms == record.reference_end_ms
        && (stored.cost - record.cost).abs() <= 0.000_05
        && runs == record.runs
        && invalid == record.invalid
}

#[derive(Debug, FromRow)]
struct PublishedSegment {
    start_ms: u32,
    end_ms: u32,
}

pub struct MediaAlignmentLoader;

impl MediaAlignmentLoader {
    pub async fn load(
        pool: &DbPool,
        options: &MediaAlignmentLoadOptions,
    ) -> Result<MediaAlignmentLoadReport, MediaAlignmentLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            MediaAlignmentLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options.limit)?;
        let mut by_part: BTreeMap<u64, Vec<&MediaAlignmentRecord>> = BTreeMap::new();
        for record in &records {
            by_part.entry(record.part_id).or_default().push(record);
        }

        let mut transaction = pool.begin().await?;
        let mut planned = MediaAlignmentMutationCounts::default();
        let mut unchanged = 0;
        let mut skipped = Vec::new();

        let input_parts: HashSet<u64> = by_part.keys().copied().collect();
        for (part_id, lines) in &by_part {
            Self::load_part(
                &mut transaction,
                *part_id,
                lines,
                &input_parts,
                &mut planned,
                &mut unchanged,
                &mut skipped,
            )
            .await?;
        }

        let planned = planned.finish();
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            MediaAlignmentMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };

        Ok(MediaAlignmentLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            part_count: by_part.len(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            unchanged,
            mutations,
            planned_mutations: planned,
            skipped,
        })
    }

    async fn load_part(
        transaction: &mut Transaction<'_, MySql>,
        part_id: u64,
        lines: &[&MediaAlignmentRecord],
        input_parts: &HashSet<u64>,
        planned: &mut MediaAlignmentMutationCounts,
        unchanged: &mut usize,
        skipped: &mut Vec<SkippedMediaAlignment>,
    ) -> Result<(), sqlx::Error> {
        let first = lines[0];
        if let Some(reason) = Self::part_problem(transaction, first, input_parts).await? {
            skipped.push(SkippedMediaAlignment {
                part_id,
                source_id: None,
                reason,
            });
            return Ok(());
        }

        let stored = sqlx::query_as::<_, StoredMediaAlignment>(
            "SELECT performance_source_id,
                    piece_id,
                    reference_source_id,
                    analyzer_version,
                    CAST(media_sha256 AS CHAR CHARACTER SET utf8mb4) AS media_sha256,
                    CAST(reference_media_sha256 AS CHAR CHARACTER SET utf8mb4) AS reference_media_sha256,
                    step_ms,
                    reference_start_ms,
                    reference_end_ms,
                    CAST(runs AS CHAR CHARACTER SET utf8mb4) AS runs,
                    CAST(invalid AS CHAR CHARACTER SET utf8mb4) AS invalid,
                    CAST(cost AS DOUBLE) AS cost
             FROM media_alignments
             WHERE piece_part_id = ?
             FOR UPDATE",
        )
        .bind(part_id)
        .fetch_all(&mut **transaction)
        .await?;
        let stored: HashMap<u64, StoredMediaAlignment> = stored
            .into_iter()
            .map(|row| (row.performance_source_id, row))
            .collect();

        let mut kept = HashSet::new();
        for record in lines {
            if let Some(reason) = Self::source_problem(transaction, record).await? {
                skipped.push(SkippedMediaAlignment {
                    part_id,
                    source_id: Some(record.source_id),
                    reason,
                });
                continue;
            }
            kept.insert(record.source_id);
            match stored.get(&record.source_id) {
                Some(row) if same_as_stored(record, row) => *unchanged += 1,
                Some(_) => {
                    Self::write(transaction, record).await?;
                    planned.updated += 1;
                }
                None => {
                    Self::write(transaction, record).await?;
                    planned.inserted += 1;
                }
            }
        }

        // 입력에 없거나 건너뛴 원본의 옛 줄은 지운다. 남기면 옛 기준을 가리키는 줄이 섞인다
        for source_id in stored.keys().filter(|id| !kept.contains(id)) {
            sqlx::query(
                "DELETE FROM media_alignments
                 WHERE piece_part_id = ? AND performance_source_id = ?",
            )
            .bind(part_id)
            .bind(source_id)
            .execute(&mut **transaction)
            .await?;
            planned.deleted += 1;
        }
        Ok(())
    }

    /// 지금 공개 원본 파일의 해시. 없으면 None
    async fn current_sha(
        transaction: &mut Transaction<'_, MySql>,
        source_id: u64,
    ) -> Result<Option<String>, sqlx::Error> {
        sqlx::query_scalar::<_, String>(
            "SELECT CAST(sha256 AS CHAR CHARACTER SET utf8mb4)
             FROM media_files
             WHERE performance_source_id = ? AND status = 'PUBLISHED' AND is_current = TRUE
             FOR UPDATE",
        )
        .bind(source_id)
        .fetch_optional(&mut **transaction)
        .await
    }

    /// 이 원본의 이 악장 공개 구간. 없으면 None
    async fn published_segment(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaAlignmentRecord,
        source_id: u64,
    ) -> Result<Option<PublishedSegment>, sqlx::Error> {
        sqlx::query_as::<_, PublishedSegment>(
            "SELECT start_ms, end_ms
             FROM source_segments
             WHERE performance_source_id = ?
               AND piece_id = ?
               AND piece_part_id = ?
               AND editorial_status = 'PUBLISHED'
             FOR UPDATE",
        )
        .bind(source_id)
        .bind(record.piece_id)
        .bind(record.part_id)
        .fetch_optional(&mut **transaction)
        .await
    }

    /// 악장 전체를 건너뛸 이유. 악장이 없거나, 입력 밖 같은 작품 악장과 방식이 다르거나,
    /// 기준 원본의 파일·구간이 이 지도를 만든 것과 다르면 건너뛴다
    async fn part_problem(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaAlignmentRecord,
        input_parts: &HashSet<u64>,
    ) -> Result<Option<&'static str>, sqlx::Error> {
        let part_exists = sqlx::query_scalar::<_, i64>(
            "SELECT EXISTS(SELECT 1 FROM piece_parts WHERE id = ? AND piece_id = ?)",
        )
        .bind(record.part_id)
        .bind(record.piece_id)
        .fetch_one(&mut **transaction)
        .await?
            == 1;
        if !part_exists {
            return Ok(Some("PART_NOT_FOUND"));
        }
        let other_methods = sqlx::query_as::<_, (u64, String, u16)>(
            "SELECT piece_part_id, analyzer_version, step_ms
             FROM media_alignments
             WHERE piece_id = ?
             FOR UPDATE",
        )
        .bind(record.piece_id)
        .fetch_all(&mut **transaction)
        .await?;
        if other_methods.iter().any(|(part_id, version, step_ms)| {
            !input_parts.contains(part_id)
                && (*version != record.analyzer_version || *step_ms != record.step_ms)
        }) {
            return Ok(Some("PIECE_METHOD_MISMATCH"));
        }
        match Self::current_sha(transaction, record.reference_source_id).await? {
            None => return Ok(Some("REFERENCE_MEDIA_NOT_FOUND")),
            Some(sha) if sha != record.reference_media_sha256 => {
                return Ok(Some("REFERENCE_MEDIA_CHANGED"));
            }
            Some(_) => {}
        }
        match Self::published_segment(transaction, record, record.reference_source_id).await? {
            None => Ok(Some("REFERENCE_SEGMENT_NOT_FOUND")),
            Some(segment)
                if segment.start_ms != record.reference_start_ms
                    || segment.end_ms != record.reference_end_ms =>
            {
                Ok(Some("REFERENCE_SEGMENT_CHANGED"))
            }
            Some(_) => Ok(None),
        }
    }

    /// 이 줄만 건너뛸 이유. 원본 파일이 다르거나 지도가 이 원본의 공개 구간 밖을 가리키면 건너뛴다
    async fn source_problem(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaAlignmentRecord,
    ) -> Result<Option<&'static str>, sqlx::Error> {
        match Self::current_sha(transaction, record.source_id).await? {
            None => return Ok(Some("MEDIA_NOT_FOUND")),
            Some(sha) if sha != record.media_sha256 => return Ok(Some("MEDIA_CHANGED")),
            Some(_) => {}
        }
        let Some(segment) = Self::published_segment(transaction, record, record.source_id).await?
        else {
            return Ok(Some("SEGMENT_NOT_FOUND"));
        };
        if record
            .positions()
            .any(|position| position < segment.start_ms || position > segment.end_ms)
        {
            return Ok(Some("SEGMENT_CHANGED"));
        }
        Ok(None)
    }

    async fn write(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaAlignmentRecord,
    ) -> Result<(), sqlx::Error> {
        let runs = serde_json::to_string(&record.runs)
            .map_err(|error| sqlx::Error::Protocol(format!("지도 직렬화 실패: {error}")))?;
        let invalid = serde_json::to_string(&record.invalid)
            .map_err(|error| sqlx::Error::Protocol(format!("무효 구간 직렬화 실패: {error}")))?;
        sqlx::query(
            "INSERT INTO media_alignments
                 (piece_part_id, piece_id, performance_source_id, reference_source_id,
                  analyzer_version, media_sha256, reference_media_sha256, step_ms,
                  reference_start_ms, reference_end_ms, runs, invalid, cost)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, CAST(? AS JSON), CAST(? AS JSON), ?)
             ON DUPLICATE KEY UPDATE
                 piece_id = VALUES(piece_id),
                 reference_source_id = VALUES(reference_source_id),
                 analyzer_version = VALUES(analyzer_version),
                 media_sha256 = VALUES(media_sha256),
                 reference_media_sha256 = VALUES(reference_media_sha256),
                 step_ms = VALUES(step_ms),
                 reference_start_ms = VALUES(reference_start_ms),
                 reference_end_ms = VALUES(reference_end_ms),
                 runs = VALUES(runs),
                 invalid = VALUES(invalid),
                 cost = VALUES(cost)",
        )
        .bind(record.part_id)
        .bind(record.piece_id)
        .bind(record.source_id)
        .bind(record.reference_source_id)
        .bind(&record.analyzer_version)
        .bind(&record.media_sha256)
        .bind(&record.reference_media_sha256)
        .bind(record.step_ms)
        .bind(record.reference_start_ms)
        .bind(record.reference_end_ms)
        .bind(runs)
        .bind(invalid)
        .bind(record.cost)
        .execute(&mut **transaction)
        .await?;
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::parse_records;
    use serde_json::{json, Value};

    fn line(source: u64, reference: u64, runs: Value, invalid: Value) -> String {
        json!({
            "pieceId": 75,
            "partId": 40504,
            "sourceId": source,
            "referenceSourceId": reference,
            "analyzerVersion": "chroma-dtw-chain-v1",
            "mediaSha256": "a".repeat(64),
            "referenceMediaSha256": "b".repeat(64),
            "stepMs": 500,
            "referenceStartMs": 10_000,
            "referenceEndMs": 12_200,
            "runs": runs,
            "invalid": invalid,
            "cost": 0.035,
        })
        .to_string()
    }

    fn one_run() -> Value {
        json!([{"referenceStartMs": 10_000, "positionsMs": [0, 400, 900, 1300, 1800]}])
    }

    #[test]
    fn single_and_folded_runs_are_parsed() {
        assert_eq!(
            parse_records(&line(57, 62, one_run(), json!([])), None)
                .expect("한 조각")
                .len(),
            1
        );
        // 반복을 접은 지도: 둘째 판이 첫째 판과 같은 곳으로 되돌아간다
        let folded = json!([
            {"referenceStartMs": 10_000, "positionsMs": [0, 400, 900]},
            {"referenceStartMs": 11_500, "positionsMs": [0, 400]},
        ]);
        let invalid =
            json!([{"referenceStartMs": 10_500, "referenceEndMs": 11_000, "reason": "landmark"}]);
        let records = parse_records(&line(57, 62, folded, invalid), None).expect("두 조각");
        assert_eq!(records[0].runs.len(), 2);
        assert_eq!(records[0].expected_points(), 5);
    }

    #[test]
    fn broken_runs_are_rejected() {
        let cases = [
            // 조각 안에서 줄어듦
            json!([{"referenceStartMs": 10_000, "positionsMs": [0, 400, 300, 1300, 1800]}]),
            // 점 수가 기준 범위와 다름
            json!([{"referenceStartMs": 10_000, "positionsMs": [0, 400, 900, 1300]}]),
            // 첫 조각이 기준 시작에서 시작하지 않음
            json!([{"referenceStartMs": 10_500, "positionsMs": [0, 400, 900, 1300, 1800]}]),
            // 조각 사이 빈틈
            json!([
                {"referenceStartMs": 10_000, "positionsMs": [0, 400]},
                {"referenceStartMs": 11_500, "positionsMs": [0, 400, 900]},
            ]),
            // 빈 조각
            json!([{"referenceStartMs": 10_000, "positionsMs": []}]),
            json!([]),
        ];
        for runs in cases {
            assert!(
                parse_records(&line(57, 62, runs.clone(), json!([])), None).is_err(),
                "{runs}"
            );
        }
    }

    #[test]
    fn broken_invalid_ranges_are_rejected() {
        let cases = [
            json!([{"referenceStartMs": 9_000, "referenceEndMs": 11_000, "reason": "slope"}]),
            json!([{"referenceStartMs": 11_000, "referenceEndMs": 11_000, "reason": "slope"}]),
            json!([
                {"referenceStartMs": 10_000, "referenceEndMs": 11_000, "reason": "slope"},
                {"referenceStartMs": 10_500, "referenceEndMs": 11_500, "reason": "chroma"},
            ]),
            json!([{"referenceStartMs": 10_000, "referenceEndMs": 11_000, "reason": " "}]),
        ];
        for invalid in cases {
            assert!(
                parse_records(&line(57, 62, one_run(), invalid.clone()), None).is_err(),
                "{invalid}"
            );
        }
    }

    #[test]
    fn reference_line_duplicates_and_mixed_parts_are_rejected() {
        assert!(parse_records(&line(62, 62, one_run(), json!([])), None).is_err());
        let a = line(57, 62, one_run(), json!([]));
        assert!(parse_records(&format!("{a}\n{a}"), None).is_err());
        let other_reference = line(58, 57, one_run(), json!([]));
        assert!(parse_records(&format!("{a}\n{other_reference}"), None).is_err());
        let same_reference = line(58, 62, one_run(), json!([]));
        assert_eq!(
            parse_records(&format!("{a}\n{same_reference}"), None)
                .expect("같은 기준")
                .len(),
            2
        );
        let extra = a.replacen('{', r#"{"extra":1,"#, 1);
        assert!(parse_records(&extra, None).is_err());
        assert!(parse_records(&a, Some(0)).is_err());
    }

    #[test]
    fn mixed_method_within_piece_is_rejected() {
        let a = line(57, 62, one_run(), json!([]));
        let other_part = a
            .replace("40504", "40503")
            .replace("chroma-dtw-chain-v1", "chroma-dtw-chain-v2");
        assert!(parse_records(&format!("{a}\n{other_part}"), None).is_err());
    }
}
