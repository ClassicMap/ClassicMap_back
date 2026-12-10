//! 클립·원본 파일 음량 곡선 적재기.
//!
//! `scripts/measure_loudness.py` 가 낸 JSONL 을 넣는다. `clipAssetId` 줄은
//! `clip_loudness_profiles` 에, `mediaFileId` 줄(`--kind media`)은 `media_loudness_profiles` 에 간다.
//! 첫 SQL 전에 모든 줄을 검증하고, 한 트랜잭션에서 넣는다. 같은 입력을 다시 넣으면
//! 바뀌는 것이 없다(두 번째 dry-run 의 계획 변경 수는 0 이다).
//! 잰 파일의 해시가 지금 클립·파일과 다르거나 그 행이 없으면 그 줄은 건너뛰고 보고서에 남긴다.

use serde::{Deserialize, Serialize};
use sqlx::{FromRow, MySql, Transaction};
use std::{collections::HashSet, fmt, fs, path::PathBuf};

use crate::db::DbPool;

/// 기술적 최대 구간 600초를 0.5초 간격으로 잰 점 수
pub const MAX_CURVE_POINTS: usize = 1_201;
/// 상대 곡선의 바닥. 측정 스크립트와 같다
pub const FLOOR_REL_DB: f64 = -60.0;
/// 원본 파일 길이 상한(4시간). 작품 전체를 담은 파일이라 클립 상한(600초)을 쓰지 않는다
pub const MAX_MEDIA_DURATION_MS: u32 = 4 * 60 * 60 * 1000;
/// 원본 파일 곡선 점 수 상한. 4시간을 1초 간격으로 잰 점 수
pub const MAX_MEDIA_CURVE_POINTS: usize = 14_401;

#[derive(Debug, Clone)]
pub struct LoudnessLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    /// 입력이 이 줄 수를 넘으면 적재하지 않는다
    pub limit: Option<usize>,
    pub run_id: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct LoudnessProfileRecord {
    pub clip_asset_id: u64,
    pub analyzer_version: String,
    pub clip_sha256: String,
    pub step_ms: u16,
    pub duration_ms: u32,
    pub curve_rel_db: Vec<f64>,
    pub start_rel_db: f64,
    pub peak_ms: u32,
    pub peak_ratio: f64,
    pub range_db: f64,
}

impl LoudnessProfileRecord {
    pub fn validate(&self) -> Result<(), String> {
        validate_analyzer_version(&self.analyzer_version)?;
        if !is_sha256(&self.clip_sha256) {
            return Err("clipSha256 은 소문자 16진수 64자여야 함".to_string());
        }
        if self.step_ms == 0 {
            return Err("stepMs 는 0보다 커야 함".to_string());
        }
        if self.duration_ms == 0 || self.duration_ms > 600_000 {
            return Err("durationMs 는 1~600000 이어야 함".to_string());
        }
        validate_curve(
            &self.curve_rel_db,
            self.step_ms,
            self.duration_ms,
            MAX_CURVE_POINTS,
        )?;
        if !(FLOOR_REL_DB..=0.0).contains(&self.start_rel_db) {
            return Err("startRelDb 는 -60~0 사이여야 함".to_string());
        }
        if self.peak_ms > self.duration_ms {
            return Err("peakMs 가 클립 길이를 넘음".to_string());
        }
        if !(0.0..=1.0).contains(&self.peak_ratio) {
            return Err("peakRatio 는 0~1 이어야 함".to_string());
        }
        if !(0.0..=-FLOOR_REL_DB).contains(&self.range_db) {
            return Err("rangeDb 는 0~60 이어야 함".to_string());
        }
        Ok(())
    }
}

/// 원본 파일 하나의 곡선. 곡선의 i 번째 값은 파일 안 `i * step_ms` 가 가운데인 창의 세기다
#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct MediaLoudnessRecord {
    pub media_file_id: u64,
    pub analyzer_version: String,
    pub media_sha256: String,
    pub step_ms: u16,
    pub duration_ms: u32,
    pub curve_rel_db: Vec<f64>,
}

