//! 원본 파일(전곡) 작품 단위 정렬 지도 적재기.
//!
//! 악장 행(`piece_parts`)이 없는 단악장 곡을 작품 전체(WORK 원본 구간) 한 단위로 맞춘 지도를
//! `media_work_alignments` 에 넣는다. 줄 모양은 `media_alignment_loader` 의 줄에서 `partId` 만 뺀 것이고
//! 조각·무효 구간 검증도 그 적재기와 같다.
//!
//! 첫 SQL 전에 모든 줄을 검증하고, 한 트랜잭션에서 넣는다. 같은 입력을 다시 넣으면 바뀌는 것이 없다
//! (두 번째 dry-run 의 계획 변경 수는 0 이다).
//!
//! 작품을 한 단위로 다룬다. 한 작품의 줄은 모두 같은 기준 원본·기준 범위·방식·간격이어야 하고, 기준 원본 자신의 줄은 없다.
//! 작품을 넣으면 입력에 없거나 건너뛴 원본의 옛 줄은 지운다(기준이 바뀐 옛 지도가 섞이지 않게).
//! 작품이 없거나 악장 행이 있거나(악장 지도는 `media_alignments` 몫), 기준 원본의 지금 파일 해시가 다르거나
//! 기준 범위가 기준의 공개 WORK 원본 구간과 다르면 그 작품 전체를 건너뛰고 옛 줄은 그대로 둔다.
//! 원본 하나의 해시·구간이 맞지 않으면 그 줄만 건너뛴다.

use serde::{Deserialize, Serialize};
use sqlx::{FromRow, MySql, Transaction};
use std::{
    collections::{BTreeMap, HashMap, HashSet},
    fs,
    path::PathBuf,
};

use crate::{
    db::DbPool,
    media_alignment_loader::{
        AlignmentRun, InvalidRange, MediaAlignmentLoadError, MediaAlignmentMutationCounts,
        MediaAlignmentRecord,
    },
};

