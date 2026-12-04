//! 클립 저장소 파일과 `clip_assets` 행을 맞대 본다. 읽기만 한다.
//!
//! 클립 파일은 클리퍼 캐시 맨 위에 `{videoId}-{startMs}-{durationMs}-{profile}.mp4` 와 사이드카
//! `.metadata.json` 으로 있다. DB 의 `storage_path` 는 적재한 기계의 절대 경로라(옛 행은 맥 scratchpad
//! 경로다) 파일 이름만 비교한다. 하위 폴더(originals·sources·align 등)는 클립이 아니라 따로 센다.
//!
//! DB 를 먼저 읽고 파일을 나중에 훑는다. 그 사이에 클리퍼가 만들거나 적재 Job 이 바꾼 것은 최근 창
//! (기본 24시간) 안에 들어 어긋남에서 빠진다.

use serde::Serialize;
use sqlx::{MySql, Pool, Row};
use std::collections::{BTreeMap, BTreeSet};
use std::fs;
use std::io::ErrorKind;
use std::path::{Path, PathBuf};
use std::process::Command;
use std::time::{SystemTime, UNIX_EPOCH};

pub const DEFAULT_CACHE_DIR: &str = "/var/cache/classicmap-video-clips";
pub const ORIGINALS_DIR: &str = "originals";
const LIST_LIMIT: usize = 200;

/// 행이 없어도 어긋남으로 보지 않는 클립 키. 이유는 파일 안 주석에 있다.
pub const BUILTIN_ALLOWLIST: &str = include_str!("clip_storage_audit_allowlist.txt");

#[derive(Debug, Clone)]
pub struct DbClip {
    pub id: u64,
    pub performance_id: i32,
    pub status: String,
    pub is_current: bool,
    pub storage_key: String,
    pub file_size: Option<u64>,
    pub sha256: Option<String>,
    pub video_id: Option<String>,
    pub updated_at_epoch: i64,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ClipFile {
    pub size: u64,
    pub modified_epoch: i64,
}

#[derive(Debug, Clone, Default)]
pub struct CacheListing {
    /// 맨 위 클립 파일 이름 → 크기·수정 시각
    pub clips: BTreeMap<String, ClipFile>,
    /// 맨 위 사이드카 파일 이름 → (sha256, fileSize)
    pub sidecars: BTreeMap<String, Option<(String, u64)>>,
    /// 맨 위의 받다 만 임시 파일 수
    pub temp_files: usize,
    /// 하위 폴더 이름 → (파일 수, 바이트)
    pub directories: BTreeMap<String, (usize, u64)>,
    /// originals/ 의 원본 파일 이름
    pub originals: BTreeSet<String>,
    /// 훑는 동안 사라진 항목 수(클리퍼가 임시 파일을 옮기거나 지움)
    pub vanished: usize,
}

#[derive(Debug, Clone)]
pub struct AuditOptions {
    pub now_epoch: i64,
    /// 이 안에 바뀐 행·파일은 어긋남에서 뺀다
    pub recent_secs: i64,
    /// 행 없는 파일은 이보다 오래돼야 어긋남으로 본다. 시드 배치는 클립을 먼저 만들고 며칠 뒤 적재한다.
    pub orphan_grace_secs: i64,
    pub min_free_bytes: u64,
    pub allowlist: BTreeSet<String>,
}

#[derive(Debug, Serialize, PartialEq, Eq)]
#[serde(rename_all = "camelCase")]
pub struct Finding {
    pub kind: &'static str,
    pub storage_key: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub clip_id: Option<u64>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub detail: Option<String>,
}

#[derive(Debug, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct DirectorySummary {
    pub name: String,
    pub files: usize,
    pub bytes: u64,
}

