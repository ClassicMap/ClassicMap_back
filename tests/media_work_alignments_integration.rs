//! `scripts/test_media_work_alignments.sh` 가 최소 표와 원본 파일·원본 구간·정렬 지도 migration 을 올린 격리 MySQL 에서 돈다.

use serde_json::{json, Value};
use std::{fs, path::PathBuf, time::SystemTime};
use ClassicMap_back::{
    comparison::repository::ComparisonRepository,
    db,
    media_work_alignment_loader::{
        MediaWorkAlignmentLoadOptions, MediaWorkAlignmentLoadReport, MediaWorkAlignmentLoader,
    },
};

const SHA_A: &str = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
const SHA_B: &str = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
const SHA_C: &str = "cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc";
const SHA_D: &str = "dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd";

fn write_jsonl(rows: &[Value]) -> PathBuf {
    let path = std::env::temp_dir().join(format!(
        "classicmap-work-alignments-{}-{}",
        std::process::id(),
        SystemTime::now()
            .duration_since(SystemTime::UNIX_EPOCH)
            .expect("현재 시각")
            .as_nanos()
    ));
    let text = rows
        .iter()
        .map(Value::to_string)
        .collect::<Vec<_>>()
        .join("\n");
    fs::write(&path, format!("{text}\n")).expect("입력 쓰기");
    path
}

async fn insert_piece(pool: &db::DbPool, title: &str) -> i32 {
    i32::try_from(
        sqlx::query("INSERT INTO pieces (title) VALUES (?)")
            .bind(title)
            .execute(pool)
            .await
            .expect("작품")
            .last_insert_id(),
    )
    .expect("작품 id")
}

async fn insert_source(pool: &db::DbPool, video: &str, sha: &str) -> u64 {
    let source_id = sqlx::query(
        "INSERT INTO performance_sources (provider, provider_video_id, source_url, source_duration_ms)
         VALUES ('youtube', ?, ?, 600000)",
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
         VALUES (?, 0, 600000, 'PUBLISHED', TRUE, ?, ?, 'v2-fs720', 80000000, 600000, ?,
                 JSON_OBJECT(), TRUE)",
    )
    .bind(source_id)
    .bind(&storage_key)
    .bind(format!("https://media.example.test/{storage_key}"))
    .bind(sha)
    .execute(pool)
    .await
    .expect("원본 파일");
    source_id
}

/// WORK 원본 구간(악장 id NULL). 이어 붙인 원본의 경계 방법 'track' 이 CHECK 를 통과하는지도 같이 본다
async fn insert_work_segment(
    pool: &db::DbPool,
    source: u64,
    piece: i32,
    range: (u32, u32),
    method: &str,
) {
    sqlx::query(
        "INSERT INTO source_segments
             (performance_source_id, piece_id, piece_part_id, start_ms, end_ms,
              start_method, end_method, confidence, evidence, editorial_status)
         VALUES (?, ?, NULL, ?, ?, ?, ?, 'high', JSON_ARRAY(), 'PUBLISHED')",
    )
    .bind(source)
    .bind(piece)
    .bind(range.0)
    .bind(range.1)
    .bind(method)
    .bind(method)
    .execute(pool)
    .await
    .expect("WORK 원본 구간");
}

/// 기준 범위 0~10초를 0.5초 간격으로 맞춘 21점
fn line(piece: i32, source: u64, reference: u64, sha: &str, reference_sha: &str) -> Value {
    json!({
        "pieceId": piece,
        "sourceId": source,
        "referenceSourceId": reference,
        "analyzerVersion": "chroma-dtw-chain-v1",
        "mediaSha256": sha,
        "referenceMediaSha256": reference_sha,
        "stepMs": 500,
        "referenceStartMs": 0,
        "referenceEndMs": 10_000,
        "runs": [{
            "referenceStartMs": 0,
            "positionsMs": (0..21).map(|i| 1_000 + i * 550).collect::<Vec<u32>>(),
        }],
        "invalid": [{"referenceStartMs": 4_000, "referenceEndMs": 5_000, "reason": "slope"}],
        "cost": 0.041,
    })
}

async fn load(
    pool: &db::DbPool,
    input: &std::path::Path,
    dry_run: bool,
) -> MediaWorkAlignmentLoadReport {
    MediaWorkAlignmentLoader::load(
        pool,
        &MediaWorkAlignmentLoadOptions {
            input_path: input.to_path_buf(),
            dry_run,
            limit: None,
            run_id: Some("media-work-alignment-test".to_string()),
        },
    )
    .await
    .expect("적재")
}

async fn served(pool: &db::DbPool, piece: i32) -> Value {
    let set = ComparisonRepository::find_media_alignments(pool, piece)
        .await
        .expect("지도 읽기")
        .expect("작품");
    serde_json::to_value(set).expect("직렬화")
}

