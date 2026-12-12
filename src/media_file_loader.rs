//! 원본 파일 적재기.
//!
//! 미디어 빌드가 낸 JSONL(`media-files.jsonl`)을 `media_files` 에 넣는다. 첫 SQL 전에 모든 줄을
//! 검증하고, 한 트랜잭션에서 넣는다. 같은 입력을 다시 넣으면 바뀌는 것이 없다(두 번째 dry-run
//! 의 계획 변경 수는 0 이다).
//!
//! - 기본은 READY 로 넣는다. 지금 파일(`is_current`)로 올리지 않는다.
//! - `--publish` 면 PUBLISHED·지금 파일로 올리고, 같은 원본의 다른 지금 파일은 내린다(PUBLISHED
//!   였으면 RETIRED). 공개하려면 faststart 확인, 잰 시간축 어긋남이 허용 오차 안, 데우기 기록이
//!   있어야 한다.
//! - 지금은 「원본마다 지금 파일 하나, 원본 전체를 덮음」만 받는다(설계 1-2절 M1).
//! - 파일 크기 상한(기본 512MiB)과 시간축 허용 오차(기본 50ms)는 DB 가 아니라 이 적재기 설정값이다.

use chrono::{DateTime, NaiveDateTime, Timelike, Utc};
use serde::{Deserialize, Serialize};
use serde_json::Value;
use sqlx::{FromRow, MySql, Transaction};
use std::{collections::HashSet, fmt, fs, path::PathBuf};
use url::Url;

use crate::{assembled_source_loader::is_media_source, db::DbPool};

/// Cloudflare 캐시 한도(파일당 512MiB). 한도 원문과 운영 zone 설정을 확인하면 옵션으로 바꾼다
pub const DEFAULT_MAX_FILE_SIZE_BYTES: u64 = 512 * 1024 * 1024;
/// 옛 클립과 맞대 잰 시간축 어긋남을 이만큼까지는 같은 시간축으로 본다
pub const DEFAULT_MAX_TIMELINE_OFFSET_MS: u32 = 50;
/// 원본 길이(`source_duration_ms`)는 yt-dlp 의 초 단위 값 × 1000 이라 파일의 실제 길이와 ms 까지
/// 같지 않다. 원본 전체를 덮는지, 파일 길이가 덮는 구간과 맞는지는 이 오차 안에서 본다
pub const DURATION_TOLERANCE_MS: u32 = 2_000;

#[derive(Debug, Clone)]
pub struct MediaFileLoadOptions {
    pub input_path: PathBuf,
    pub dry_run: bool,
    /// 입력이 이 줄 수를 넘으면 적재하지 않는다
    pub limit: Option<usize>,
    pub run_id: Option<String>,
    pub publish: bool,
    /// 공개 주소의 기본 경로. `publicUrl` 은 `{base}/{storageKey}` 여야 한다
    pub public_base_url: String,
    pub max_file_size_bytes: u64,
    pub max_timeline_offset_ms: u32,
    /// 데우기 기록(`warmedAt`) 없이도 공개한다
    pub allow_unwarmed: bool,
}

#[derive(Debug, Clone, PartialEq, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct MediaFileRecord {
    pub performance_source_id: u64,
    pub video_id: String,
    pub storage_key: String,
    pub public_url: String,
    pub encoding_profile_version: String,
    pub file_size: u64,
    pub duration_ms: u32,
    pub sha256: String,
    pub ffprobe_result: Value,
    pub faststart_verified: bool,
    pub source_start_ms: u32,
    pub source_end_ms: u32,
    #[serde(default)]
    pub timeline_offset_ms: Option<i32>,
    #[serde(default)]
    pub timeline_check: Option<Value>,
    #[serde(default)]
    pub warmed_at: Option<String>,
}

#[derive(Debug, Clone)]
struct ValidatedMediaFile {
    line: usize,
    record: MediaFileRecord,
    warmed_at: Option<NaiveDateTime>,
}

fn is_sha256(value: &str) -> bool {
    value.len() == 64
        && value
            .bytes()
            .all(|byte| byte.is_ascii_digit() || (b'a'..=b'f').contains(&byte))
}

fn is_youtube_video_id(value: &str) -> bool {
    value.len() == 11
        && value
            .bytes()
            .all(|byte| byte.is_ascii_alphanumeric() || byte == b'_' || byte == b'-')
}