#[derive(Debug, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct AuditReport {
    pub status: &'static str,
    pub cache_dir: String,
    pub db_rows: usize,
    pub db_live_rows: usize,
    pub db_retired_rows: usize,
    pub clip_files: usize,
    pub clip_bytes: u64,
    pub sidecar_files: usize,
    pub temp_files: usize,
    pub vanished_during_scan: usize,
    pub orphan_files: usize,
    pub orphan_bytes: u64,
    pub orphan_allowed: usize,
    pub orphan_in_grace: usize,
    pub missing_files: usize,
    pub size_mismatches: usize,
    pub sidecar_problems: usize,
    pub recent_skipped: usize,
    /// 공개 행이 가리키지 않고 은퇴 행만 가리키는 파일 수
    pub retired_files_present: usize,
    pub live_videos: usize,
    /// 정보용. 원본 다시 받기가 끝나기 전에는 실패 조건이 아니다.
    pub live_videos_without_original: usize,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub available_bytes: Option<u64>,
    pub min_free_bytes: u64,
    pub low_disk: bool,
    pub disk_unknown: bool,
    pub directories: Vec<DirectorySummary>,
    /// 문제 항목. 종류마다 앞 200개까지만 싣는다.
    pub findings: Vec<Finding>,
    /// 앞 200개까지만 싣는다. 전체 수는 live_videos_without_original.
    pub videos_without_original: Vec<String>,
}

pub fn storage_key_of(storage_path: &str) -> String {
    storage_path
        .rsplit(['/', '\\'])
        .next()
        .unwrap_or(storage_path)
        .to_string()
}

fn sidecar_key_of(storage_key: &str) -> Option<String> {
    storage_key
        .strip_suffix(".mp4")
        .map(|stem| format!("{stem}.metadata.json"))
}

fn is_live(clip: &DbClip) -> bool {
    clip.is_current && matches!(clip.status.as_str(), "PUBLISHED" | "READY")
}

pub fn has_original(originals: &BTreeSet<String>, video_id: &str) -> bool {
    let prefix = format!("{video_id}-");
    originals.iter().any(|name| {
        name.starts_with(&prefix)
            && name.ends_with(".mp4")
            && !name.contains(".tmp.")
            // 영상 id 가 다른 id 의 앞부분과 겹치지 않게 포맷 해시 자리(12자)까지 본다
            && name.len() == prefix.len() + 12 + ".mp4".len()
    })
}

/// 한 줄에 키 하나. `#` 뒤는 주석이다.
pub fn parse_allowlist(text: &str) -> BTreeSet<String> {
    text.lines()
        .map(|line| line.split('#').next().unwrap_or("").trim())
        .filter(|key| !key.is_empty())
        .map(str::to_string)
        .collect()
}

pub fn now_epoch() -> i64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map(|duration| duration.as_secs() as i64)
        .unwrap_or(0)
}

struct FindingSink {
    findings: Vec<Finding>,
    counts: BTreeMap<&'static str, usize>,
}

impl FindingSink {
    fn push(&mut self, finding: Finding) {
        let count = self.counts.entry(finding.kind).or_default();
        *count += 1;
        if *count <= LIST_LIMIT {
            self.findings.push(finding);
        }
    }

    fn count(&self, kind: &str) -> usize {
        self.counts.get(kind).copied().unwrap_or(0)
    }
}

