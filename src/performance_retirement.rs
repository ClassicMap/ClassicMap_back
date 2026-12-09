//! 연주 퇴역 적재기.
//!
//! 퇴역 목록(`retire.jsonl`)을 읽어 한 트랜잭션에서 연주를 RETIRED 로 내린다. 연주를 DELETE 하지
//! 않는다(노트·추천 비교가 CASCADE 로 사라짐).
//!
//! - `performances`: `publish_status = 'RETIRED'`, `retired_at`, `retire_reason`,
//!   `superseded_by_performance_id`
//! - `performance_listening_notes`: `editorial_status = 'RETIRED'`
//! - `clip_assets`, `sector_featured_pairs` 는 손대지 않는다. 저장된 세션이 옛 `clipUrl` 을 들고
//!   있고, 추천 비교는 API 조인에서 저절로 빠진다.
//! - 건드린 구간마다 공개 주 연주자를 비교 API 와 같은 정의(`PUBLIC_COMPARISON_CTE`)로 퇴역
//!   전후에 센다. 3명 이상이던 구간이 3명 밑으로 떨어지면 전체를 되돌린다. dry-run 도 같다.
//!   원래 공개가 아니던 구간(초안, 숨김, 이미 3명 미만)은 막지 않는다.
//! - 수동 데이터(`origin = 'manual'` 또는 `editor_locked`)는 줄의 `overrideEditorLock: true` 와 CLI 의
//!   `--allow-editor-lock-override` 가 둘 다
//!   있을 때만 내리고, 그렇게 내린 연주를 보고서 `editorLockOverrides` 에 따로 적는다.
//! - 이미 같은 값으로 RETIRED 면 바꾸지 않는다(두 번째 계획 0).

use serde::{Deserialize, Serialize};
use sqlx::{FromRow, MySql, Transaction};
use std::{
    collections::{btree_map::Entry, BTreeMap, BTreeSet, HashSet},
    fmt, fs,
    path::PathBuf,
};

use crate::{comparison::repository::PUBLIC_COMPARISON_CTE, db::DbPool};

/// 비교 API 가 구간을 내보내는 공개 주 연주자 수 하한(`public_sector`)
pub const MIN_PRIMARY_ARTISTS: i64 = 3;
const REASONS: [&str; 3] = ["performer_swap", "source_dead", "source_replaced"];

#[derive(Debug, Clone)]
pub struct RetirementOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    pub limit: Option<usize>,
    pub run_id: Option<String>,
    /// 수동 데이터를 내리려면 줄의 overrideEditorLock 과 이 플래그(--allow-editor-lock-override)가 둘 다 있어야 한다
    pub allow_editor_lock_override: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct RetirementRecord {
    pub performance_id: i32,
    /// 잘못된 연주를 내리지 않도록 구간을 같이 적는다
    pub sector_id: i32,
    pub reason: String,
    #[serde(default)]
    pub superseded_by_performance_id: Option<i32>,
    #[serde(default)]
    pub override_editor_lock: bool,
}

