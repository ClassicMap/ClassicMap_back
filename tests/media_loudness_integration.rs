//! `scripts/test_media_loudness.sh` 가 최소 표와 원본 파일·음량 migration 을 올린 격리 MySQL 에서 돈다.

use serde_json::{json, Value};
use std::{
    fs,
    path::{Path, PathBuf},
    time::SystemTime,
};
use ClassicMap_back::{
    comparison::repository::ComparisonRepository,
    db,
    loudness_profile_loader::{LoudnessLoadOptions, LoudnessLoadReport, LoudnessProfileLoader},
};

const SHA_A: &str = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
const SHA_B: &str = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";

fn unique_path(name: &str) -> PathBuf {
    std::env::temp_dir().join(format!(
        "classicmap-{name}-{}-{}",
        std::process::id(),
        SystemTime::now()
            .duration_since(SystemTime::UNIX_EPOCH)
            .expect("현재 시각")
            .as_nanos()
    ))
}

fn write_jsonl(rows: &[Value]) -> PathBuf {
    let path = unique_path("media-loudness");
    let text = rows
        .iter()
        .map(Value::to_string)
        .collect::<Vec<_>>()
        .join("\n");
    fs::write(&path, format!("{text}\n")).expect("입력 쓰기");
    path
}

async fn insert_media_file(pool: &db::DbPool, video: &str, sha: &str) -> u64 {
    let source_id = sqlx::query(
        "INSERT INTO performance_sources (provider, provider_video_id, source_url, source_duration_ms)
         VALUES ('youtube', ?, ?, 1899430)",
    )
    .bind(video)
    .bind(format!("https://www.youtube.com/watch?v={video}"))
    .execute(pool)
    .await
    .expect("원본")
    .last_insert_id();
    let storage_key = format!("{video}.{}.v2-fs720.mp4", &sha[..12]);
    sqlx::query(
        "INSERT INTO media_files
             (performance_source_id, source_start_ms, source_end_ms, status, is_current,
              storage_key, public_url, encoding_profile_version, file_size, duration_ms, sha256,
              ffprobe_result, faststart_verified)
         VALUES (?, 0, 1899000, 'PUBLISHED', TRUE, ?, ?, 'v2-fs720', 276824064, 1899430, ?,
                 JSON_OBJECT(), TRUE)",
    )
    .bind(source_id)
    .bind(&storage_key)
    .bind(format!("https://media.example.test/{storage_key}"))
    .bind(sha)
    .execute(pool)
    .await
    .expect("원본 파일")
    .last_insert_id()
}

/// 31분 파일을 1초 간격으로 잰 모양. 1,900점, 가운데가 가장 세다
fn curve() -> Vec<f64> {
    (0..1_900)
        .map(|index: i32| -f64::from((index - 950).abs()) / 20.0)
        .map(|value| (value * 10.0).round() / 10.0)
        .collect()
}

fn media_line(media_file_id: u64, sha: &str, curve: &[f64]) -> Value {
    json!({
        "mediaFileId": media_file_id,
        "analyzerVersion": "ebur128-short-v1",
        "mediaSha256": sha,
        "stepMs": 1000,
        "durationMs": 1_899_430,
        "curveRelDb": curve,
    })
}

async fn load(pool: &db::DbPool, input: &Path, dry_run: bool) -> LoudnessLoadReport {
    LoudnessProfileLoader::load(
        pool,
        &LoudnessLoadOptions {
            input_path: input.to_path_buf(),
            dry_run,
            limit: None,
            run_id: Some("media-loudness-test".to_string()),
        },
    )
    .await
    .expect("적재")
}

#[tokio::test]
#[ignore = "scripts/test_media_loudness.sh 에서 격리 MySQL 로 실행"]
async fn media_loudness_is_loaded_idempotently_and_served_only_for_the_current_file() {
    let pool = db::connect_pool().await.expect("격리 테스트 DB 연결");
    let measured = insert_media_file(&pool, "NWWbA5H5pEs", SHA_A).await;
    let other = insert_media_file(&pool, "vidBBBBBBB2", SHA_A).await;

    let input = write_jsonl(&[
        media_line(measured, SHA_A, &curve()),
        // 다른 파일을 잰 줄(해시가 다르다)과 없는 파일 줄은 건너뛴다
        media_line(other, SHA_B, &curve()),
        media_line(999_999, SHA_A, &curve()),
    ]);

    let dry = load(&pool, &input, true).await;
    assert_eq!(dry.planned_mutations.inserted, 1);
    assert_eq!(dry.mutations.total, 0);
    let reasons = dry
        .skipped
        .iter()
        .map(|skipped| (skipped.media_file_id, skipped.clip_asset_id, skipped.reason))
        .collect::<Vec<_>>();
    assert_eq!(
        reasons,
        vec![
            (Some(other), None, "MEDIA_CHANGED"),
            (Some(999_999), None, "MEDIA_NOT_FOUND"),
        ]
    );
    let stored = sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM media_loudness_profiles")
        .fetch_one(&pool)
        .await
        .expect("dry-run 뒤 행 수");
    assert_eq!(stored, 0, "dry-run 은 쓰지 않는다");

    let applied = load(&pool, &input, false).await;
    assert_eq!(applied.mutations.inserted, 1);
    let again = load(&pool, &input, true).await;
    assert_eq!(
        again.planned_mutations.total, 0,
        "두 번째 dry-run 은 바뀌는 것이 없다"
    );
    assert_eq!(again.unchanged, 1);

    let served = ComparisonRepository::find_current_media_loudness(&pool, &[measured, other])
        .await
        .expect("곡선 읽기");
    assert_eq!(served.len(), 1, "잰 파일만 곡선이 있다");
    let (step_ms, served_curve) = served.get(&measured).expect("잰 파일 곡선");
    assert_eq!(*step_ms, 1_000);
    assert_eq!(served_curve, &curve());

    // 곡선이 바뀌면 고쳐 쓴다
    let mut louder_start = curve();
    louder_start[0] = -1.0;
    let changed = write_jsonl(&[media_line(measured, SHA_A, &louder_start)]);
    let updated = load(&pool, &changed, false).await;
    assert_eq!(updated.mutations.updated, 1);

    // 파일을 다시 만들어 해시가 바뀌면 옛 곡선은 내보내지 않는다
    sqlx::query("UPDATE media_files SET sha256 = ? WHERE id = ?")
        .bind(SHA_B)
        .bind(measured)
        .execute(&pool)
        .await
        .expect("파일 다시 만듦");
    let stale = ComparisonRepository::find_current_media_loudness(&pool, &[measured])
        .await
        .expect("곡선 읽기");
    assert!(stale.is_empty(), "해시가 다르면 곡선을 내보내지 않는다");
    let rejected = load(&pool, &changed, true).await;
    assert_eq!(rejected.skipped.len(), 1);
    assert_eq!(rejected.skipped[0].reason, "MEDIA_CHANGED");

    let _ = fs::remove_file(input);
    let _ = fs::remove_file(changed);
}