pub fn audit(
    cache_dir: &Path,
    rows: &[DbClip],
    listing: &CacheListing,
    available_bytes: Option<u64>,
    options: &AuditOptions,
) -> AuditReport {
    let mut sink = FindingSink {
        findings: Vec::new(),
        counts: BTreeMap::new(),
    };
    let is_recent = |epoch: i64| options.now_epoch - epoch < options.recent_secs;

    let referenced: BTreeSet<&str> = rows.iter().map(|row| row.storage_key.as_str()).collect();
    let live_keys: BTreeSet<&str> = rows
        .iter()
        .filter(|row| is_live(row))
        .map(|row| row.storage_key.as_str())
        .collect();
    let mut recent_skipped = 0;
    let mut live_videos = BTreeSet::new();

    for row in rows.iter().filter(|row| is_live(row)) {
        if let Some(video_id) = &row.video_id {
            live_videos.insert(video_id.clone());
        }
        let file = listing.clips.get(&row.storage_key);
        if is_recent(row.updated_at_epoch)
            || file.is_some_and(|file| is_recent(file.modified_epoch))
        {
            recent_skipped += 1;
            continue;
        }
        let Some(file) = file else {
            sink.push(Finding {
                kind: "missingFile",
                storage_key: row.storage_key.clone(),
                clip_id: Some(row.id),
                detail: Some(format!("performance {}", row.performance_id)),
            });
            continue;
        };
        if row.file_size.is_some_and(|expected| expected != file.size) {
            sink.push(Finding {
                kind: "sizeMismatch",
                storage_key: row.storage_key.clone(),
                clip_id: Some(row.id),
                detail: Some(format!("db {:?}, file {}", row.file_size, file.size)),
            });
        }
        let sidecar = sidecar_key_of(&row.storage_key).and_then(|key| listing.sidecars.get(&key));
        let problem = match sidecar {
            None => Some("사이드카 없음".to_string()),
            Some(None) => Some("사이드카를 읽지 못함".to_string()),
            Some(Some((sha, sidecar_size))) => {
                if row
                    .sha256
                    .as_deref()
                    .is_some_and(|expected| expected != sha)
                {
                    Some("sha256 이 DB 와 다름".to_string())
                } else if *sidecar_size != file.size {
                    Some(format!(
                        "사이드카 fileSize {sidecar_size}, 파일 {}",
                        file.size
                    ))
                } else {
                    None
                }
            }
        };
        if let Some(detail) = problem {
            sink.push(Finding {
                kind: "sidecarProblem",
                storage_key: row.storage_key.clone(),
                clip_id: Some(row.id),
                detail: Some(detail),
            });
        }
    }

    let retired_files_present = rows
        .iter()
        .filter(|row| !is_live(row))
        .map(|row| row.storage_key.as_str())
        .filter(|key| !live_keys.contains(key) && listing.clips.contains_key(*key))
        .collect::<BTreeSet<_>>()
        .len();

    let mut orphan_bytes = 0;
    let mut orphan_allowed = 0;
    let mut orphan_in_grace = 0;
    for (key, file) in &listing.clips {
        if referenced.contains(key.as_str()) {
            continue;
        }
        if options.allowlist.contains(key) {
            orphan_allowed += 1;
        } else if options.now_epoch - file.modified_epoch < options.orphan_grace_secs {
            orphan_in_grace += 1;
        } else {
            orphan_bytes += file.size;
            sink.push(Finding {
                kind: "orphanFile",
                storage_key: key.clone(),
                clip_id: None,
                detail: Some(format!("{} bytes", file.size)),
            });
        }
    }

    let disk_unknown = available_bytes.is_none();
    if disk_unknown {
        sink.push(Finding {
            kind: "diskUnknown",
            storage_key: String::new(),
            clip_id: None,
            detail: Some("df 로 남은 공간을 읽지 못함".to_string()),
        });
    }
    let low_disk = available_bytes.is_some_and(|available| available < options.min_free_bytes);

    let videos_without_original: Vec<String> = live_videos
        .iter()
        .filter(|video_id| !has_original(&listing.originals, video_id))
        .cloned()
        .collect();
    let failing = sink.count("missingFile")
        + sink.count("sizeMismatch")
        + sink.count("sidecarProblem")
        + sink.count("orphanFile")
        + sink.count("diskUnknown")
        > 0;

    AuditReport {
        status: if failing || low_disk {
            "findings"
        } else {
            "ok"
        },
        cache_dir: cache_dir.display().to_string(),
        db_rows: rows.len(),
        db_live_rows: rows.iter().filter(|row| is_live(row)).count(),
        db_retired_rows: rows.iter().filter(|row| row.status == "RETIRED").count(),
        clip_files: listing.clips.len(),
        clip_bytes: listing.clips.values().map(|file| file.size).sum(),
        sidecar_files: listing.sidecars.len(),
        temp_files: listing.temp_files,
        vanished_during_scan: listing.vanished,
        orphan_files: sink.count("orphanFile"),
        orphan_bytes,
        orphan_allowed,
        orphan_in_grace,
        missing_files: sink.count("missingFile"),
        size_mismatches: sink.count("sizeMismatch"),
        sidecar_problems: sink.count("sidecarProblem"),
        recent_skipped,
        retired_files_present,
        live_videos: live_videos.len(),
        live_videos_without_original: videos_without_original.len(),
        available_bytes,
        min_free_bytes: options.min_free_bytes,
        low_disk,
        disk_unknown,
        directories: listing
            .directories
            .iter()
            .map(|(name, (files, bytes))| DirectorySummary {
                name: name.clone(),
                files: *files,
                bytes: *bytes,
            })
            .collect(),
        findings: sink.findings,
        videos_without_original: videos_without_original
            .into_iter()
            .take(LIST_LIMIT)
            .collect(),
    }
}

