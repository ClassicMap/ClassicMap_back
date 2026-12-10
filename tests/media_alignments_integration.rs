//! `scripts/test_media_alignments.sh` 가 최소 표와 원본 파일·원본 구간·정렬 지도 migration 을 올린 격리 MySQL 에서 돈다.

use serde_json::{json, Value};
use std::{
    fs,
    path::{Path, PathBuf},
    time::SystemTime,
};
use ClassicMap_back::{
    comparison::repository::ComparisonRepository,
    db,
    media_alignment_loader::{
        MediaAlignmentLoadOptions, MediaAlignmentLoadReport, MediaAlignmentLoader,
    },
};

const SHA_A: &str = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
const SHA_B: &str = "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb";
const SHA_C: &str = "cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc";
const SHA_D: &str = "dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd";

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
    let path = unique_path("media-alignments");
    let text = rows
        .iter()
        .map(Value::to_string)
        .collect::<Vec<_>>()
        .join("\n");
    fs::write(&path, format!("{text}\n")).expect("입력 쓰기");
    path
}

async fn insert_source(pool: &db::DbPool, video: &str, sha: &str) -> u64 {
    let source_id = sqlx::query(
        "INSERT INTO performance_sources (provider, provider_video_id, source_url, source_duration_ms)
         VALUES ('youtube', ?, ?, 2000000)",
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
         VALUES (?, 0, 2000000, 'PUBLISHED', TRUE, ?, ?, 'v2-fs720', 276824064, 2000000, ?,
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

async fn insert_segment(pool: &db::DbPool, source: u64, piece: i32, part: u64, range: (u32, u32)) {
    sqlx::query(
        "INSERT INTO source_segments
             (performance_source_id, piece_id, piece_part_id, start_ms, end_ms,
              start_method, end_method, confidence, evidence, editorial_status)
         VALUES (?, ?, ?, ?, ?, 'chapters', 'chapters', 'high', JSON_ARRAY(), 'PUBLISHED')",
    )
    .bind(source)
    .bind(piece)
    .bind(part)
    .bind(range.0)
    .bind(range.1)
    .execute(pool)
    .await
    .expect("원본 구간");
}

/// 기준 범위 10초를 0.5초 간격으로 맞춘 21점. `fold` 면 기준 5초 뒤가 첫째 판으로 되돌아간다
fn runs(reference_start: u32, source_start: u32, fold: bool) -> Value {
    let points = |from: u32, count: u32| (0..count).map(|i| from + i * 450).collect::<Vec<_>>();
    if fold {
        json!([
            {"referenceStartMs": reference_start, "positionsMs": points(source_start, 10)},
            {"referenceStartMs": reference_start + 5_000, "positionsMs": points(source_start, 11)},
        ])
    } else {
        json!([{"referenceStartMs": reference_start, "positionsMs": points(source_start, 21)}])
    }
}

struct Line {
    part: u64,
    source: u64,
    reference: u64,
    sha: &'static str,
    reference_sha: &'static str,
    reference_range: (u32, u32),
    source_start: u32,
    fold: bool,
}

fn line(piece: i32, spec: &Line) -> Value {
    json!({
        "pieceId": piece,
        "partId": spec.part,
        "sourceId": spec.source,
        "referenceSourceId": spec.reference,
        "analyzerVersion": "chroma-dtw-chain-v1",
        "mediaSha256": spec.sha,
        "referenceMediaSha256": spec.reference_sha,
        "stepMs": 500,
        "referenceStartMs": spec.reference_range.0,
        "referenceEndMs": spec.reference_range.1,
        "runs": runs(spec.reference_range.0, spec.source_start, spec.fold),
        "invalid": [{
            "referenceStartMs": spec.reference_range.0 + 2_000,
            "referenceEndMs": spec.reference_range.0 + 4_000,
            "reason": "landmark",
        }],
        "cost": 0.035,
    })
}

async fn load(pool: &db::DbPool, input: &Path, dry_run: bool) -> MediaAlignmentLoadReport {
    MediaAlignmentLoader::load(
        pool,
        &MediaAlignmentLoadOptions {
            input_path: input.to_path_buf(),
            dry_run,
            limit: None,
            run_id: Some("media-alignment-test".to_string()),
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

fn served_sources(value: &Value) -> Vec<(u64, Vec<u64>)> {
    value["parts"]
        .as_array()
        .expect("parts")
        .iter()
        .map(|part| {
            (
                part["partId"].as_u64().expect("partId"),
                part["sources"]
                    .as_array()
                    .expect("sources")
                    .iter()
                    .map(|source| source["sourceId"].as_u64().expect("sourceId"))
                    .collect(),
            )
        })
        .collect()
}

#[tokio::test]
#[ignore = "scripts/test_media_alignments.sh 에서 격리 MySQL 로 실행"]
async fn media_alignments_are_loaded_by_part_and_served_only_for_current_files() {
    let pool = db::connect_pool().await.expect("격리 테스트 DB 연결");
    let piece = i32::try_from(
        sqlx::query("INSERT INTO pieces (title) VALUES ('Symphony No. 5')")
            .execute(&pool)
            .await
            .expect("작품")
            .last_insert_id(),
    )
    .expect("작품 id");
    let mut parts = Vec::new();
    for (sequence, key) in [(1, "mvt-1"), (2, "mvt-2"), (3, "mvt-3")] {
        parts.push(
            sqlx::query(
                "INSERT INTO piece_parts (piece_id, part_key, sequence_number) VALUES (?, ?, ?)",
            )
            .bind(piece)
            .bind(key)
            .bind(sequence)
            .execute(&pool)
            .await
            .expect("악장")
            .last_insert_id(),
        );
    }
    let (first, second, third) = (parts[0], parts[1], parts[2]);
    let chung = insert_source(&pool, "NWWbA5H5pEs", SHA_A).await;
    let kleiber = insert_source(&pool, "PPl8nIbzMj0", SHA_B).await;
    let thielemann = insert_source(&pool, "q_kw904K2bw", SHA_C).await;
    // 악장마다 원본 셋의 공개 구간. 기준 범위는 10초, 다른 원본은 넉넉히 둔다
    for (part, offset) in [(first, 0), (second, 100_000), (third, 200_000)] {
        for source in [chung, kleiber, thielemann] {
            insert_segment(&pool, source, piece, part, (offset, offset + 10_000)).await;
        }
    }

    let spec = |part: u64, source: u64, reference: u64, offset: u32| Line {
        part,
        source,
        reference,
        sha: match source {
            id if id == chung => SHA_A,
            id if id == kleiber => SHA_B,
            _ => SHA_C,
        },
        reference_sha: if reference == kleiber { SHA_B } else { SHA_C },
        reference_range: (offset, offset + 10_000),
        source_start: offset,
        fold: false,
    };
    let mut folded = spec(second, chung, thielemann, 100_000);
    folded.fold = true;
    let mut wrong_file = spec(second, kleiber, thielemann, 100_000);
    wrong_file.sha = SHA_D;
    let mut wrong_reference_range = spec(third, chung, kleiber, 200_000);
    wrong_reference_range.reference_range = (200_500, 210_500);
    let input = write_jsonl(&[
        line(piece, &spec(first, chung, kleiber, 0)),
        line(piece, &spec(first, thielemann, kleiber, 0)),
        line(piece, &folded),
        // 지금 파일과 해시가 다른 줄은 그 줄만 건너뛴다
        line(piece, &wrong_file),
        // 기준 범위가 기준 원본의 공개 구간과 다르면 악장 전체를 건너뛴다
        line(piece, &wrong_reference_range),
        // 없는 악장
        line(piece, &spec(999_999, chung, kleiber, 0)),
    ]);

    let dry = load(&pool, &input, true).await;
    assert_eq!(dry.planned_mutations.inserted, 3);
    assert_eq!(dry.mutations.total, 0);
    let reasons = dry
        .skipped
        .iter()
        .map(|skipped| (skipped.part_id, skipped.source_id, skipped.reason))
        .collect::<Vec<_>>();
    assert_eq!(
        reasons,
        vec![
            (second, Some(kleiber), "MEDIA_CHANGED"),
            (third, None, "REFERENCE_SEGMENT_CHANGED"),
            (999_999, None, "PART_NOT_FOUND"),
        ]
    );
    let stored = sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM media_alignments")
        .fetch_one(&pool)
        .await
        .expect("dry-run 뒤 행 수");
    assert_eq!(stored, 0, "dry-run 은 쓰지 않는다");

    let applied = load(&pool, &input, false).await;
    assert_eq!(applied.mutations.inserted, 3);
    let again = load(&pool, &input, true).await;
    assert_eq!(
        again.planned_mutations.total, 0,
        "두 번째 dry-run 은 바뀌는 것이 없다"
    );
    assert_eq!(again.unchanged, 3);

    let value = served(&pool, piece).await;
    assert_eq!(value["method"], json!("chroma-dtw-chain-v1"));
    assert_eq!(value["stepMs"], json!(500));
    assert_eq!(
        served_sources(&value),
        vec![(first, vec![chung, thielemann]), (second, vec![chung])]
    );
    assert_eq!(value["parts"][0]["referenceSourceId"], json!(kleiber));
    assert_eq!(
        value["parts"][1]["sources"][0]["runs"][1]["referenceStartMs"],
        json!(105_000),
        "반복을 접은 지도는 두 조각으로 나간다"
    );
    assert_eq!(
        value["parts"][0]["sources"][0]["invalid"],
        json!([{"referenceStartMs": 2_000, "referenceEndMs": 4_000}]),
        "무효 구간 이유는 내보내지 않는다"
    );

    // 첫 악장 기준을 클라이버 → 틸레만으로 바꾸면 옛 틸레만 줄은 지워진다
    let rebased = write_jsonl(&[
        line(piece, &spec(first, chung, thielemann, 0)),
        line(piece, &spec(first, kleiber, thielemann, 0)),
    ]);
    let changed = load(&pool, &rebased, false).await;
    assert_eq!(
        (
            changed.mutations.inserted,
            changed.mutations.updated,
            changed.mutations.deleted
        ),
        (1, 1, 1)
    );
    let value = served(&pool, piece).await;
    assert_eq!(
        served_sources(&value),
        vec![(first, vec![chung, kleiber]), (second, vec![chung])]
    );

    // 둘째 악장만 다른 방식으로 넣으면 작품 안에서 방식이 섞이므로 건너뛴다
    let mut other_method = line(piece, &spec(second, chung, thielemann, 100_000));
    other_method["analyzerVersion"] = json!("chroma-dtw-chain-v2");
    let mismatch_input = write_jsonl(&[other_method]);
    let mismatch = load(&pool, &mismatch_input, true).await;
    assert_eq!(mismatch.planned_mutations.total, 0);
    assert_eq!(mismatch.skipped.len(), 1);
    assert_eq!(mismatch.skipped[0].reason, "PIECE_METHOD_MISMATCH");

    // 원본 하나의 파일이 바뀌면 그 원본만, 기준 원본의 파일이 바뀌면 그 기준을 쓰는 악장이 통째로 빠진다
    sqlx::query("UPDATE media_files SET sha256 = ? WHERE performance_source_id = ?")
        .bind(SHA_D)
        .bind(kleiber)
        .execute(&pool)
        .await
        .expect("클라이버 파일 다시 만듦");
    assert_eq!(
        served_sources(&served(&pool, piece).await),
        vec![(first, vec![chung]), (second, vec![chung])]
    );
    sqlx::query("UPDATE media_files SET sha256 = ? WHERE performance_source_id = ?")
        .bind(SHA_D)
        .bind(thielemann)
        .execute(&pool)
        .await
        .expect("틸레만 파일 다시 만듦");
    assert_eq!(
        served(&pool, piece).await,
        json!({"pieceId": piece, "method": null, "stepMs": null, "parts": []})
    );

    let missing = ComparisonRepository::find_media_alignments(&pool, piece + 1000)
        .await
        .expect("없는 작품 읽기");
    assert!(missing.is_none(), "없는 작품은 None(404)");

    let _ = fs::remove_file(input);
    let _ = fs::remove_file(rebased);
    let _ = fs::remove_file(mismatch_input);
}