#[tokio::test]
#[ignore = "scripts/test_media_work_alignments.sh 에서 격리 MySQL 로 실행"]
async fn work_alignments_are_loaded_by_piece_and_served_for_single_movement_pieces() {
    let pool = db::connect_pool().await.expect("격리 테스트 DB 연결");
    let single = insert_piece(&pool, "Liebestraum No. 3").await;
    let with_parts = insert_piece(&pool, "Symphony No. 5").await;
    sqlx::query(
        "INSERT INTO piece_parts (piece_id, part_key, sequence_number) VALUES (?, 'mvt-1', 1)",
    )
    .bind(with_parts)
    .execute(&pool)
    .await
    .expect("악장");

    let reference = insert_source(&pool, "z43_5wyqcc0", SHA_A).await;
    let assembled = insert_source(&pool, "OoCXLtyd3wI", SHA_B).await;
    let other = insert_source(&pool, "z3qlW3whwrY", SHA_C).await;
    insert_work_segment(&pool, reference, single, (0, 10_000), "manual").await;
    insert_work_segment(&pool, assembled, single, (1_000, 13_000), "track").await;
    insert_work_segment(&pool, other, single, (1_000, 13_000), "detect").await;
    insert_work_segment(&pool, reference, with_parts, (0, 10_000), "whole").await;
    insert_work_segment(&pool, assembled, with_parts, (1_000, 13_000), "whole").await;

    let input = write_jsonl(&[
        line(single, assembled, reference, SHA_B, SHA_A),
        // 지금 파일과 해시가 다른 줄은 그 줄만 건너뛴다
        line(single, other, reference, SHA_D, SHA_A),
        // 악장 행이 있는 작품은 악장 지도(media_alignments) 몫이다
        line(with_parts, assembled, reference, SHA_B, SHA_A),
        line(single + 1_000, assembled, reference, SHA_B, SHA_A),
    ]);

    let dry = load(&pool, &input, true).await;
    assert_eq!(dry.planned_mutations.inserted, 1);
    assert_eq!(dry.mutations.total, 0);
    let reasons = dry
        .skipped
        .iter()
        .map(|skipped| (skipped.piece_id, skipped.source_id, skipped.reason))
        .collect::<Vec<_>>();
    assert_eq!(
        reasons,
        vec![
            (single, Some(other), "MEDIA_CHANGED"),
            (with_parts, None, "PIECE_HAS_PARTS"),
            (single + 1_000, None, "PIECE_NOT_FOUND"),
        ]
    );
    let stored = sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM media_work_alignments")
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

    let value = served(&pool, single).await;
    assert_eq!(value["method"], json!("chroma-dtw-chain-v1"));
    assert_eq!(value["stepMs"], json!(500));
    assert_eq!(value["parts"], json!([]));
    assert_eq!(value["work"]["referenceSourceId"], json!(reference));
    assert_eq!(value["work"]["referenceEndMs"], json!(10_000));
    assert_eq!(value["work"]["sources"][0]["sourceId"], json!(assembled));
    assert_eq!(
        value["work"]["sources"][0]["invalid"],
        json!([{"referenceStartMs": 4_000, "referenceEndMs": 5_000}]),
        "무효 구간 이유는 내보내지 않는다"
    );
    assert_eq!(
        served(&pool, with_parts).await,
        json!({"pieceId": with_parts, "method": null, "stepMs": null, "parts": []}),
        "작품 단위 지도가 없으면 work 키가 없다(옛 응답 그대로)"
    );

    // 기준을 바꾼 입력이 새 기준의 WORK 구간과 맞지 않으면 작품째 건너뛰고 옛 줄은 둔다
    let rebased = write_jsonl(&[line(single, reference, assembled, SHA_A, SHA_B)]);
    let rebase_dry = load(&pool, &rebased, true).await;
    assert_eq!(
        rebase_dry
            .skipped
            .iter()
            .map(|s| s.reason)
            .collect::<Vec<_>>(),
        vec!["REFERENCE_SEGMENT_CHANGED"],
        "기준 범위가 기준 원본의 WORK 구간과 다르면 작품째 건너뛴다"
    );

    // 기준 원본 파일이 바뀌면 작품 단위 지도가 통째로 빠진다
    sqlx::query("UPDATE media_files SET sha256 = ? WHERE performance_source_id = ?")
        .bind(SHA_D)
        .bind(reference)
        .execute(&pool)
        .await
        .expect("기준 파일 다시 만듦");
    assert_eq!(
        served(&pool, single).await,
        json!({"pieceId": single, "method": null, "stepMs": null, "parts": []})
    );
    let stale = load(&pool, &input, true).await;
    assert_eq!(stale.planned_mutations.total, 0, "옛 줄은 그대로 둔다");
    assert!(stale
        .skipped
        .iter()
        .any(|skipped| skipped.piece_id == single && skipped.reason == "REFERENCE_MEDIA_CHANGED"));

    // 입력에서 원본을 빼고 다시 넣으면 그 원본 줄은 지운다
    sqlx::query("UPDATE media_files SET sha256 = ? WHERE performance_source_id = ?")
        .bind(SHA_A)
        .bind(reference)
        .execute(&pool)
        .await
        .expect("기준 파일 되돌림");
    let emptied = write_jsonl(&[line(single, other, reference, SHA_D, SHA_A)]);
    let removed = load(&pool, &emptied, false).await;
    assert_eq!(
        (removed.mutations.deleted, removed.skipped.len()),
        (1, 1),
        "건너뛴 원본만 남은 입력은 옛 줄을 지운다"
    );

    let _ = fs::remove_file(input);
    let _ = fs::remove_file(rebased);
    let _ = fs::remove_file(emptied);
}