/// 사람이 읽을 한 줄 요약(Slack 알림에 쓴다)
pub fn summary_lines(report: &AuditReport) -> Vec<String> {
    let mut lines = vec![
        format!("없는 파일: {}", report.missing_files),
        format!("크기 다름: {}", report.size_mismatches),
        format!("사이드카 문제: {}", report.sidecar_problems),
        format!(
            "행 없는 파일: {} ({} bytes)",
            report.orphan_files, report.orphan_bytes
        ),
    ];
    match report.available_bytes {
        Some(bytes) => lines.push(format!(
            "남은 공간: {:.1}GB (하한 {:.1}GB)",
            bytes as f64 / 1e9,
            report.min_free_bytes as f64 / 1e9
        )),
        None => lines.push("남은 공간: 읽지 못함".to_string()),
    }
    lines
}

fn read_sidecar(path: &Path) -> Option<(String, u64)> {
    let value: serde_json::Value = serde_json::from_slice(&fs::read(path).ok()?).ok()?;
    Some((
        value.get("sha256")?.as_str()?.to_string(),
        value.get("fileSize")?.as_u64()?,
    ))
}

fn modified_epoch(metadata: &fs::Metadata) -> i64 {
    metadata
        .modified()
        .ok()
        .and_then(|time| time.duration_since(UNIX_EPOCH).ok())
        .map(|duration| duration.as_secs() as i64)
        .unwrap_or(0)
}

/// 훑는 동안 클리퍼가 파일을 옮기거나 지울 수 있다. 그런 항목은 None 으로 건너뛴다.
fn metadata_or_vanished(entry: &fs::DirEntry) -> std::io::Result<Option<fs::Metadata>> {
    match entry.metadata() {
        Ok(metadata) => Ok(Some(metadata)),
        Err(error) if error.kind() == ErrorKind::NotFound => Ok(None),
        Err(error) => Err(error),
    }
}

fn directory_totals(path: &Path, vanished: &mut usize) -> std::io::Result<(usize, u64)> {
    let mut files = 0;
    let mut bytes = 0;
    let entries = match fs::read_dir(path) {
        Ok(entries) => entries,
        Err(error) if error.kind() == ErrorKind::NotFound => {
            *vanished += 1;
            return Ok((0, 0));
        }
        Err(error) => return Err(error),
    };
    for entry in entries {
        let entry = entry?;
        let Some(metadata) = metadata_or_vanished(&entry)? else {
            *vanished += 1;
            continue;
        };
        if metadata.is_dir() {
            let (inner_files, inner_bytes) = directory_totals(&entry.path(), vanished)?;
            files += inner_files;
            bytes += inner_bytes;
        } else if metadata.is_file() {
            files += 1;
            bytes += metadata.len();
        }
    }
    Ok((files, bytes))
}