#[derive(Debug, Clone)]
pub struct MediaWorkAlignmentLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    /// 입력이 이 줄 수를 넘으면 적재하지 않는다
    pub limit: Option<usize>,
    pub run_id: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct MediaWorkAlignmentRecord {
    pub piece_id: i32,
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

impl MediaWorkAlignmentRecord {
    /// 악장 지도 줄과 같은 규칙으로 검증한다. 검증은 악장 id 를 보지 않으므로 0 을 둔다
    pub fn validate(&self) -> Result<(), String> {
        MediaAlignmentRecord {
            piece_id: self.piece_id,
            part_id: 0,
            source_id: self.source_id,
            reference_source_id: self.reference_source_id,
            analyzer_version: self.analyzer_version.clone(),
            media_sha256: self.media_sha256.clone(),
            reference_media_sha256: self.reference_media_sha256.clone(),
            step_ms: self.step_ms,
            reference_start_ms: self.reference_start_ms,
            reference_end_ms: self.reference_end_ms,
            runs: self.runs.clone(),
            invalid: self.invalid.clone(),
            cost: self.cost,
        }
        .validate()
    }

    fn positions(&self) -> impl Iterator<Item = u32> + '_ {
        self.runs
            .iter()
            .flat_map(|run| run.positions_ms.iter().copied())
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SkippedMediaWorkAlignment {
    pub piece_id: i32,
    /// 작품 전체를 건너뛰면 없다
    #[serde(skip_serializing_if = "Option::is_none")]
    pub source_id: Option<u64>,
    pub reason: &'static str,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaWorkAlignmentLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub piece_count: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub mutations: MediaAlignmentMutationCounts,
    pub planned_mutations: MediaAlignmentMutationCounts,
    pub skipped: Vec<SkippedMediaWorkAlignment>,
}

/// 한 작품 줄들이 함께 가져야 하는 값
#[derive(Debug, Clone, PartialEq, Eq)]
struct PieceKey {
    reference_source_id: u64,
    reference_media_sha256: String,
    reference_start_ms: u32,
    reference_end_ms: u32,
    analyzer_version: String,
    step_ms: u16,
}

impl From<&MediaWorkAlignmentRecord> for PieceKey {
    fn from(record: &MediaWorkAlignmentRecord) -> Self {
        Self {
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
/// 같은 (작품, 원본)이 두 번 나오거나 한 작품의 줄이 기준·범위·방식·간격을 달리하면 거부한다
pub fn parse_records(
    text: &str,
    limit: Option<usize>,
) -> Result<Vec<MediaWorkAlignmentRecord>, MediaAlignmentLoadError> {
    let mut records = Vec::new();
    let mut seen = HashSet::new();
    let mut pieces: HashMap<i32, PieceKey> = HashMap::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: MediaWorkAlignmentRecord =
            serde_json::from_str(line).map_err(|error| MediaAlignmentLoadError::Input {
                code: "INVALID_JSON",
                message: error.to_string(),
                line: Some(line_number),
            })?;
        record
            .validate()
            .map_err(|message| MediaAlignmentLoadError::Input {
                code: "INVALID_ALIGNMENT",
                message,
                line: Some(line_number),
            })?;
        if !seen.insert((record.piece_id, record.source_id)) {
            return Err(MediaAlignmentLoadError::Input {
                code: "DUPLICATE_ALIGNMENT",
                message: format!(
                    "pieceId {} sourceId {} 가 두 번 나옴",
                    record.piece_id, record.source_id
                ),
                line: Some(line_number),
            });
        }
        let key = PieceKey::from(&record);
        if let Some(first) = pieces.get(&record.piece_id) {
            if *first != key {
                return Err(MediaAlignmentLoadError::Input {
                    code: "MIXED_PIECE",
                    message: format!(
                        "pieceId {} 의 줄이 기준 원본·기준 범위·방식·간격 중 하나를 달리함",
                        record.piece_id
                    ),
                    line: Some(line_number),
                });
            }
        } else {
            pieces.insert(record.piece_id, key);
        }
        records.push(record);
    }
    if let Some(limit) = limit {
        if records.len() > limit {
            return Err(MediaAlignmentLoadError::Input {
                code: "LIMIT_EXCEEDED",
                message: format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                line: None,
            });
        }
    }
    Ok(records)
}

#[derive(Debug, FromRow)]
struct StoredWorkAlignment {
    performance_source_id: u64,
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
fn same_as_stored(record: &MediaWorkAlignmentRecord, stored: &StoredWorkAlignment) -> bool {
    let Ok(runs) = serde_json::from_str::<Vec<AlignmentRun>>(&stored.runs) else {
        return false;
    };
    let Ok(invalid) = serde_json::from_str::<Vec<InvalidRange>>(&stored.invalid) else {
        return false;
    };
    stored.reference_source_id == record.reference_source_id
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

pub struct MediaWorkAlignmentLoader;

impl MediaWorkAlignmentLoader {
    pub async fn load(
        pool: &DbPool,
        options: &MediaWorkAlignmentLoadOptions,
    ) -> Result<MediaWorkAlignmentLoadReport, MediaAlignmentLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            MediaAlignmentLoadError::Input {
                code: "INPUT_READ_ERROR",
                message: format!("입력을 읽을 수 없음: {error}"),
                line: None,
            }
        })?;
        let records = parse_records(&text, options.limit)?;
        let mut by_piece: BTreeMap<i32, Vec<&MediaWorkAlignmentRecord>> = BTreeMap::new();
        for record in &records {
            by_piece.entry(record.piece_id).or_default().push(record);
        }

        let mut transaction = pool.begin().await?;
        let mut planned = MediaAlignmentMutationCounts::default();
        let mut unchanged = 0;
        let mut skipped = Vec::new();
        for (piece_id, lines) in &by_piece {
            Self::load_piece(
                &mut transaction,
                *piece_id,
                lines,
                &mut planned,
                &mut unchanged,
                &mut skipped,
            )
            .await?;
        }

        planned.total = planned.inserted + planned.updated + planned.deleted;
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            MediaAlignmentMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };

        Ok(MediaWorkAlignmentLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            piece_count: by_piece.len(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            unchanged,
            mutations,
            planned_mutations: planned,
            skipped,
        })
    }

    async fn load_piece(
        transaction: &mut Transaction<'_, MySql>,
        piece_id: i32,
        lines: &[&MediaWorkAlignmentRecord],
        planned: &mut MediaAlignmentMutationCounts,
        unchanged: &mut usize,
        skipped: &mut Vec<SkippedMediaWorkAlignment>,
    ) -> Result<(), sqlx::Error> {
        let first = lines[0];
        if let Some(reason) = Self::piece_problem(transaction, first).await? {
            skipped.push(SkippedMediaWorkAlignment {
                piece_id,
                source_id: None,
                reason,
            });
            return Ok(());
        }

        let stored = sqlx::query_as::<_, StoredWorkAlignment>(
            "SELECT performance_source_id,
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
             FROM media_work_alignments
             WHERE piece_id = ?
             FOR UPDATE",
        )
        .bind(piece_id)
        .fetch_all(&mut **transaction)
        .await?;
        let stored: HashMap<u64, StoredWorkAlignment> = stored
            .into_iter()
            .map(|row| (row.performance_source_id, row))
            .collect();

        let mut kept = HashSet::new();
        for record in lines {
            if let Some(reason) = Self::source_problem(transaction, record).await? {
                skipped.push(SkippedMediaWorkAlignment {
                    piece_id,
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
                "DELETE FROM media_work_alignments
                 WHERE piece_id = ? AND performance_source_id = ?",
            )
            .bind(piece_id)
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

    /// 이 원본의 이 작품 공개 WORK 원본 구간(악장 id 가 NULL 인 줄). 없으면 None
    async fn published_work_segment(
        transaction: &mut Transaction<'_, MySql>,
        piece_id: i32,
        source_id: u64,
    ) -> Result<Option<PublishedSegment>, sqlx::Error> {
        sqlx::query_as::<_, PublishedSegment>(
            "SELECT start_ms, end_ms
             FROM source_segments
             WHERE performance_source_id = ?
               AND piece_id = ?
               AND piece_part_id IS NULL
               AND editorial_status = 'PUBLISHED'
             FOR UPDATE",
        )
        .bind(source_id)
        .bind(piece_id)
        .fetch_optional(&mut **transaction)
        .await
    }

    /// 작품 전체를 건너뛸 이유. 작품이 없거나, 악장 행이 있거나, 기준 원본의 파일·구간이 이 지도를 만든 것과 다르면 건너뛴다
    async fn piece_problem(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaWorkAlignmentRecord,
    ) -> Result<Option<&'static str>, sqlx::Error> {
        let piece_exists =
            sqlx::query_scalar::<_, i64>("SELECT EXISTS(SELECT 1 FROM pieces WHERE id = ?)")
                .bind(record.piece_id)
                .fetch_one(&mut **transaction)
                .await?
                == 1;
        if !piece_exists {
            return Ok(Some("PIECE_NOT_FOUND"));
        }
        let has_parts = sqlx::query_scalar::<_, i64>(
            "SELECT EXISTS(SELECT 1 FROM piece_parts WHERE piece_id = ?)",
        )
        .bind(record.piece_id)
        .fetch_one(&mut **transaction)
        .await?
            == 1;
        if has_parts {
            return Ok(Some("PIECE_HAS_PARTS"));
        }
        match Self::current_sha(transaction, record.reference_source_id).await? {
            None => return Ok(Some("REFERENCE_MEDIA_NOT_FOUND")),
            Some(sha) if sha != record.reference_media_sha256 => {
                return Ok(Some("REFERENCE_MEDIA_CHANGED"));
            }
            Some(_) => {}
        }
        match Self::published_work_segment(transaction, record.piece_id, record.reference_source_id)
            .await?
        {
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

    /// 이 줄만 건너뛸 이유. 원본 파일이 다르거나 지도가 이 원본의 공개 WORK 구간 밖을 가리키면 건너뛴다
    async fn source_problem(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaWorkAlignmentRecord,
    ) -> Result<Option<&'static str>, sqlx::Error> {
        match Self::current_sha(transaction, record.source_id).await? {
            None => return Ok(Some("MEDIA_NOT_FOUND")),
            Some(sha) if sha != record.media_sha256 => return Ok(Some("MEDIA_CHANGED")),
            Some(_) => {}
        }
        let Some(segment) =
            Self::published_work_segment(transaction, record.piece_id, record.source_id).await?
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
        record: &MediaWorkAlignmentRecord,
    ) -> Result<(), sqlx::Error> {
        let runs = serde_json::to_string(&record.runs)
            .map_err(|error| sqlx::Error::Protocol(format!("지도 직렬화 실패: {error}")))?;
        let invalid = serde_json::to_string(&record.invalid)
            .map_err(|error| sqlx::Error::Protocol(format!("무효 구간 직렬화 실패: {error}")))?;
        sqlx::query(
            "INSERT INTO media_work_alignments
                 (piece_id, performance_source_id, reference_source_id,
                  analyzer_version, media_sha256, reference_media_sha256, step_ms,
                  reference_start_ms, reference_end_ms, runs, invalid, cost)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, CAST(? AS JSON), CAST(? AS JSON), ?)
             ON DUPLICATE KEY UPDATE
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

    fn line(piece: i32, source: u64, reference: u64, runs: Value) -> String {
        json!({
            "pieceId": piece,
            "sourceId": source,
            "referenceSourceId": reference,
            "analyzerVersion": "chroma-dtw-chain-v1",
            "mediaSha256": "a".repeat(64),
            "referenceMediaSha256": "b".repeat(64),
            "stepMs": 500,
            "referenceStartMs": 0,
            "referenceEndMs": 2_000,
            "runs": runs,
            "invalid": [],
            "cost": 0.035,
        })
        .to_string()
    }

    fn one_run() -> Value {
        json!([{"referenceStartMs": 0, "positionsMs": [0, 400, 900, 1300, 1800]}])
    }

    #[test]
    fn work_lines_are_parsed_and_checked_like_part_lines() {
        let a = line(103, 453, 456, one_run());
        let b = line(103, 455, 456, one_run());
        assert_eq!(
            parse_records(&format!("{a}\n\n{b}\n"), None)
                .expect("두 줄")
                .len(),
            2
        );
        // 점 수가 기준 범위와 다름
        let short = line(
            103,
            453,
            456,
            json!([{"referenceStartMs": 0, "positionsMs": [0, 400]}]),
        );
        assert!(parse_records(&short, None).is_err());
        // 기준 원본 자신의 줄
        assert!(parse_records(&line(103, 456, 456, one_run()), None).is_err());
        // 악장 지도 줄(partId)·초안 표식(scope)은 받지 않는다
        let with_part = a.replacen('{', r#"{"partId":1,"#, 1);
        assert!(parse_records(&with_part, None).is_err());
        let draft = a.replacen('{', r#"{"scope":"work","piecePartId":null,"#, 1);
        assert!(parse_records(&draft, None).is_err());
    }

    #[test]
    fn duplicates_mixed_reference_and_limit_are_rejected() {
        let a = line(103, 453, 456, one_run());
        assert!(parse_records(&format!("{a}\n{a}"), None).is_err());
        let other_reference = line(103, 455, 453, one_run());
        assert!(parse_records(&format!("{a}\n{other_reference}"), None).is_err());
        let other_piece = line(104, 455, 453, one_run());
        assert_eq!(
            parse_records(&format!("{a}\n{other_piece}"), None)
                .expect("다른 작품")
                .len(),
            2
        );
        assert!(parse_records(&a, Some(0)).is_err());
    }
}