impl MediaLoudnessRecord {
    pub fn validate(&self) -> Result<(), String> {
        validate_analyzer_version(&self.analyzer_version)?;
        if !is_sha256(&self.media_sha256) {
            return Err("mediaSha256 은 소문자 16진수 64자여야 함".to_string());
        }
        if self.step_ms == 0 {
            return Err("stepMs 는 0보다 커야 함".to_string());
        }
        if self.duration_ms == 0 || self.duration_ms > MAX_MEDIA_DURATION_MS {
            return Err(format!("durationMs 는 1~{MAX_MEDIA_DURATION_MS} 이어야 함"));
        }
        validate_curve(
            &self.curve_rel_db,
            self.step_ms,
            self.duration_ms,
            MAX_MEDIA_CURVE_POINTS,
        )
    }
}

/// 한 줄. `mediaFileId` 가 있으면 원본 파일, 없으면 클립이다
#[derive(Debug, Clone, PartialEq)]
pub enum LoudnessRecord {
    Clip(LoudnessProfileRecord),
    Media(MediaLoudnessRecord),
}

fn validate_analyzer_version(version: &str) -> Result<(), String> {
    let version = version.trim();
    if version.is_empty() || version.len() > 32 {
        return Err("analyzerVersion 은 1~32자여야 함".to_string());
    }
    Ok(())
}

fn is_sha256(value: &str) -> bool {
    value.len() == 64
        && value
            .bytes()
            .all(|byte| byte.is_ascii_digit() || (b'a'..=b'f').contains(&byte))
}