impl RetirementRecord {
    fn validate(&self) -> Result<(), String> {
        if self.performance_id <= 0 || self.sector_id <= 0 {
            return Err("performanceId·sectorId 는 양의 정수여야 함".to_string());
        }
        if !REASONS.contains(&self.reason.as_str()) {
            return Err(format!("reason 은 {} 중 하나여야 함", REASONS.join("|")));
        }
        if self.superseded_by_performance_id == Some(self.performance_id) {
            return Err("supersededByPerformanceId 가 자기 자신임".to_string());
        }
        Ok(())
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct RetirementMutationCounts {
    pub performances_retired: u64,
    pub notes_retired: u64,
    pub total: u64,
}

impl RetirementMutationCounts {
    fn finish(mut self) -> Self {
        self.total = self.performances_retired + self.notes_retired;
        self
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SectorAfterRetirement {
    pub sector_id: i32,
    /// 퇴역 전 공개 주 연주자 수
    pub primary_artist_count_before: i64,
    pub primary_artist_count: i64,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct RetirementReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub mutations: RetirementMutationCounts,
    pub planned_mutations: RetirementMutationCounts,
    pub sectors: Vec<SectorAfterRetirement>,
    /// 수동 데이터(origin=manual 또는 editor_locked)라 overrideEditorLock 으로 내린 연주
    pub editor_lock_overrides: Vec<i32>,
}

#[derive(Debug)]
pub enum RetirementError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl RetirementError {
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

impl fmt::Display for RetirementError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for RetirementError {}

impl From<sqlx::Error> for RetirementError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// JSONL 을 읽어 검증한다. 같은 연주가 두 번 나오거나, 내릴 연주가 다른 줄의 후임이면 거부한다
pub fn parse_records(
    text: &str,
    limit: Option<usize>,
) -> Result<Vec<(usize, RetirementRecord)>, RetirementError> {
    let mut records = Vec::new();
    let mut seen = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: RetirementRecord = serde_json::from_str(line).map_err(|error| {
            RetirementError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        record.validate().map_err(|message| {
            RetirementError::input("INVALID_RETIREMENT", message, Some(line_number))
        })?;
        if !seen.insert(record.performance_id) {
            return Err(RetirementError::input(
                "DUPLICATE_PERFORMANCE",
                format!("performanceId {} 가 두 번 나옴", record.performance_id),
                Some(line_number),
            ));
        }
        records.push((line_number, record));
    }
    for (line, record) in &records {
        if let Some(successor) = record.superseded_by_performance_id {
            if seen.contains(&successor) {
                return Err(RetirementError::input(
                    "SUCCESSOR_RETIRED",
                    format!("후임 연주 {successor} 도 이 목록에서 내려감"),
                    Some(*line),
                ));
            }
        }
    }
    if let Some(limit) = limit {
        if records.len() > limit {
            return Err(RetirementError::input(
                "LIMIT_EXCEEDED",
                format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                None,
            ));
        }
    }
    Ok(records)
}

#[derive(Debug, FromRow)]
struct StoredPerformance {
    sector_id: i32,
    publish_status: String,
    origin: String,
    editor_locked: bool,
    retire_reason: Option<String>,
    superseded_by_performance_id: Option<i32>,
}

struct AppliedRetirement {
    planned: RetirementMutationCounts,
    unchanged: usize,
    sectors: Vec<SectorAfterRetirement>,
    /// overrideEditorLock 으로 내린 수동 데이터
    editor_lock_overrides: Vec<i32>,
}

pub struct PerformanceRetirement;

impl PerformanceRetirement {
    pub async fn run(
        pool: &DbPool,
        options: &RetirementOptions,
    ) -> Result<RetirementReport, RetirementError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            RetirementError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options.limit)?;

        let mut transaction = pool.begin().await?;
        let applied = match Self::apply_all(
            &mut transaction,
            &records,
            options.allow_editor_lock_override,
        )
        .await
        {
            Ok(value) => value,
            Err(error) => {
                transaction.rollback().await?;
                return Err(error);
            }
        };
        let planned = applied.planned.finish();
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            RetirementMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };

        Ok(RetirementReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            unchanged: applied.unchanged,
            mutations,
            planned_mutations: planned,
            sectors: applied.sectors,
            editor_lock_overrides: applied.editor_lock_overrides,
        })
    }

    async fn apply_all(
        transaction: &mut Transaction<'_, MySql>,
        records: &[(usize, RetirementRecord)],
        allow_override: bool,
    ) -> Result<AppliedRetirement, RetirementError> {
        let mut planned = RetirementMutationCounts::default();
        let mut unchanged = 0;
        let mut touched_sectors = BTreeSet::new();
        let mut editor_lock_overrides = Vec::new();
        let mut counts_before = BTreeMap::new();
        for (_, record) in records {
            if let Entry::Vacant(entry) = counts_before.entry(record.sector_id) {
                entry.insert(Self::public_primary_artists(transaction, record.sector_id).await?);
            }
        }
        for (line, record) in records {
            let before = planned.performances_retired + planned.notes_retired;
            if Self::apply(transaction, *line, record, allow_override, &mut planned).await? {
                editor_lock_overrides.push(record.performance_id);
            }
            if planned.performances_retired + planned.notes_retired == before {
                unchanged += 1;
            }
            touched_sectors.insert(record.sector_id);
        }

        let mut sectors = Vec::new();
        for sector_id in touched_sectors {
            let primary_artist_count_before = counts_before.get(&sector_id).copied().unwrap_or(0);
            let primary_artist_count = Self::public_primary_artists(transaction, sector_id).await?;
            // 원래 공개가 아니던 구간(초안, 숨김, 이미 3명 미만)은 막지 않는다. 죽은 원본도 내릴 수 있어야 한다
            if primary_artist_count_before >= MIN_PRIMARY_ARTISTS
                && primary_artist_count < MIN_PRIMARY_ARTISTS
            {
                return Err(RetirementError::input(
                    "SECTOR_BELOW_MINIMUM",
                    format!(
                        "퇴역 뒤 구간 {sector_id} 의 공개 주 연주자가 {primary_artist_count_before}명에서 {primary_artist_count}명이 되어 {MIN_PRIMARY_ARTISTS}명 미만임. 새 연주를 먼저 발행할 것. 전체를 되돌림"
                    ),
                    None,
                ));
            }
            sectors.push(SectorAfterRetirement {
                sector_id,
                primary_artist_count_before,
                primary_artist_count,
            });
        }
        Ok(AppliedRetirement {
            planned,
            unchanged,
            sectors,
            editor_lock_overrides,
        })
    }

    async fn apply(
        transaction: &mut Transaction<'_, MySql>,
        line: usize,
        record: &RetirementRecord,
        allow_override: bool,
        planned: &mut RetirementMutationCounts,
    ) -> Result<bool, RetirementError> {
        let line = Some(line);
        let stored = sqlx::query_as::<_, StoredPerformance>(
            "SELECT sector_id,
                    CAST(publish_status AS CHAR CHARACTER SET utf8mb4) AS publish_status,
                    CAST(origin AS CHAR CHARACTER SET utf8mb4) AS origin,
                    editor_locked,
                    CAST(retire_reason AS CHAR CHARACTER SET utf8mb4) AS retire_reason,
                    superseded_by_performance_id
             FROM performances WHERE id = ? FOR UPDATE",
        )
        .bind(record.performance_id)
        .fetch_optional(&mut **transaction)
        .await?
        .ok_or_else(|| {
            RetirementError::input(
                "PERFORMANCE_NOT_FOUND",
                format!("연주 {} 이 없음", record.performance_id),
                line,
            )
        })?;
        if stored.sector_id != record.sector_id {
            return Err(RetirementError::input(
                "SECTOR_MISMATCH",
                format!(
                    "연주 {} 의 구간은 {} 임(입력 {})",
                    record.performance_id, stored.sector_id, record.sector_id
                ),
                line,
            ));
        }
        let locked = stored.origin == "manual" || stored.editor_locked;
        if locked && !(record.override_editor_lock && allow_override) {
            return Err(RetirementError::input(
                "EDITOR_LOCKED",
                format!(
                    "연주 {} 은 수동 데이터(origin={}, editor_locked={})라 줄의 overrideEditorLock 과 --allow-editor-lock-override 가 둘 다 있어야 내림",
                    record.performance_id, stored.origin, stored.editor_locked
                ),
                line,
            ));
        }

        let already_retired = stored.publish_status == "RETIRED"
            && stored.retire_reason.as_deref() == Some(record.reason.as_str())
            && stored.superseded_by_performance_id == record.superseded_by_performance_id;
        // 이미 같은 값으로 퇴역한 줄은 후임이 그 뒤에 바뀌었어도 다시 보지 않는다(두 번째 계획 0)
        let successor_to_check = record
            .superseded_by_performance_id
            .filter(|_| !already_retired);
        if let Some(successor) = successor_to_check {
            // 후임이 이 트랜잭션 동안 내려가지 않게 잠근다
            let successor_row = sqlx::query_as::<_, (i32, String)>(
                "SELECT sector_id, CAST(publish_status AS CHAR CHARACTER SET utf8mb4)
                 FROM performances WHERE id = ? FOR SHARE",
            )
            .bind(successor)
            .fetch_optional(&mut **transaction)
            .await?;
            match successor_row {
                Some((sector_id, status))
                    if sector_id == record.sector_id && status == "PUBLISHED" => {}
                _ => {
                    return Err(RetirementError::input(
                        "INVALID_SUCCESSOR",
                        format!("후임 연주 {successor} 은 같은 구간의 PUBLISHED 연주여야 함"),
                        line,
                    ));
                }
            }
        }

        match stored.publish_status.as_str() {
            "PUBLISHED" => {
                sqlx::query(
                    "UPDATE performances
                     SET publish_status = 'RETIRED',
                         retired_at = CURRENT_TIMESTAMP(6),
                         retire_reason = ?,
                         superseded_by_performance_id = ?
                     WHERE id = ?",
                )
                .bind(&record.reason)
                .bind(record.superseded_by_performance_id)
                .bind(record.performance_id)
                .execute(&mut **transaction)
                .await?;
                planned.performances_retired += 1;
            }
            "RETIRED" if already_retired => {}
            "RETIRED" => {
                return Err(RetirementError::input(
                    "RETIREMENT_CONFLICT",
                    format!(
                        "연주 {} 은 이미 다른 사유·후임으로 퇴역함",
                        record.performance_id
                    ),
                    line,
                ));
            }
            status => {
                return Err(RetirementError::input(
                    "NOT_PUBLISHED",
                    format!(
                        "연주 {} 은 {status} 라 퇴역 대상이 아님(PUBLISHED 만)",
                        record.performance_id
                    ),
                    line,
                ));
            }
        }

        let notes = sqlx::query(
            "UPDATE performance_listening_notes
             SET editorial_status = 'RETIRED'
             WHERE performance_id = ? AND editorial_status <> 'RETIRED'",
        )
        .bind(record.performance_id)
        .execute(&mut **transaction)
        .await?
        .rows_affected();
        planned.notes_retired += notes;
        Ok(locked)
    }

    /// 비교 API 와 같은 정의로 센 구간의 공개 주 연주자 수
    async fn public_primary_artists(
        transaction: &mut Transaction<'_, MySql>,
        sector_id: i32,
    ) -> Result<i64, sqlx::Error> {
        let sql = format!(
            "{PUBLIC_COMPARISON_CTE}
             SELECT COUNT(DISTINCT credit.artist_id)
             FROM ready_performance ready
             JOIN performance_credits credit
               ON credit.performance_source_id = ready.performance_source_id
              AND credit.is_primary = TRUE
             WHERE ready.sector_id = ?"
        );
        sqlx::query_scalar::<_, i64>(&sql)
            .bind(sector_id)
            .fetch_one(&mut **transaction)
            .await
    }
}

#[cfg(test)]
mod tests {
    use super::parse_records;

    fn line(performance_id: i32, successor: &str) -> String {
        format!(
            r#"{{"performanceId":{performance_id},"sectorId":40,"reason":"performer_swap","supersededByPerformanceId":{successor}}}"#
        )
    }

    #[test]
    fn valid_rows_are_parsed() {
        let text = format!("{}\n{}", line(96, "1200"), line(97, "null"));
        let records = parse_records(&text, None).expect("퇴역 입력");
        assert_eq!(records.len(), 2);
        assert!(!records[0].1.override_editor_lock);
    }

    #[test]
    fn invalid_rows_are_rejected() {
        assert!(parse_records(&line(96, "96"), None).is_err());
        assert!(parse_records(&line(96, "null").replace("performer_swap", "bored"), None).is_err());
        assert!(
            parse_records(&format!("{}\n{}", line(96, "null"), line(96, "null")), None).is_err()
        );
        assert!(parse_records(&format!("{}\n{}", line(96, "97"), line(97, "null")), None).is_err());
        assert!(parse_records(&line(96, "null").replace('}', r#","extra":1}"#), None).is_err());
        assert!(parse_records(&line(96, "null"), Some(0)).is_err());
    }
}