/// `v2-fs720` 꼴. 키에 들어가므로 소문자·숫자·하이픈만 받는다
fn is_profile(value: &str) -> bool {
    value.len() >= 2
        && value.len() <= 32
        && value.starts_with('v')
        && value[1..]
            .bytes()
            .all(|byte| byte.is_ascii_digit() || byte.is_ascii_lowercase() || byte == b'-')
}

/// MySQL TIMESTAMP(6) 에 맞춰 마이크로초까지만 남긴다
fn to_micros(value: NaiveDateTime) -> NaiveDateTime {
    let micros = value.nanosecond() / 1_000 * 1_000;
    value.with_nanosecond(micros).unwrap_or(value)
}

fn parse_timestamp(raw: &str) -> Result<NaiveDateTime, String> {
    DateTime::parse_from_rfc3339(raw)
        .map(|value| to_micros(value.with_timezone(&Utc).naive_utc()))
        .map_err(|error| format!("warmedAt 이 RFC3339 형식이 아님: {error}"))
}

/// 공개 주소의 기본 경로를 검사하고 끝 `/` 를 뗀다
pub fn normalize_public_base(raw: &str) -> Result<String, String> {
    let url =
        Url::parse(raw).map_err(|error| format!("공개 기본 URL 을 해석할 수 없음: {error}"))?;
    if url.scheme() != "https"
        || url.host_str().is_none()
        || !url.username().is_empty()
        || url.password().is_some()
        || url.query().is_some()
        || url.fragment().is_some()
    {
        return Err(
            "공개 기본 URL 은 사용자 정보·쿼리·fragment 가 없는 HTTPS URL 이어야 함".to_string(),
        );
    }
    Ok(raw.trim_end_matches('/').to_string())
}

impl MediaFileRecord {
    fn validate(&self, options: &MediaFileLoadOptions, base: &str) -> Result<(), String> {
        if !is_youtube_video_id(&self.video_id) {
            return Err("videoId 는 YouTube 영상 id 11자여야 함".to_string());
        }
        if !is_sha256(&self.sha256) {
            return Err("sha256 은 소문자 16진수 64자여야 함".to_string());
        }
        if !is_profile(&self.encoding_profile_version) {
            return Err(
                "encodingProfileVersion 은 v 로 시작하는 소문자·숫자·하이픈 32자 이하여야 함"
                    .to_string(),
            );
        }
        let expected_key = format!(
            "{}.{}.{}.mp4",
            self.video_id,
            &self.sha256[..12],
            self.encoding_profile_version
        );
        if self.storage_key != expected_key {
            return Err(format!(
                "storageKey 는 {{videoId}}.{{sha256 앞 12자}}.{{profile}}.mp4 여야 함: {expected_key}"
            ));
        }
        if self.public_url != format!("{base}/{}", self.storage_key) {
            return Err(format!("publicUrl 은 {base}/{{storageKey}} 여야 함"));
        }
        if self.public_url.len() > 1000 {
            return Err("publicUrl 이 1000자를 넘음".to_string());
        }
        if self.file_size == 0 || self.file_size > options.max_file_size_bytes {
            return Err(format!(
                "fileSize 는 1~{} 바이트여야 함(--max-file-size-bytes): {}",
                options.max_file_size_bytes, self.file_size
            ));
        }
        if self.duration_ms == 0 {
            return Err("durationMs 는 0보다 커야 함".to_string());
        }
        if !self.ffprobe_result.is_object() {
            return Err("ffprobeResult 는 JSON 객체여야 함".to_string());
        }
        if !self.faststart_verified {
            return Err(
                "faststartVerified 가 true 가 아님. moov 가 mdat 앞에 있는 파일만 받음".to_string(),
            );
        }
        if self.source_start_ms != 0 {
            return Err("지금은 원본 전체를 덮는 파일만 받음(sourceStartMs = 0)".to_string());
        }
        if self.source_end_ms <= self.source_start_ms {
            return Err("sourceEndMs 는 sourceStartMs 보다 커야 함".to_string());
        }
        let covered = self.source_end_ms - self.source_start_ms;
        if self.duration_ms.abs_diff(covered) > DURATION_TOLERANCE_MS {
            return Err(format!(
                "durationMs({})가 덮는 구간 길이({covered})와 {DURATION_TOLERANCE_MS}ms 넘게 다름",
                self.duration_ms
            ));
        }
        if let Some(check) = &self.timeline_check {
            if !check.is_object() {
                return Err("timelineCheck 는 JSON 객체여야 함".to_string());
            }
        }
        if self.timeline_check.is_some() && self.timeline_offset_ms.is_none() {
            return Err("timelineCheck 가 있으면 timelineOffsetMs 도 있어야 함".to_string());
        }
        Ok(())
    }
}