/// 곡선 점 수가 길이와 맞고, 값이 -60~0 이며 가장 센 곳(0)이 있는가. `step_ms` 는 0 이 아니어야 한다
fn validate_curve(
    curve: &[f64],
    step_ms: u16,
    duration_ms: u32,
    max_points: usize,
) -> Result<(), String> {
    let points = curve.len();
    if points == 0 || points > max_points {
        return Err(format!("curveRelDb 점 수가 범위 밖임: {points}"));
    }
    let expected = (duration_ms / u32::from(step_ms)) as usize + 1;
    if points.abs_diff(expected) > 2 {
        return Err(format!(
            "curveRelDb 점 수({points})가 길이로 셈한 값({expected})과 맞지 않음"
        ));
    }
    if curve
        .iter()
        .any(|value| !value.is_finite() || *value > 0.0 || *value < FLOOR_REL_DB)
    {
        return Err("curveRelDb 는 -60~0 사이 값이어야 함".to_string());
    }
    if !curve.contains(&0.0) {
        return Err("curveRelDb 에 가장 센 곳(0)이 없음".to_string());
    }
    Ok(())
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct LoudnessMutationCounts {
    pub inserted: u64,
    pub updated: u64,
    pub total: u64,
}

impl LoudnessMutationCounts {
    fn finish(mut self) -> Self {
        self.total = self.inserted + self.updated;
        self
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SkippedProfile {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub clip_asset_id: Option<u64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub media_file_id: Option<u64>,
    pub reason: &'static str,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct LoudnessLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub unchanged: usize,
    pub mutations: LoudnessMutationCounts,
    pub planned_mutations: LoudnessMutationCounts,
    pub skipped: Vec<SkippedProfile>,
}

#[derive(Debug)]
pub enum LoudnessLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl LoudnessLoadError {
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

impl fmt::Display for LoudnessLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for LoudnessLoadError {}

impl From<sqlx::Error> for LoudnessLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// JSONL 을 읽어 검증한다. 빈 줄은 건너뛴다. 같은 클립·파일이 두 번 나오면 거부한다
pub fn parse_records(
    text: &str,
    limit: Option<usize>,
) -> Result<Vec<LoudnessRecord>, LoudnessLoadError> {
    let mut records = Vec::new();
    let mut seen_clips = HashSet::new();
    let mut seen_media = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let invalid_json = |error: serde_json::Error| {
            LoudnessLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        };
        let invalid_profile = |message: String| {
            LoudnessLoadError::input("INVALID_PROFILE", message, Some(line_number))
        };
        let value: serde_json::Value = serde_json::from_str(line).map_err(invalid_json)?;
        let is_media = value
            .as_object()
            .is_some_and(|object| object.contains_key("mediaFileId"));
        let record = if is_media {
            let record: MediaLoudnessRecord =
                serde_json::from_value(value).map_err(invalid_json)?;
            record.validate().map_err(invalid_profile)?;
            if !seen_media.insert(record.media_file_id) {
                return Err(LoudnessLoadError::input(
                    "DUPLICATE_MEDIA",
                    format!("mediaFileId {} 가 두 번 나옴", record.media_file_id),
                    Some(line_number),
                ));
            }
            LoudnessRecord::Media(record)
        } else {
            let record: LoudnessProfileRecord =
                serde_json::from_value(value).map_err(invalid_json)?;
            record.validate().map_err(invalid_profile)?;
            if !seen_clips.insert(record.clip_asset_id) {
                return Err(LoudnessLoadError::input(
                    "DUPLICATE_CLIP",
                    format!("clipAssetId {} 가 두 번 나옴", record.clip_asset_id),
                    Some(line_number),
                ));
            }
            LoudnessRecord::Clip(record)
        };
        records.push(record);
    }
    if let Some(limit) = limit {
        if records.len() > limit {
            return Err(LoudnessLoadError::input(
                "LIMIT_EXCEEDED",
                format!("입력 {}줄이 --limit {limit} 을 넘음", records.len()),
                None,
            ));
        }
    }
    Ok(records)
}

#[derive(Debug, FromRow)]
struct StoredProfile {
    analyzer_version: String,
    clip_sha256: String,
    step_ms: u16,
    duration_ms: u32,
    curve_rel_db: String,
    start_rel_db: f64,
    peak_ms: u32,
    peak_ratio: f64,
    range_db: f64,
}

/// DB 에 든 값이 이 기록과 같은지. 소수 자리는 열의 정밀도까지만 견준다
fn same_as_stored(record: &LoudnessProfileRecord, stored: &StoredProfile) -> bool {
    let close = |left: f64, right: f64, tolerance: f64| (left - right).abs() <= tolerance;
    let curve: Vec<f64> = match serde_json::from_str(&stored.curve_rel_db) {
        Ok(curve) => curve,
        Err(_) => return false,
    };
    stored.analyzer_version == record.analyzer_version
        && stored.clip_sha256 == record.clip_sha256
        && stored.step_ms == record.step_ms
        && stored.duration_ms == record.duration_ms
        && stored.peak_ms == record.peak_ms
        && close(stored.start_rel_db, record.start_rel_db, 0.05)
        && close(stored.peak_ratio, record.peak_ratio, 0.0005)
        && close(stored.range_db, record.range_db, 0.05)
        && curve.len() == record.curve_rel_db.len()
        && curve
            .iter()
            .zip(&record.curve_rel_db)
            .all(|(left, right)| close(*left, *right, 1e-6))
}

#[derive(Debug, FromRow)]
struct StoredMediaProfile {
    analyzer_version: String,
    media_sha256: String,
    step_ms: u16,
    duration_ms: u32,
    curve_rel_db: String,
}

fn same_media_as_stored(record: &MediaLoudnessRecord, stored: &StoredMediaProfile) -> bool {
    let curve: Vec<f64> = match serde_json::from_str(&stored.curve_rel_db) {
        Ok(curve) => curve,
        Err(_) => return false,
    };
    stored.analyzer_version == record.analyzer_version
        && stored.media_sha256 == record.media_sha256
        && stored.step_ms == record.step_ms
        && stored.duration_ms == record.duration_ms
        && curve.len() == record.curve_rel_db.len()
        && curve
            .iter()
            .zip(&record.curve_rel_db)
            .all(|(left, right)| (left - right).abs() <= 1e-6)
}

enum Plan {
    Insert,
    Update,
    Unchanged,
    Skip(&'static str),
}

pub struct LoudnessProfileLoader;

impl LoudnessProfileLoader {
    pub async fn load(
        pool: &DbPool,
        options: &LoudnessLoadOptions,
    ) -> Result<LoudnessLoadReport, LoudnessLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            LoudnessLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options.limit)?;

        let mut transaction = pool.begin().await?;
        let mut planned = LoudnessMutationCounts::default();
        let mut unchanged = 0;
        let mut skipped = Vec::new();

        for record in &records {
            let plan = match record {
                LoudnessRecord::Clip(record) => Self::plan(&mut transaction, record).await?,
                LoudnessRecord::Media(record) => Self::plan_media(&mut transaction, record).await?,
            };
            match plan {
                Plan::Skip(reason) => skipped.push(match record {
                    LoudnessRecord::Clip(record) => SkippedProfile {
                        clip_asset_id: Some(record.clip_asset_id),
                        media_file_id: None,
                        reason,
                    },
                    LoudnessRecord::Media(record) => SkippedProfile {
                        clip_asset_id: None,
                        media_file_id: Some(record.media_file_id),
                        reason,
                    },
                }),
                Plan::Unchanged => unchanged += 1,
                Plan::Insert | Plan::Update => {
                    match record {
                        LoudnessRecord::Clip(record) => {
                            Self::write(&mut transaction, record).await?
                        }
                        LoudnessRecord::Media(record) => {
                            Self::write_media(&mut transaction, record).await?
                        }
                    }
                    if matches!(plan, Plan::Insert) {
                        planned.inserted += 1;
                    } else {
                        planned.updated += 1;
                    }
                }
            }
        }

        let planned = planned.finish();
        let mutations = if options.dry_run {
            transaction.rollback().await?;
            LoudnessMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };

        Ok(LoudnessLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            unchanged,
            mutations,
            planned_mutations: planned,
            skipped,
        })
    }

    async fn plan(
        transaction: &mut Transaction<'_, MySql>,
        record: &LoudnessProfileRecord,
    ) -> Result<Plan, sqlx::Error> {
        let clip_sha = sqlx::query_scalar::<_, Option<String>>(
            "SELECT CAST(sha256 AS CHAR CHARACTER SET utf8mb4)
             FROM clip_assets WHERE id = ? FOR UPDATE",
        )
        .bind(record.clip_asset_id)
        .fetch_optional(&mut **transaction)
        .await?;
        match clip_sha {
            None => return Ok(Plan::Skip("CLIP_NOT_FOUND")),
            Some(sha) if sha.as_deref() != Some(record.clip_sha256.as_str()) => {
                return Ok(Plan::Skip("CLIP_CHANGED"));
            }
            Some(_) => {}
        }

        let stored = sqlx::query_as::<_, StoredProfile>(
            "SELECT analyzer_version,
                    CAST(clip_sha256 AS CHAR CHARACTER SET utf8mb4) AS clip_sha256,
                    step_ms,
                    duration_ms,
                    CAST(curve_rel_db AS CHAR CHARACTER SET utf8mb4) AS curve_rel_db,
                    CAST(start_rel_db AS DOUBLE) AS start_rel_db,
                    peak_ms,
                    CAST(peak_ratio AS DOUBLE) AS peak_ratio,
                    CAST(range_db AS DOUBLE) AS range_db
             FROM clip_loudness_profiles
             WHERE clip_asset_id = ?
             FOR UPDATE",
        )
        .bind(record.clip_asset_id)
        .fetch_optional(&mut **transaction)
        .await?;

        Ok(match stored {
            None => Plan::Insert,
            Some(stored) if same_as_stored(record, &stored) => Plan::Unchanged,
            Some(_) => Plan::Update,
        })
    }

    async fn plan_media(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaLoudnessRecord,
    ) -> Result<Plan, sqlx::Error> {
        let file_sha = sqlx::query_scalar::<_, String>(
            "SELECT CAST(sha256 AS CHAR CHARACTER SET utf8mb4)
             FROM media_files WHERE id = ? FOR UPDATE",
        )
        .bind(record.media_file_id)
        .fetch_optional(&mut **transaction)
        .await?;
        match file_sha {
            None => return Ok(Plan::Skip("MEDIA_NOT_FOUND")),
            Some(sha) if sha != record.media_sha256 => return Ok(Plan::Skip("MEDIA_CHANGED")),
            Some(_) => {}
        }

        let stored = sqlx::query_as::<_, StoredMediaProfile>(
            "SELECT analyzer_version,
                    CAST(media_sha256 AS CHAR CHARACTER SET utf8mb4) AS media_sha256,
                    step_ms,
                    duration_ms,
                    CAST(curve_rel_db AS CHAR CHARACTER SET utf8mb4) AS curve_rel_db
             FROM media_loudness_profiles
             WHERE media_file_id = ?
             FOR UPDATE",
        )
        .bind(record.media_file_id)
        .fetch_optional(&mut **transaction)
        .await?;

        Ok(match stored {
            None => Plan::Insert,
            Some(stored) if same_media_as_stored(record, &stored) => Plan::Unchanged,
            Some(_) => Plan::Update,
        })
    }

    async fn write_media(
        transaction: &mut Transaction<'_, MySql>,
        record: &MediaLoudnessRecord,
    ) -> Result<(), sqlx::Error> {
        let curve = serde_json::to_string(&record.curve_rel_db)
            .map_err(|error| sqlx::Error::Protocol(format!("곡선 직렬화 실패: {error}")))?;
        sqlx::query(
            "INSERT INTO media_loudness_profiles
                 (media_file_id, analyzer_version, media_sha256, step_ms, duration_ms, curve_rel_db)
             VALUES (?, ?, ?, ?, ?, CAST(? AS JSON))
             ON DUPLICATE KEY UPDATE
                 analyzer_version = VALUES(analyzer_version),
                 media_sha256 = VALUES(media_sha256),
                 step_ms = VALUES(step_ms),
                 duration_ms = VALUES(duration_ms),
                 curve_rel_db = VALUES(curve_rel_db)",
        )
        .bind(record.media_file_id)
        .bind(&record.analyzer_version)
        .bind(&record.media_sha256)
        .bind(record.step_ms)
        .bind(record.duration_ms)
        .bind(curve)
        .execute(&mut **transaction)
        .await?;
        Ok(())
    }

    async fn write(
        transaction: &mut Transaction<'_, MySql>,
        record: &LoudnessProfileRecord,
    ) -> Result<(), sqlx::Error> {
        let curve = serde_json::to_string(&record.curve_rel_db)
            .map_err(|error| sqlx::Error::Protocol(format!("곡선 직렬화 실패: {error}")))?;
        sqlx::query(
            "INSERT INTO clip_loudness_profiles
                 (clip_asset_id, analyzer_version, clip_sha256, step_ms, duration_ms,
                  curve_rel_db, start_rel_db, peak_ms, peak_ratio, range_db)
             VALUES (?, ?, ?, ?, ?, CAST(? AS JSON), ?, ?, ?, ?)
             ON DUPLICATE KEY UPDATE
                 analyzer_version = VALUES(analyzer_version),
                 clip_sha256 = VALUES(clip_sha256),
                 step_ms = VALUES(step_ms),
                 duration_ms = VALUES(duration_ms),
                 curve_rel_db = VALUES(curve_rel_db),
                 start_rel_db = VALUES(start_rel_db),
                 peak_ms = VALUES(peak_ms),
                 peak_ratio = VALUES(peak_ratio),
                 range_db = VALUES(range_db)",
        )
        .bind(record.clip_asset_id)
        .bind(&record.analyzer_version)
        .bind(&record.clip_sha256)
        .bind(record.step_ms)
        .bind(record.duration_ms)
        .bind(curve)
        .bind(record.start_rel_db)
        .bind(record.peak_ms)
        .bind(record.peak_ratio)
        .bind(record.range_db)
        .execute(&mut **transaction)
        .await?;
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::{parse_records, LoudnessProfileRecord, LoudnessRecord};

    fn record_json(curve: &str) -> String {
        format!(
            r#"{{"clipAssetId":32,"analyzerVersion":"ebur128-short-v1","clipSha256":"{}","stepMs":500,"durationMs":1000,"curveRelDb":{curve},"startRelDb":-0.5,"peakMs":500,"peakRatio":0.5,"rangeDb":1.0}}"#,
            "a".repeat(64)
        )
    }

    #[test]
    fn valid_profile_is_parsed() {
        let records = parse_records(&record_json("[-1.0,0.0,-0.5]"), None).expect("적재 입력");
        assert_eq!(records.len(), 1);
        assert!(matches!(&records[0], LoudnessRecord::Clip(record) if record.clip_asset_id == 32));
    }

    fn media_json(duration_ms: u32, curve: &str) -> String {
        format!(
            r#"{{"mediaFileId":5,"analyzerVersion":"ebur128-short-v1","mediaSha256":"{}","stepMs":1000,"durationMs":{duration_ms},"curveRelDb":{curve}}}"#,
            "b".repeat(64)
        )
    }

    fn flat_curve(points: usize) -> String {
        let mut values = vec!["-12.5"; points];
        values[points / 2] = "0.0";
        format!("[{}]", values.join(","))
    }

    #[test]
    fn media_profile_is_parsed_beyond_clip_limits() {
        // 31분 파일을 1초 간격으로 잰 곡선. 클립 상한(600초·1,201점)을 넘는다
        let line = media_json(1_899_430, &flat_curve(1_900));
        let clip = record_json("[-1.0,0.0,-0.5]");
        let records = parse_records(&format!("{clip}\n{line}"), None).expect("두 종류 섞인 입력");
        assert_eq!(records.len(), 2);
        let LoudnessRecord::Media(media) = &records[1] else {
            panic!("mediaFileId 줄은 원본 파일 곡선");
        };
        assert_eq!(media.media_file_id, 5);
        assert_eq!(media.curve_rel_db.len(), 1_900);
    }

    #[test]
    fn media_profile_is_validated() {
        // 점 수가 길이와 맞지 않음
        assert!(parse_records(&media_json(1_899_430, &flat_curve(950)), None).is_err());
        // 가장 센 곳(0)이 없음
        assert!(parse_records(&media_json(2_000, "[-1.0,-2.0,-3.0]"), None).is_err());
        // 4시간을 넘음
        assert!(parse_records(&media_json(14_400_001, "[0.0]"), None).is_err());
        // 클립 필드가 섞이면 거부
        let mixed = media_json(2_000, "[-1.0,0.0,-3.0]").replacen('{', r#"{"peakMs":1,"#, 1);
        assert!(parse_records(&mixed, None).is_err());
        let line = media_json(2_000, "[-1.0,0.0,-3.0]");
        assert!(parse_records(&line, None).is_ok());
        assert!(parse_records(&format!("{line}\n{line}"), None).is_err());
    }

    #[test]
    fn curve_without_peak_or_out_of_range_is_rejected() {
        assert!(parse_records(&record_json("[-1.0,-0.2,-0.5]"), None).is_err());
        assert!(parse_records(&record_json("[-1.0,0.0,0.4]"), None).is_err());
        assert!(parse_records(&record_json("[-61.0,0.0,-0.5]"), None).is_err());
    }

    #[test]
    fn curve_length_must_match_duration() {
        assert!(parse_records(&record_json("[0.0,-1,-1,-1,-1,-1,-1]"), None).is_err());
    }

    #[test]
    fn duplicates_unknown_fields_and_limit_are_rejected() {
        let line = record_json("[-1.0,0.0,-0.5]");
        assert!(parse_records(&format!("{line}\n{line}"), None).is_err());
        let extra = line.replacen('{', r#"{"extra":1,"#, 1);
        assert!(parse_records(&extra, None).is_err());
        assert!(parse_records(&line, Some(0)).is_err());
        assert!(parse_records(&line, Some(1)).is_ok());
    }

    #[test]
    fn bad_sha_is_rejected() {
        let record = LoudnessProfileRecord {
            clip_asset_id: 1,
            analyzer_version: "v".to_string(),
            clip_sha256: "XYZ".to_string(),
            step_ms: 500,
            duration_ms: 1000,
            curve_rel_db: vec![0.0, -1.0, -1.0],
            start_rel_db: -0.5,
            peak_ms: 0,
            peak_ratio: 0.0,
            range_db: 1.0,
        };
        assert!(record.validate().is_err());
    }
}
