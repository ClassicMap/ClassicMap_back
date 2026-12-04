//! 클립 저장소 파일과 `clip_assets` 행을 맞대 본다. 읽기만 한다.
//!
//! 클립 파일은 클리퍼 캐시 맨 위에 `{videoId}-{startMs}-{durationMs}-{profile}.mp4` 와 사이드카
//! `.metadata.json` 으로 있다. DB 의 `storage_path` 는 적재한 기계의 절대 경로라(옛 행은 맥 scratchpad
//! 경로다) 파일 이름만 비교한다. 하위 폴더(originals·sources·align 등)는 클립이 아니라 따로 센다.

use serde::Serialize;
use sqlx::{MySql, Pool, Row};
use std::collections::{BTreeMap, BTreeSet};
use std::fs;
use std::path::{Path, PathBuf};
use std::process::Command;

pub const DEFAULT_CACHE_DIR: &str = "/var/cache/classicmap-video-clips";
pub const ORIGINALS_DIR: &str = "originals";
const LIST_LIMIT: usize = 200;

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
}

#[derive(Debug, Clone, Default)]
pub struct CacheListing {
    /// 맨 위 클립 파일 이름 → 크기
    pub clips: BTreeMap<String, u64>,
    /// 맨 위 사이드카 파일 이름 → (sha256, fileSize)
    pub sidecars: BTreeMap<String, Option<(String, u64)>>,
    /// 맨 위의 받다 만 임시 파일 수
    pub temp_files: usize,
    /// 하위 폴더 이름 → (파일 수, 바이트)
    pub directories: BTreeMap<String, (usize, u64)>,
    /// originals/ 의 원본 파일 이름
    pub originals: BTreeSet<String>,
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
    pub orphan_files: usize,
    pub orphan_bytes: u64,
    pub missing_files: usize,
    pub size_mismatches: usize,
    pub sidecar_problems: usize,
    pub retired_files_present: usize,
    pub live_videos: usize,
    pub live_videos_without_original: usize,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub available_bytes: Option<u64>,
    pub min_free_bytes: u64,
    pub low_disk: bool,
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

pub fn audit(
    cache_dir: &Path,
    rows: &[DbClip],
    listing: &CacheListing,
    available_bytes: Option<u64>,
    min_free_bytes: u64,
) -> AuditReport {
    let mut findings = Vec::new();
    let mut counts: BTreeMap<&'static str, usize> = BTreeMap::new();
    let mut push = |finding: Finding, findings: &mut Vec<Finding>| {
        let count = counts.entry(finding.kind).or_default();
        *count += 1;
        if *count <= LIST_LIMIT {
            findings.push(finding);
        }
    };

    let referenced: BTreeSet<&str> = rows.iter().map(|row| row.storage_key.as_str()).collect();
    let mut retired_files_present = 0;
    let mut live_videos = BTreeSet::new();

    for row in rows {
        let present = listing.clips.get(&row.storage_key);
        if !is_live(row) {
            if present.is_some() {
                retired_files_present += 1;
            }
            continue;
        }
        if let Some(video_id) = &row.video_id {
            live_videos.insert(video_id.clone());
        }
        let Some(size) = present else {
            push(
                Finding {
                    kind: "missingFile",
                    storage_key: row.storage_key.clone(),
                    clip_id: Some(row.id),
                    detail: Some(format!("performance {}", row.performance_id)),
                },
                &mut findings,
            );
            continue;
        };
        if row.file_size.is_some_and(|expected| expected != *size) {
            push(
                Finding {
                    kind: "sizeMismatch",
                    storage_key: row.storage_key.clone(),
                    clip_id: Some(row.id),
                    detail: Some(format!("db {:?}, file {size}", row.file_size)),
                },
                &mut findings,
            );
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
                } else if *sidecar_size != *size {
                    Some(format!("사이드카 fileSize {sidecar_size}, 파일 {size}"))
                } else {
                    None
                }
            }
        };
        if let Some(detail) = problem {
            push(
                Finding {
                    kind: "sidecarProblem",
                    storage_key: row.storage_key.clone(),
                    clip_id: Some(row.id),
                    detail: Some(detail),
                },
                &mut findings,
            );
        }
    }

    let mut orphan_bytes = 0;
    for (key, size) in &listing.clips {
        if !referenced.contains(key.as_str()) {
            orphan_bytes += size;
            push(
                Finding {
                    kind: "orphanFile",
                    storage_key: key.clone(),
                    clip_id: None,
                    detail: Some(format!("{size} bytes")),
                },
                &mut findings,
            );
        }
    }

    let videos_without_original: Vec<String> = live_videos
        .iter()
        .filter(|video_id| !has_original(&listing.originals, video_id))
        .cloned()
        .collect();
    let low_disk = available_bytes.is_some_and(|available| available < min_free_bytes);
    let count = |kind: &str| counts.get(kind).copied().unwrap_or(0);
    let has_findings = count("missingFile")
        + count("sizeMismatch")
        + count("sidecarProblem")
        + count("orphanFile")
        > 0;

    AuditReport {
        status: if has_findings || low_disk {
            "findings"
        } else {
            "ok"
        },
        cache_dir: cache_dir.display().to_string(),
        db_rows: rows.len(),
        db_live_rows: rows.iter().filter(|row| is_live(row)).count(),
        db_retired_rows: rows.iter().filter(|row| row.status == "RETIRED").count(),
        clip_files: listing.clips.len(),
        clip_bytes: listing.clips.values().sum(),
        sidecar_files: listing.sidecars.len(),
        temp_files: listing.temp_files,
        orphan_files: count("orphanFile"),
        orphan_bytes,
        missing_files: count("missingFile"),
        size_mismatches: count("sizeMismatch"),
        sidecar_problems: count("sidecarProblem"),
        retired_files_present,
        live_videos: live_videos.len(),
        live_videos_without_original: videos_without_original.len(),
        available_bytes,
        min_free_bytes,
        low_disk,
        directories: listing
            .directories
            .iter()
            .map(|(name, (files, bytes))| DirectorySummary {
                name: name.clone(),
                files: *files,
                bytes: *bytes,
            })
            .collect(),
        findings,
        videos_without_original: videos_without_original
            .into_iter()
            .take(LIST_LIMIT)
            .collect(),
    }
}