pub fn scan_cache(cache_dir: &Path) -> std::io::Result<CacheListing> {
    let mut listing = CacheListing::default();
    for entry in fs::read_dir(cache_dir)? {
        let entry = entry?;
        let name = entry.file_name().to_string_lossy().into_owned();
        let Some(metadata) = metadata_or_vanished(&entry)? else {
            listing.vanished += 1;
            continue;
        };
        if metadata.is_dir() {
            let path = entry.path();
            let totals = directory_totals(&path, &mut listing.vanished)?;
            listing.directories.insert(name.clone(), totals);
            if name == ORIGINALS_DIR {
                if let Ok(originals) = fs::read_dir(&path) {
                    for original in originals.flatten() {
                        listing
                            .originals
                            .insert(original.file_name().to_string_lossy().into_owned());
                    }
                }
            }
            continue;
        }
        if !metadata.is_file() {
            continue;
        }
        if name.contains(".tmp.") || name.ends_with(".tmp") {
            listing.temp_files += 1;
        } else if name.ends_with(".metadata.json") {
            let sidecar = read_sidecar(&entry.path());
            listing.sidecars.insert(name, sidecar);
        } else if name.ends_with(".mp4") {
            listing.clips.insert(
                name,
                ClipFile {
                    size: metadata.len(),
                    modified_epoch: modified_epoch(&metadata),
                },
            );
        }
    }
    Ok(listing)
}

/// node·Rust 의 statfs 는 f_bsize 로 곱해 lima virtiofs 마운트에서 256배 크게 읽는다. df 는 f_frsize 를 쓴다.
/// POSIX 형식 「파일시스템 1024-blocks Used Available Capacity 마운트지점」의 앞에서 넷째 칸을 읽는다.
pub fn parse_df_available_bytes(stdout: &str) -> Option<u64> {
    let lines: Vec<&str> = stdout.trim().lines().collect();
    if lines.len() < 2 {
        return None;
    }
    let fields: Vec<&str> = lines.last()?.split_whitespace().collect();
    if fields.len() < 6 {
        return None;
    }
    fields[3].parse::<u64>().ok().map(|kib| kib * 1024)
}

pub fn available_bytes(cache_dir: &Path) -> Option<u64> {
    let output = Command::new("df").arg("-Pk").arg(cache_dir).output().ok()?;
    if !output.status.success() {
        return None;
    }
    parse_df_available_bytes(&String::from_utf8_lossy(&output.stdout))
}

pub async fn load_db_clips(pool: &Pool<MySql>) -> Result<Vec<DbClip>, sqlx::Error> {
    // 읽기 전용 트랜잭션으로만 조회한다. storage_path 등은 바이너리 정렬이라 문자로 바꿔 읽는다.
    let mut transaction = pool.begin_with("START TRANSACTION READ ONLY").await?;
    let rows = sqlx::query(
        "SELECT c.id, c.performance_id, c.status, c.is_current, \
                CAST(c.storage_path AS CHAR CHARACTER SET utf8mb4) AS storage_path, c.file_size, \
                CAST(c.sha256 AS CHAR CHARACTER SET utf8mb4) AS sha256, \
                CAST(ps.provider_video_id AS CHAR CHARACTER SET utf8mb4) AS provider_video_id, \
                CAST(UNIX_TIMESTAMP(c.updated_at) AS SIGNED) AS updated_epoch \
         FROM clip_assets c \
         JOIN performances p ON p.id = c.performance_id \
         LEFT JOIN performance_sources ps ON ps.id = p.performance_source_id \
         ORDER BY c.id",
    )
    .fetch_all(&mut *transaction)
    .await?;
    transaction.rollback().await?;

    rows.into_iter()
        .map(|row| {
            let storage_path: String = row.try_get("storage_path")?;
            Ok(DbClip {
                id: row.try_get("id")?,
                performance_id: row.try_get("performance_id")?,
                status: row.try_get("status")?,
                is_current: row.try_get::<i8, _>("is_current")? != 0,
                storage_key: storage_key_of(&storage_path),
                file_size: row.try_get("file_size")?,
                sha256: row.try_get("sha256")?,
                video_id: row.try_get("provider_video_id")?,
                updated_at_epoch: row.try_get("updated_epoch")?,
            })
        })
        .collect()
}

pub fn default_cache_dir() -> PathBuf {
    std::env::var("CLIP_CACHE_DIR")
        .ok()
        .filter(|value| !value.trim().is_empty())
        .map(PathBuf::from)
        .unwrap_or_else(|| PathBuf::from(DEFAULT_CACHE_DIR))
}

#[cfg(test)]
mod tests {
    use super::*;