#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaFileMutationCounts {
    pub inserted: u64,
    pub updated: u64,
    pub published: u64,
    /// 같은 원본의 다른 지금 파일을 내린 수
    pub demoted: u64,
    pub total: u64,
}

impl MediaFileMutationCounts {
    fn finish(mut self) -> Self {
        self.total = self.inserted + self.updated + self.demoted;
        self
    }
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaFileLoadReport {
    pub status: &'static str,
    pub input_path: String,
    pub row_count: usize,
    pub dry_run: bool,
    pub publish: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub max_file_size_bytes: u64,
    pub max_timeline_offset_ms: u32,
    pub unchanged: usize,
    pub mutations: MediaFileMutationCounts,
    pub planned_mutations: MediaFileMutationCounts,
}

#[derive(Debug)]
pub enum MediaFileLoadError {
    Input {
        code: &'static str,
        message: String,
        line: Option<usize>,
    },
    Database(sqlx::Error),
}

impl MediaFileLoadError {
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

impl fmt::Display for MediaFileLoadError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Input { message, .. } => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl std::error::Error for MediaFileLoadError {}

impl From<sqlx::Error> for MediaFileLoadError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// 공개 파일의 잰 시간축 어긋남이 있고 허용 오차 안인지
fn check_timeline(offset: Option<i32>, max_ms: u32) -> Result<(), (&'static str, String)> {
    match offset {
        None => Err((
            "TIMELINE_NOT_CHECKED",
            "공개 파일은 timelineOffsetMs(잰 시간축 어긋남)가 있어야 함".to_string(),
        )),
        Some(offset) if offset.unsigned_abs() > max_ms => Err((
            "TIMELINE_OFFSET_EXCEEDED",
            format!("시간축 어긋남 {offset}ms 가 허용 오차 {max_ms}ms 를 넘음(--max-timeline-offset-ms)"),
        )),
        Some(_) => Ok(()),
    }
}

/// JSONL 을 읽어 검증한다. 빈 줄은 건너뛴다
fn parse_records(
    text: &str,
    options: &MediaFileLoadOptions,
) -> Result<Vec<ValidatedMediaFile>, MediaFileLoadError> {
    let base = normalize_public_base(&options.public_base_url)
        .map_err(|message| MediaFileLoadError::input("INVALID_PUBLIC_BASE_URL", message, None))?;
    let mut records = Vec::new();
    let mut keys = HashSet::new();
    let mut published_sources = HashSet::new();
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let record: MediaFileRecord = serde_json::from_str(line).map_err(|error| {
            MediaFileLoadError::input("INVALID_JSON", error.to_string(), Some(line_number))
        })?;
        record.validate(options, &base).map_err(|message| {
            MediaFileLoadError::input("INVALID_MEDIA_FILE", message, Some(line_number))
        })?;
        let warmed_at = record
            .warmed_at
            .as_deref()
            .map(parse_timestamp)
            .transpose()
            .map_err(|message| {
                MediaFileLoadError::input("INVALID_TIMESTAMP", message, Some(line_number))
            })?;
        if !keys.insert(record.storage_key.clone()) {
            return Err(MediaFileLoadError::input(
                "DUPLICATE_STORAGE_KEY",
                format!("storageKey {} 가 두 번 나옴", record.storage_key),
                Some(line_number),
            ));
        }
        if options.publish {
            if !published_sources.insert(record.performance_source_id) {
                return Err(MediaFileLoadError::input(
                    "DUPLICATE_SOURCE",
                    format!(
                        "원본 {} 의 파일이 두 번 나옴. 공개는 원본마다 파일 하나만 받음",
                        record.performance_source_id
                    ),
                    Some(line_number),
                ));
            }
            check_timeline(record.timeline_offset_ms, options.max_timeline_offset_ms).map_err(
                |(code, message)| MediaFileLoadError::input(code, message, Some(line_number)),
            )?;
        }
        records.push(ValidatedMediaFile {
            line: line_number,
            record,
            warmed_at,
        });
    }
    if let Some(limit) = options.limit {
        if records.len() > limit {
            return Err(MediaFileLoadError::input(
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
    provider: String,
    provider_video_id: String,
    source_duration_ms: Option<u32>,
}

#[derive(Debug, FromRow)]
struct StoredMediaFile {
    id: u64,
    performance_source_id: u64,
    source_start_ms: u32,
    source_end_ms: u32,
    status: String,
    is_current: bool,
    public_url: String,
    encoding_profile_version: String,
    file_size: u64,
    duration_ms: u32,
    sha256: String,
    ffprobe_result: String,
    faststart_verified: bool,
    timeline_offset_ms: Option<i32>,
    timeline_check: Option<String>,
    warmed_at: Option<DateTime<Utc>>,
}

fn parse_json(raw: &str) -> Option<Value> {
    serde_json::from_str(raw).ok()
}

/// 키에 내용 해시가 들어가므로 같은 키의 파일 내용은 바뀔 수 없다. 바뀌면 거부한다
fn same_file(record: &MediaFileRecord, stored: &StoredMediaFile) -> bool {
    stored.performance_source_id == record.performance_source_id
        && stored.source_start_ms == record.source_start_ms
        && stored.source_end_ms == record.source_end_ms
        && stored.public_url == record.public_url
        && stored.encoding_profile_version == record.encoding_profile_version
        && stored.file_size == record.file_size
        && stored.duration_ms == record.duration_ms
        && stored.sha256 == record.sha256
        && stored.faststart_verified == record.faststart_verified
        && parse_json(&stored.ffprobe_result).as_ref() == Some(&record.ffprobe_result)
}

/// 잰 값과 데우기 기록. 입력에 데우기 기록이 없으면 저장된 값을 지우지 않는다
fn same_measurements(item: &ValidatedMediaFile, stored: &StoredMediaFile) -> bool {
    let stored_check = stored.timeline_check.as_deref().and_then(parse_json);
    stored.timeline_offset_ms == item.record.timeline_offset_ms
        && stored_check == item.record.timeline_check
        && (item.warmed_at.is_none()
            || stored.warmed_at.map(|value| value.naive_utc()) == item.warmed_at)
}

pub struct MediaFileLoader;

impl MediaFileLoader {
    pub async fn load(
        pool: &DbPool,
        options: &MediaFileLoadOptions,
    ) -> Result<MediaFileLoadReport, MediaFileLoadError> {
        let text = fs::read_to_string(&options.input_path).map_err(|error| {
            MediaFileLoadError::input(
                "INPUT_READ_ERROR",
                format!("입력을 읽을 수 없음: {error}"),
                None,
            )
        })?;
        let records = parse_records(&text, options)?;

        let mut transaction = pool.begin().await?;
        let mut planned = MediaFileMutationCounts::default();
        let mut unchanged = 0;

        for item in &records {
            let changed = Self::apply(&mut transaction, item, options, &mut planned).await;
            match changed {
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
            MediaFileMutationCounts::default()
        } else {
            transaction.commit().await?;
            planned.clone()
        };

        Ok(MediaFileLoadReport {
            status: "succeeded",
            input_path: options.input_path.to_string_lossy().into_owned(),
            row_count: records.len(),
            dry_run: options.dry_run,
            publish: options.publish,
            run_id: options.run_id.clone(),
            max_file_size_bytes: options.max_file_size_bytes,
            max_timeline_offset_ms: options.max_timeline_offset_ms,
            unchanged,
            mutations,
            planned_mutations: planned,
        })
    }

    /// 한 줄을 적용하고 바뀐 것이 있었는지 돌려준다
    async fn apply(
        transaction: &mut Transaction<'_, MySql>,
        item: &ValidatedMediaFile,
        options: &MediaFileLoadOptions,
        planned: &mut MediaFileMutationCounts,
    ) -> Result<bool, MediaFileLoadError> {
        let record = &item.record;
        let line = Some(item.line);
        // 「원본마다 지금 파일 하나」는 DB 제약이 없으므로 원본 행을 잡고 판정한다
        let source = sqlx::query_as::<_, StoredSource>(
            "SELECT CAST(provider AS CHAR CHARACTER SET utf8mb4) AS provider,
                    CAST(provider_video_id AS CHAR CHARACTER SET utf8mb4) AS provider_video_id,
                    source_duration_ms
             FROM performance_sources WHERE id = ? FOR UPDATE",
        )
        .bind(record.performance_source_id)
        .fetch_optional(&mut **transaction)
        .await?
        .ok_or_else(|| {
            MediaFileLoadError::input(
                "SOURCE_NOT_FOUND",
                format!("원본 {} 이 없음", record.performance_source_id),
                line,
            )
        })?;
        if !is_media_source(&source.provider, &source.provider_video_id)
            || source.provider_video_id != record.video_id
        {
            return Err(MediaFileLoadError::input(
                "SOURCE_MISMATCH",
                format!(
                    "원본 {} 의 영상 id 가 {} 가 아님",
                    record.performance_source_id, record.video_id
                ),
                line,
            ));
        }
        let source_duration_ms = source.source_duration_ms.ok_or_else(|| {
            MediaFileLoadError::input(
                "SOURCE_DURATION_MISSING",
                format!("원본 {} 의 길이가 없음", record.performance_source_id),
                line,
            )
        })?;
        if record.source_end_ms.abs_diff(source_duration_ms) > DURATION_TOLERANCE_MS {
            return Err(MediaFileLoadError::input(
                "SOURCE_NOT_COVERED",
                format!(
                    "sourceEndMs({})가 원본 길이({source_duration_ms})와 {DURATION_TOLERANCE_MS}ms 넘게 다름. 지금은 원본 전체를 덮는 파일만 받음",
                    record.source_end_ms
                ),
                line,
            ));
        }

        let stored = sqlx::query_as::<_, StoredMediaFile>(
            "SELECT id, performance_source_id, source_start_ms, source_end_ms,
                    CAST(status AS CHAR CHARACTER SET utf8mb4) AS status,
                    is_current,
                    public_url,
                    CAST(encoding_profile_version AS CHAR CHARACTER SET utf8mb4)
                        AS encoding_profile_version,
                    file_size, duration_ms,
                    CAST(sha256 AS CHAR CHARACTER SET utf8mb4) AS sha256,
                    CAST(ffprobe_result AS CHAR CHARACTER SET utf8mb4) AS ffprobe_result,
                    faststart_verified,
                    timeline_offset_ms,
                    CAST(timeline_check AS CHAR CHARACTER SET utf8mb4) AS timeline_check,
                    warmed_at
             FROM media_files WHERE storage_key = ? FOR UPDATE",
        )
        .bind(&record.storage_key)
        .fetch_optional(&mut **transaction)
        .await?;

        if options.publish && !options.allow_unwarmed {
            let warmed = item.warmed_at.is_some()
                || stored.as_ref().is_some_and(|file| file.warmed_at.is_some());
            if !warmed {
                return Err(MediaFileLoadError::input(
                    "NOT_WARMED",
                    "공개하려면 warmedAt(데우기 기록)이 있어야 함. 일부러 건너뛰면 --allow-unwarmed",
                    line,
                ));
            }
        }

        let timeline_check = record.timeline_check.as_ref().map(Value::to_string);
        let ffprobe = record.ffprobe_result.to_string();

        let mut changed = false;
        let file_id = match &stored {
            None => {
                let inserted = sqlx::query(
                    "INSERT INTO media_files (
                        performance_source_id, source_start_ms, source_end_ms, status, is_current,
                        storage_key, public_url, encoding_profile_version, file_size, duration_ms,
                        sha256, ffprobe_result, faststart_verified, timeline_offset_ms,
                        timeline_check, warmed_at, published_at
                     ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, CAST(? AS JSON), ?, ?,
                               CAST(? AS JSON), ?, IF(?, CURRENT_TIMESTAMP(6), NULL))",
                )
                .bind(record.performance_source_id)
                .bind(record.source_start_ms)
                .bind(record.source_end_ms)
                .bind(if options.publish {
                    "PUBLISHED"
                } else {
                    "READY"
                })
                .bind(options.publish)
                .bind(&record.storage_key)
                .bind(&record.public_url)
                .bind(&record.encoding_profile_version)
                .bind(record.file_size)
                .bind(record.duration_ms)
                .bind(&record.sha256)
                .bind(&ffprobe)
                .bind(record.faststart_verified)
                .bind(record.timeline_offset_ms)
                .bind(&timeline_check)
                .bind(item.warmed_at)
                .bind(options.publish)
                .execute(&mut **transaction)
                .await?;
                planned.inserted += 1;
                if options.publish {
                    planned.published += 1;
                }
                changed = true;
                inserted.last_insert_id()
            }
            Some(file) => {
                if !same_file(record, file) {
                    return Err(MediaFileLoadError::input(
                        "MEDIA_FILE_CONFLICT",
                        format!(
                            "storageKey {} 의 기존 파일 정보가 입력과 다름. 다시 만든 파일은 새 키여야 함",
                            record.storage_key
                        ),
                        line,
                    ));
                }
                if file.status == "RETIRED" {
                    if options.publish {
                        return Err(MediaFileLoadError::input(
                            "MEDIA_FILE_RETIRED",
                            format!(
                                "storageKey {} 는 내린 파일이라 다시 공개하지 않음",
                                record.storage_key
                            ),
                            line,
                        ));
                    }
                    return Ok(false);
                }
                // 이미 공개된 파일은 --publish 없이 다시 넣어도 잰 값이 허용 오차 안이어야 한다
                if file.status == "PUBLISHED" {
                    check_timeline(record.timeline_offset_ms, options.max_timeline_offset_ms)
                        .map_err(|(code, message)| {
                            MediaFileLoadError::input(code, message, line)
                        })?;
                }
                let publish_now =
                    options.publish && (file.status != "PUBLISHED" || !file.is_current);
                if publish_now || !same_measurements(item, file) {
                    sqlx::query(
                        "UPDATE media_files
                         SET timeline_offset_ms = ?,
                             timeline_check = CAST(? AS JSON),
                             warmed_at = COALESCE(?, warmed_at),
                             published_at = IF(?, COALESCE(published_at, CURRENT_TIMESTAMP(6)), published_at),
                             status = IF(?, 'PUBLISHED', status),
                             is_current = IF(?, TRUE, is_current)
                         WHERE id = ?",
                    )
                    .bind(record.timeline_offset_ms)
                    .bind(&timeline_check)
                    .bind(item.warmed_at)
                    .bind(publish_now)
                    .bind(publish_now)
                    .bind(publish_now)
                    .bind(file.id)
                    .execute(&mut **transaction)
                    .await?;
                    planned.updated += 1;
                    if publish_now {
                        planned.published += 1;
                    }
                    changed = true;
                }
                file.id
            }
        };

        if options.publish {
            // 공개한 파일 말고 같은 원본의 지금 파일은 내린다. retired_at 을 먼저 셈하고 status 를 바꾼다
            let demoted = sqlx::query(
                "UPDATE media_files
                 SET retired_at = IF(status = 'PUBLISHED', CURRENT_TIMESTAMP(6), retired_at),
                     status = IF(status = 'PUBLISHED', 'RETIRED', status),
                     is_current = FALSE
                 WHERE performance_source_id = ? AND id <> ? AND is_current = TRUE",
            )
            .bind(record.performance_source_id)
            .bind(file_id)
            .execute(&mut **transaction)
            .await?
            .rows_affected();
            planned.demoted += demoted;
            changed |= demoted > 0;

            // 이미 적재된 원본 구간은 공개할 파일 안에 들어야 한다(구간 적재기와 같은 규칙)
            let file_end = record.source_start_ms.saturating_add(record.duration_ms);
            let outside = sqlx::query_as::<_, (u32, u32)>(
                "SELECT start_ms, end_ms FROM source_segments
                 WHERE performance_source_id = ? AND editorial_status <> 'RETIRED'
                   AND (start_ms < ? OR end_ms > ?)
                 ORDER BY start_ms
                 LIMIT 1",
            )
            .bind(record.performance_source_id)
            .bind(record.source_start_ms)
            .bind(file_end)
            .fetch_optional(&mut **transaction)
            .await?;
            if let Some((start_ms, end_ms)) = outside {
                return Err(MediaFileLoadError::input(
                    "SEGMENT_OUTSIDE_FILE",
                    format!(
                        "원본 {} 의 구간({start_ms}~{end_ms})이 파일 범위({}~{file_end}) 밖임",
                        record.performance_source_id, record.source_start_ms
                    ),
                    line,
                ));
            }
        }
        Ok(changed)
    }
}

#[cfg(test)]
mod tests {
    use super::{parse_records, MediaFileLoadOptions, DEFAULT_MAX_FILE_SIZE_BYTES};
    use std::path::PathBuf;

    const SHA: &str = "3fa9c1d2e4b5aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";

    fn options(publish: bool) -> MediaFileLoadOptions {
        MediaFileLoadOptions {
            input_path: PathBuf::from("media-files.jsonl"),
            dry_run: false,
            limit: None,
            run_id: None,
            publish,
            public_base_url: "https://media.example.test/classicmap/clips/media/".to_string(),
            max_file_size_bytes: DEFAULT_MAX_FILE_SIZE_BYTES,
            max_timeline_offset_ms: 50,
            allow_unwarmed: false,
        }
    }

    fn line(overrides: &str) -> String {
        let key = format!("NWWbA5H5pEs.{}.v2-fs720.mp4", &SHA[..12]);
        let base = format!(
            r#"{{"performanceSourceId":31,"videoId":"NWWbA5H5pEs","storageKey":"{key}","publicUrl":"https://media.example.test/classicmap/clips/media/{key}","encodingProfileVersion":"v2-fs720","fileSize":276824064,"durationMs":1899430,"sha256":"{SHA}","ffprobeResult":{{"format":{{"duration":"1899.43"}}}},"faststartVerified":true,"sourceStartMs":0,"sourceEndMs":1899000,"timelineOffsetMs":0,"timelineCheck":{{"method":"xcorr","clipAssetIds":[1],"scores":[0.9]}},"warmedAt":"2026-12-04T03:00:00.123456789Z"}}"#
        );
        if overrides.is_empty() {
            return base;
        }
        let mut value: serde_json::Value = serde_json::from_str(&base).expect("기본 줄");
        let patch: serde_json::Value = serde_json::from_str(overrides).expect("덮을 값");
        for (key, field) in patch.as_object().expect("객체") {
            value[key] = field.clone();
        }
        value.to_string()
    }

    #[test]
    fn valid_file_is_parsed_and_timestamp_truncated_to_micros() {
        let records = parse_records(&line(""), &options(true)).expect("적재 입력");
        assert_eq!(records.len(), 1);
        let warmed = records[0].warmed_at.expect("데우기 시각");
        assert_eq!(warmed.and_utc().timestamp_subsec_nanos(), 123_456_000);
    }

    #[test]
    fn key_url_and_hash_must_agree() {
        assert!(parse_records(&line(r#"{"storageKey":"x.mp4"}"#), &options(false)).is_err());
        assert!(parse_records(
            &line(r#"{"publicUrl":"https://other.example.test/x.mp4"}"#),
            &options(false)
        )
        .is_err());
        assert!(parse_records(
            &line(r#"{"encodingProfileVersion":"v1-copy"}"#),
            &options(false)
        )
        .is_err());
    }

    #[test]
    fn size_limit_is_an_option() {
        let big = line(r#"{"fileSize":600000000}"#);
        assert!(parse_records(&big, &options(false)).is_err());
        let mut relaxed = options(false);
        relaxed.max_file_size_bytes = 700_000_000;
        assert!(parse_records(&big, &relaxed).is_ok());
    }

    #[test]
    fn publish_requires_timeline_within_tolerance_but_ready_keeps_measurement() {
        let off = line(r#"{"timelineOffsetMs":-80}"#);
        assert!(parse_records(&off, &options(false)).is_ok());
        assert!(parse_records(&off, &options(true)).is_err());
        let mut relaxed = options(true);
        relaxed.max_timeline_offset_ms = 100;
        assert!(parse_records(&off, &relaxed).is_ok());
        let unchecked = line(r#"{"timelineOffsetMs":null,"timelineCheck":null}"#);
        assert!(parse_records(&unchecked, &options(false)).is_ok());
        assert!(parse_records(&unchecked, &options(true)).is_err());
    }

    #[test]
    fn faststart_partial_range_and_duration_are_checked() {
        assert!(parse_records(&line(r#"{"faststartVerified":false}"#), &options(false)).is_err());
        assert!(parse_records(&line(r#"{"sourceStartMs":1000}"#), &options(false)).is_err());
        assert!(parse_records(&line(r#"{"durationMs":1800000}"#), &options(false)).is_err());
    }

    #[test]
    fn duplicates_unknown_fields_and_limit_are_rejected() {
        let row = line("");
        assert!(parse_records(&format!("{row}\n{row}"), &options(false)).is_err());
        assert!(parse_records(&line(r#"{"extra":1}"#), &options(false)).is_err());
        let mut limited = options(false);
        limited.limit = Some(0);
        assert!(parse_records(&row, &limited).is_err());
    }
}