fn read_sidecar(path: &Path) -> Option<(String, u64)> {
    let value: serde_json::Value = serde_json::from_slice(&fs::read(path).ok()?).ok()?;
    Some((
        value.get("sha256")?.as_str()?.to_string(),
        value.get("fileSize")?.as_u64()?,
    ))
}

fn directory_totals(path: &Path) -> std::io::Result<(usize, u64)> {
    let mut files = 0;
    let mut bytes = 0;
    for entry in fs::read_dir(path)? {
        let entry = entry?;
        let metadata = entry.metadata()?;
        if metadata.is_dir() {
            let (inner_files, inner_bytes) = directory_totals(&entry.path())?;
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
        let metadata = entry.metadata()?;
        if metadata.is_dir() {
            let path = entry.path();
            listing
                .directories
                .insert(name.clone(), directory_totals(&path)?);
            if name == ORIGINALS_DIR {
                for original in fs::read_dir(&path)? {
                    listing
                        .originals
                        .insert(original?.file_name().to_string_lossy().into_owned());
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
            listing.clips.insert(name, metadata.len());
        }
    }
    Ok(listing)
}

/// node·Rust 의 statfs 는 f_bsize 로 곱해 lima virtiofs 마운트에서 256배 크게 읽는다. df 는 f_frsize 를 쓴다.
pub fn parse_df_available_bytes(stdout: &str) -> Option<u64> {
    let fields: Vec<&str> = stdout.trim().lines().last()?.split_whitespace().collect();
    if fields.len() < 6 {
        return None;
    }
    fields[fields.len() - 3]
        .parse::<u64>()
        .ok()
        .map(|kib| kib * 1024)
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
                CAST(ps.provider_video_id AS CHAR CHARACTER SET utf8mb4) AS provider_video_id \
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
        }
    }

    fn listing(files: &[(&str, u64)]) -> CacheListing {
        let mut listing = CacheListing::default();
        for (name, size) in files {
            listing.clips.insert(name.to_string(), *size);
            let sidecar = sidecar_key_of(name).unwrap();
            listing
                .sidecars
                .insert(sidecar, Some(("a".repeat(64), *size)));
        }
        listing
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
        let report = audit(Path::new("/c"), &rows, &cache, Some(100), 50);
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
        let report = audit(Path::new("/c"), &rows, &cache, Some(10), 50);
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
        assert_eq!(parse_df_available_bytes("Filesystem\n"), None);
    }
}