    const NOW: i64 = 1_800_000_000;
    const DAY: i64 = 86_400;

    fn clip(id: u64, key: &str, status: &str, current: bool, size: u64) -> DbClip {
        DbClip {
            id,
            performance_id: id as i32,
            status: status.to_string(),
            is_current: current,
            storage_key: key.to_string(),
            file_size: Some(size),
            sha256: Some("a".repeat(64)),
            video_id: Some(key[..11].to_string()),
            updated_at_epoch: NOW - 30 * DAY,
        }
    }

    fn listing(files: &[(&str, u64)]) -> CacheListing {
        let mut listing = CacheListing::default();
        for (name, size) in files {
            listing.clips.insert(
                name.to_string(),
                ClipFile {
                    size: *size,
                    modified_epoch: NOW - 30 * DAY,
                },
            );
            let sidecar = sidecar_key_of(name).unwrap();
            listing
                .sidecars
                .insert(sidecar, Some(("a".repeat(64), *size)));
        }
        listing
    }

    fn options() -> AuditOptions {
        AuditOptions {
            now_epoch: NOW,
            recent_secs: DAY,
            orphan_grace_secs: 7 * DAY,
            min_free_bytes: 50,
            allowlist: BTreeSet::new(),
        }
    }

    #[test]
    fn storage_key_is_the_file_name() {
        assert_eq!(
            storage_key_of("/private/tmp/x/clipcache/abcdefghijk-0-42000-v1-copy.mp4"),
            "abcdefghijk-0-42000-v1-copy.mp4"
        );
        assert_eq!(storage_key_of("abc.mp4"), "abc.mp4");
    }

    #[test]
    fn matching_files_and_rows_are_ok() {
        let rows = [clip(
            1,
            "abcdefghijk-0-1000-v1-copy.mp4",
            "PUBLISHED",
            true,
            10,
        )];
        let mut cache = listing(&[("abcdefghijk-0-1000-v1-copy.mp4", 10)]);
        cache
            .originals
            .insert("abcdefghijk-4efd52176fa3.mp4".to_string());
        let report = audit(Path::new("/c"), &rows, &cache, Some(100), &options());
        assert_eq!(report.status, "ok");
        assert_eq!(report.live_videos_without_original, 0);
    }

    #[test]
    fn orphans_missing_and_mismatches_are_reported() {
        let rows = [
            clip(1, "aaaaaaaaaaa-0-1000-v1-copy.mp4", "PUBLISHED", true, 10),
            clip(2, "bbbbbbbbbbb-0-1000-v1-copy.mp4", "PUBLISHED", true, 10),
            clip(3, "ccccccccccc-0-1000-v1-copy.mp4", "RETIRED", false, 10),
        ];
        let mut cache = listing(&[
            ("aaaaaaaaaaa-0-1000-v1-copy.mp4", 11),
            ("ccccccccccc-0-1000-v1-copy.mp4", 10),
            ("ddddddddddd-0-1000-v1-copy.mp4", 7),
        ]);
        cache.sidecars.insert(
            "aaaaaaaaaaa-0-1000-v1-copy.metadata.json".to_string(),
            Some(("b".repeat(64), 11)),
        );
        let report = audit(Path::new("/c"), &rows, &cache, Some(10), &options());
        assert_eq!(report.status, "findings");
        assert_eq!(report.missing_files, 1);
        assert_eq!(report.size_mismatches, 1);
        assert_eq!(report.sidecar_problems, 1);
        assert_eq!(report.orphan_files, 1);
        assert_eq!(report.orphan_bytes, 7);
        assert_eq!(report.retired_files_present, 1);
        assert!(report.low_disk);
        assert_eq!(report.videos_without_original.len(), 2);
    }

    #[test]
    fn recent_rows_and_files_are_skipped() {
        let mut fresh_row = clip(1, "aaaaaaaaaaa-0-1000-v1-copy.mp4", "PUBLISHED", true, 10);
        fresh_row.updated_at_epoch = NOW - 3600;
        let rows = [
            fresh_row,
            clip(2, "bbbbbbbbbbb-0-1000-v1-copy.mp4", "PUBLISHED", true, 10),
        ];
        let mut cache = listing(&[("bbbbbbbbbbb-0-1000-v1-copy.mp4", 11)]);
        cache
            .clips
            .get_mut("bbbbbbbbbbb-0-1000-v1-copy.mp4")
            .unwrap()
            .modified_epoch = NOW - 60;
        let report = audit(Path::new("/c"), &rows, &cache, Some(100), &options());
        assert_eq!(report.recent_skipped, 2);
        assert_eq!(report.missing_files, 0);
        assert_eq!(report.size_mismatches, 0);
        assert_eq!(report.status, "ok");
    }

    #[test]
    fn orphans_in_allowlist_or_grace_are_not_findings() {
        let mut cache = listing(&[
            ("aaaaaaaaaaa-0-1000-v1-copy.mp4", 5),
            ("bbbbbbbbbbb-0-1000-v1-copy.mp4", 5),
            ("ccccccccccc-0-1000-v1-copy.mp4", 5),
        ]);
        cache
            .clips
            .get_mut("bbbbbbbbbbb-0-1000-v1-copy.mp4")
            .unwrap()
            .modified_epoch = NOW - 3 * DAY;
        let mut options = options();
        options.allowlist =
            parse_allowlist("# 이유\naaaaaaaaaaa-0-1000-v1-copy.mp4  # 옛 경계\n\n");
        let report = audit(Path::new("/c"), &[], &cache, Some(100), &options);
        assert_eq!(report.orphan_allowed, 1);
        assert_eq!(report.orphan_in_grace, 1);
        assert_eq!(report.orphan_files, 1);
    }

    #[test]
    fn retired_key_shared_with_live_row_is_not_counted() {
        let key = "aaaaaaaaaaa-0-1000-v1-copy.mp4";
        let rows = [
            clip(1, key, "PUBLISHED", true, 10),
            clip(2, key, "RETIRED", false, 10),
        ];
        let report = audit(
            Path::new("/c"),
            &rows,
            &listing(&[(key, 10)]),
            Some(100),
            &options(),
        );
        assert_eq!(report.retired_files_present, 0);
    }

    #[test]
    fn unknown_disk_space_is_a_finding() {
        let report = audit(
            Path::new("/c"),
            &[],
            &CacheListing::default(),
            None,
            &options(),
        );
        assert!(report.disk_unknown);
        assert_eq!(report.status, "findings");
    }

    #[test]
    fn builtin_allowlist_has_the_known_orphans() {
        let allowlist = parse_allowlist(BUILTIN_ALLOWLIST);
        assert_eq!(allowlist.len(), 19);
        assert!(allowlist.contains("Ybg2BEy_pu0-14240-88040-v1-copy.mp4"));
    }

    #[test]
    fn original_match_needs_the_whole_video_id() {
        let originals: BTreeSet<String> = ["abcdefghijk-4efd52176fa3.mp4".to_string()].into();
        assert!(has_original(&originals, "abcdefghijk"));
        assert!(!has_original(&originals, "abcdefghij"));
        let temp: BTreeSet<String> =
            ["abcdefghijk-4efd52176fa3.mp4.1.x.tmp.mp4".to_string()].into();
        assert!(!has_original(&temp, "abcdefghijk"));
    }

    #[test]
    fn df_output_is_parsed_in_kib() {
        let stdout = "Filesystem 1024-blocks Used Available Capacity Mounted on\n\
                      lima-dfce8de58eff8432 1000204592 213671876 786532716 21% /var/cache/classicmap-video-clips\n";
        assert_eq!(parse_df_available_bytes(stdout), Some(786_532_716 * 1024));
        let spaced = "Filesystem 1024-blocks Used Available Capacity Mounted on\n\
                      /dev/disk5s1 100 40 60 40% /Volumes/My Disk\n";
        assert_eq!(parse_df_available_bytes(spaced), Some(60 * 1024));
        assert_eq!(parse_df_available_bytes("Filesystem\n"), None);
    }
}
