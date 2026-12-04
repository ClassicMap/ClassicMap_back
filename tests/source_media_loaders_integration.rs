//! `scripts/test_source_media_loaders.sh` 가 최소 표와 새 migration 을 올린 격리 MySQL 에서 돈다.

use serde_json::{json, Value};
use std::{fs, path::PathBuf, process::Command, time::SystemTime};
use ClassicMap_back::{
    db,
    media_file_loader::{MediaFileLoadOptions, MediaFileLoader, DEFAULT_MAX_FILE_SIZE_BYTES},
    performance_retirement::{PerformanceRetirement, RetirementOptions},
    source_segment_loader::{SegmentLoadOptions, SourceSegmentLoader},
};

const BASE: &str = "https://media.example.test/classicmap/clips/media";
const SOURCE_DURATION_MS: u32 = 600_000;
const VIDEOS: [&str; 5] = [
    "vidAAAAAAA1",
    "vidBBBBBBB2",
    "vidCCCCCCC3",
    "vidDDDDDDD4",
    "vidEEEEEEE5",
];

struct Fixture {
    piece_id: i32,
    part_a: u64,
    part_b: u64,
    child_part: u64,
    sector_id: i32,
    sources: Vec<u64>,
    performances: Vec<i32>,
}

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

fn write_jsonl(name: &str, rows: &[Value]) -> PathBuf {
    let path = unique_path(name);
    let text = rows
        .iter()
        .map(Value::to_string)
        .collect::<Vec<_>>()
        .join("\n");
    fs::write(&path, format!("{text}\n")).expect("입력 쓰기");
    path
}

async fn exec(pool: &db::DbPool, sql: &str) -> u64 {
    sqlx::query(sql)
        .execute(pool)
        .await
        .unwrap_or_else(|error| panic!("{sql}: {error}"))
        .last_insert_id()
}

async fn add_performance(pool: &db::DbPool, fixture: &Fixture, index: usize) -> i32 {
    let source_id = fixture.sources[index];
    let artist_id = i32::try_from(index + 1).expect("연주자 id");
    let id = sqlx::query(
        "INSERT INTO performances (piece_id, sector_id, artist_id, video_id, performance_source_id,
                                   start_ms, end_ms, publish_status)
         VALUES (?, ?, ?, ?, ?, 10000, 70000, 'PUBLISHED')",
    )
    .bind(fixture.piece_id)
    .bind(fixture.sector_id)
    .bind(artist_id)
    .bind(VIDEOS[index])
    .bind(source_id)
    .execute(pool)
    .await
    .expect("연주")
    .last_insert_id();
    let id = i32::try_from(id).expect("연주 id");
    sqlx::query(
        "INSERT INTO clip_assets (performance_id, status, public_url, is_current)
         VALUES (?, 'PUBLISHED', 'https://media.example.test/clip', TRUE)",
    )
    .bind(id)
    .execute(pool)
    .await
    .expect("클립");
    id
}

async fn prepare(pool: &db::DbPool) -> Fixture {
    let piece_id = i32::try_from(
        exec(
            pool,
            "INSERT INTO pieces (title) VALUES ('통합 시험 교향곡')",
        )
        .await,
    )
    .expect("작품 id");
    let part = |key: &str, sequence: i32, parent: Option<u64>| {
        sqlx::query(
            "INSERT INTO piece_parts (piece_id, parent_part_id, part_key, sequence_number)
             VALUES (?, ?, ?, ?)",
        )
        .bind(piece_id)
        .bind(parent)
        .bind(key.to_string())
        .bind(sequence)
    };
    let part_a = part("mvt-1", 1, None)
        .execute(pool)
        .await
        .expect("1악장")
        .last_insert_id();
    let part_b = part("mvt-2", 2, None)
        .execute(pool)
        .await
        .expect("2악장")
        .last_insert_id();
    let child_part = part("mvt-1-a", 1, Some(part_a))
        .execute(pool)
        .await
        .expect("하위 part")
        .last_insert_id();
    let mut sources = Vec::new();
    for (index, video) in VIDEOS.iter().enumerate() {
        exec(
            pool,
            &format!("INSERT INTO artists (name) VALUES ('연주자 {index}')"),
        )
        .await;
        let source_id = sqlx::query(
            "INSERT INTO performance_sources (provider, provider_video_id, source_url, source_duration_ms)
             VALUES ('youtube', ?, ?, ?)",
        )
        .bind(*video)
        .bind(format!("https://www.youtube.com/watch?v={video}"))
        .bind(SOURCE_DURATION_MS)
        .execute(pool)
        .await
        .expect("원본")
        .last_insert_id();
        sqlx::query(
            "INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary)
             VALUES (?, ?, 'soloist', TRUE)",
        )
        .bind(source_id)
        .bind(i32::try_from(index + 1).expect("연주자 id"))
        .execute(pool)
        .await
        .expect("크레딧");
        sources.push(source_id);
    }
    let sector_id = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, piece_part_id, sector_name, editorial_status)
         VALUES (?, ?, '1악장 첫 주제', 'EDITOR_REVIEWED')",
    )
    .bind(piece_id)
    .bind(part_a)
    .execute(pool)
    .await
    .expect("구간")
    .last_insert_id();
    let mut fixture = Fixture {
        piece_id,
        part_a,
        part_b,
        child_part,
        sector_id: i32::try_from(sector_id).expect("구간 id"),
        sources,
        performances: Vec::new(),
    };
    for index in 0..3 {
        let id = add_performance(pool, &fixture, index).await;
        fixture.performances.push(id);
    }
    sqlx::query(
        "INSERT INTO performance_listening_notes (performance_id, headline, editorial_status)
         VALUES (?, '처음부터 천둥처럼', 'PUBLISHED')",
    )
    .bind(fixture.performances[0])
    .execute(pool)
    .await
    .expect("노트");
    fixture
}

fn media_row(source_id: u64, video: &str, sha: &str, extra: Value) -> Value {
    let key = format!("{video}.{}.v2-fs720.mp4", &sha[..12]);
    let mut row = json!({
        "performanceSourceId": source_id,
        "videoId": video,
        "storageKey": key,
        "publicUrl": format!("{BASE}/{key}"),
        "encodingProfileVersion": "v2-fs720",
        "fileSize": 276_824_064u64,
        "durationMs": 600_430,
        "sha256": sha,
        "ffprobeResult": {"format": {"duration": "600.43"}, "streams": [{"codec_name": "h264"}]},
        "faststartVerified": true,
        "sourceStartMs": 0,
        "sourceEndMs": SOURCE_DURATION_MS,
        "timelineOffsetMs": 0,
        "timelineCheck": {"method": "xcorr", "clipAssetIds": [1], "scores": [0.93]}
    });
    for (key, value) in extra.as_object().expect("덮을 값") {
        row[key] = value.clone();
    }
    row
}

fn media_options(input_path: PathBuf, dry_run: bool, publish: bool) -> MediaFileLoadOptions {
    MediaFileLoadOptions {
        input_path,
        dry_run,
        limit: None,
        run_id: None,
        publish,
        public_base_url: BASE.to_string(),
        max_file_size_bytes: DEFAULT_MAX_FILE_SIZE_BYTES,
        max_timeline_offset_ms: 50,
        allow_unwarmed: false,
    }
}

fn segment(
    source_id: u64,
    video: &str,
    piece_id: i32,
    part: Option<u64>,
    range: (u32, u32),
) -> Value {
    json!({
        "performanceSourceId": source_id,
        "videoId": video,
        "pieceId": piece_id,
        "piecePartId": part,
        "startMs": range.0,
        "endMs": range.1,
        "startMethod": if part.is_some() { "chapters" } else { "whole" },
        "endMethod": "onset",
        "attaccaIn": false,
        "confidence": "high",
        "evidence": [{"kind": "chapters", "atMs": range.0}]
    })
}

fn segment_options(input_path: PathBuf, dry_run: bool, publish: bool) -> SegmentLoadOptions {
    SegmentLoadOptions {
        input_path,
        dry_run,
        limit: None,
        run_id: None,
        publish,
    }
}

fn retire_options(input_path: PathBuf, dry_run: bool) -> RetirementOptions {
    RetirementOptions {
        input_path,
        dry_run,
        limit: None,
        run_id: None,
    }
}

async fn count(pool: &db::DbPool, sql: &str) -> i64 {
    sqlx::query_scalar::<_, i64>(sql)
        .fetch_one(pool)
        .await
        .unwrap_or_else(|error| panic!("{sql}: {error}"))
}

#[tokio::test]
#[ignore = "scripts/test_source_media_loaders.sh 에서 격리 MySQL 로 실행"]
async fn media_segments_and_retirement_are_atomic_and_idempotent() {
    let pool = db::connect_pool().await.expect("격리 테스트 DB 연결");
    let fixture = prepare(&pool).await;
    let source = fixture.sources[0];
    let video = VIDEOS[0];

    // ── 원본 파일 ──
    let sha_one = format!("{}{}", "1".repeat(12), "a".repeat(52));
    let ready = write_jsonl(
        "media-ready.jsonl",
        &[media_row(source, video, &sha_one, json!({}))],
    );
    let dry = MediaFileLoader::load(&pool, &media_options(ready.clone(), true, false))
        .await
        .expect("파일 dry-run");
    assert_eq!(dry.planned_mutations.inserted, 1);
    assert_eq!(count(&pool, "SELECT COUNT(*) FROM media_files").await, 0);
    let first = MediaFileLoader::load(&pool, &media_options(ready.clone(), false, false))
        .await
        .expect("파일 READY 적재");
    assert_eq!(first.mutations.total, 1);
    let again = MediaFileLoader::load(&pool, &media_options(ready.clone(), true, false))
        .await
        .expect("파일 두 번째 dry-run");
    assert_eq!(again.planned_mutations.total, 0);
    assert_eq!(again.unchanged, 1);
    assert_eq!(
        count(
            &pool,
            "SELECT COUNT(*) FROM media_files WHERE status = 'READY' AND is_current = FALSE"
        )
        .await,
        1
    );

    let unwarmed = MediaFileLoader::load(&pool, &media_options(ready.clone(), false, true))
        .await
        .expect_err("데우기 기록 없이 공개 거절");
    assert_eq!(unwarmed.code(), "NOT_WARMED");

    let warmed_row = media_row(
        source,
        video,
        &sha_one,
        json!({"warmedAt": "2026-12-04T03:00:00.123456Z", "timelineOffsetMs": -12}),
    );
    let publish = write_jsonl("media-publish.jsonl", std::slice::from_ref(&warmed_row));
    let published = MediaFileLoader::load(&pool, &media_options(publish.clone(), false, true))
        .await
        .expect("파일 공개");
    assert_eq!(published.mutations.published, 1);
    let stored = sqlx::query_as::<_, (String, bool, Option<i32>)>(
        "SELECT CAST(status AS CHAR), is_current, timeline_offset_ms FROM media_files",
    )
    .fetch_one(&pool)
    .await
    .expect("공개 상태");
    assert_eq!(stored, ("PUBLISHED".to_string(), true, Some(-12)));
    let publish_again = MediaFileLoader::load(&pool, &media_options(publish.clone(), true, true))
        .await
        .expect("공개 두 번째 dry-run");
    assert_eq!(publish_again.planned_mutations.total, 0);

    let mut drifted = warmed_row.clone();
    drifted["timelineOffsetMs"] = json!(80);
    let drifted_path = write_jsonl("media-drifted.jsonl", &[drifted]);
    let drifted_error =
        MediaFileLoader::load(&pool, &media_options(drifted_path.clone(), false, false))
            .await
            .expect_err("공개된 파일의 오프셋을 오차 밖으로 바꾸기 거절");
    assert_eq!(drifted_error.code(), "TIMELINE_OFFSET_EXCEEDED");
    fs::remove_file(drifted_path).expect("입력 삭제");

    let mut changed = warmed_row.clone();
    changed["fileSize"] = json!(1234);
    let conflict_path = write_jsonl("media-conflict.jsonl", &[changed]);
    let conflict = MediaFileLoader::load(&pool, &media_options(conflict_path.clone(), true, false))
        .await
        .expect_err("같은 키 다른 파일 거절");
    assert_eq!(conflict.code(), "MEDIA_FILE_CONFLICT");

    let sha_two = format!("{}{}", "2".repeat(12), "b".repeat(52));
    let replacement = write_jsonl(
        "media-replacement.jsonl",
        &[media_row(
            source,
            video,
            &sha_two,
            json!({"warmedAt": "2026-12-04T04:00:00Z"}),
        )],
    );
    let replaced = MediaFileLoader::load(&pool, &media_options(replacement.clone(), false, true))
        .await
        .expect("새 파일 공개");
    assert_eq!(replaced.mutations.demoted, 1);
    assert_eq!(
        count(
            &pool,
            "SELECT COUNT(*) FROM media_files WHERE is_current = TRUE"
        )
        .await,
        1
    );
    assert_eq!(
        count(
            &pool,
            "SELECT COUNT(*) FROM media_files WHERE status = 'RETIRED' AND retired_at IS NOT NULL"
        )
        .await,
        1
    );
    let republish_old = MediaFileLoader::load(&pool, &media_options(publish.clone(), true, true))
        .await
        .expect_err("내린 파일 다시 공개 거절");
    assert_eq!(republish_old.code(), "MEDIA_FILE_RETIRED");

    // ── 원본 구간 ──
    let segments = write_jsonl(
        "segments.jsonl",
        &[
            segment(source, video, fixture.piece_id, None, (0, 600_000)),
            segment(
                source,
                video,
                fixture.piece_id,
                Some(fixture.part_a),
                (0, 300_000),
            ),
            segment(
                source,
                video,
                fixture.piece_id,
                Some(fixture.part_b),
                (300_000, 600_000),
            ),
        ],
    );
    let loaded = SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), false, false))
        .await
        .expect("구간 적재");
    assert_eq!(loaded.mutations.inserted, 3);
    assert!(loaded
        .warnings
        .iter()
        .any(|warning| warning.code == "PARTS_WITHOUT_SECTOR"));
    let segments_again =
        SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), true, false))
            .await
            .expect("구간 두 번째 dry-run");
    assert_eq!(segments_again.planned_mutations.total, 0);
    let segments_published =
        SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), false, true))
            .await
            .expect("구간 공개");
    assert_eq!(segments_published.mutations.published, 3);
    let segments_published_again =
        SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), true, true))
            .await
            .expect("구간 공개 두 번째 dry-run");
    assert_eq!(segments_published_again.planned_mutations.total, 0);
    let draft_reload =
        SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), false, false))
            .await
            .expect("공개 줄을 DRAFT 로 내리지 않음");
    assert_eq!(draft_reload.mutations.total, 0);

    let (source_b, video_b) = (fixture.sources[1], VIDEOS[1]);
    let (source_c, video_c) = (fixture.sources[2], VIDEOS[2]);
    let piece = fixture.piece_id;
    let bad_inputs = [
        (
            "BAND_OUTSIDE_WORK",
            vec![segment(source_b, video_b, piece, None, (100_000, 600_000))],
        ),
        (
            "BAND_OUTSIDE_PART",
            vec![
                segment(source_c, video_c, piece, None, (0, 600_000)),
                segment(
                    source_c,
                    video_c,
                    piece,
                    Some(fixture.part_a),
                    (100_000, 300_000),
                ),
            ],
        ),
        (
            "PARTS_OVERLAP",
            vec![
                segment(source_c, video_c, piece, None, (0, 600_000)),
                segment(source_c, video_c, piece, Some(fixture.part_a), (0, 300_000)),
                segment(
                    source_c,
                    video_c,
                    piece,
                    Some(fixture.part_b),
                    (250_000, 600_000),
                ),
            ],
        ),
        (
            "PART_OUTSIDE_WORK",
            vec![
                segment(source_c, video_c, piece, None, (0, 500_000)),
                segment(
                    source_c,
                    video_c,
                    piece,
                    Some(fixture.part_b),
                    (300_000, 600_000),
                ),
            ],
        ),
        (
            "WORK_SEGMENT_MISSING",
            vec![segment(
                source_c,
                video_c,
                piece,
                Some(fixture.part_a),
                (0, 300_000),
            )],
        ),
        (
            "PART_NOT_TOP_LEVEL",
            vec![segment(
                source_c,
                video_c,
                piece,
                Some(fixture.child_part),
                (0, 300_000),
            )],
        ),
        (
            "SEGMENT_OUTSIDE_SOURCE",
            vec![segment(source_c, video_c, piece, None, (0, 700_000))],
        ),
        (
            "SOURCE_MISMATCH",
            vec![segment(source_c, video_b, piece, None, (0, 600_000))],
        ),
    ];
    for (code, rows) in bad_inputs {
        let path = write_jsonl("segments-bad.jsonl", &rows);
        let error = SourceSegmentLoader::load(&pool, &segment_options(path.clone(), false, false))
            .await
            .expect_err(code);
        assert_eq!(error.code(), code);
        fs::remove_file(path).expect("입력 삭제");
    }
    assert_eq!(
        count(&pool, "SELECT COUNT(*) FROM source_segments").await,
        3,
        "실패한 적재는 전체가 되돌려짐"
    );

    // 다악장 작품의 구간마다 원본 세트가 다르면 경고만 남긴다(전환 도중 섞일 수 있음)
    assert!(!segments_again
        .warnings
        .iter()
        .any(|warning| warning.code == "MIXED_SOURCE_SETS" || warning.code == "SOURCE_SET_SIZE"));
    let other_sector = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, piece_part_id, sector_name, editorial_status)
         VALUES (?, ?, '2악장 주제', 'EDITOR_REVIEWED')",
    )
    .bind(fixture.piece_id)
    .bind(fixture.part_b)
    .execute(&pool)
    .await
    .expect("2악장 구간")
    .last_insert_id();
    sqlx::query(
        "INSERT INTO performances (piece_id, sector_id, artist_id, video_id, performance_source_id,
                                   start_ms, end_ms, publish_status)
         VALUES (?, ?, 2, ?, ?, 310000, 370000, 'PUBLISHED')",
    )
    .bind(fixture.piece_id)
    .bind(other_sector)
    .bind(VIDEOS[1])
    .bind(fixture.sources[1])
    .execute(&pool)
    .await
    .expect("2악장 연주");
    let mixed = SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), true, false))
        .await
        .expect("섞인 원본 세트는 경고만");
    let codes = mixed
        .warnings
        .iter()
        .map(|warning| warning.code)
        .collect::<Vec<_>>();
    assert!(codes.contains(&"MIXED_SOURCE_SETS"), "{codes:?}");
    assert!(codes.contains(&"SOURCE_SET_SIZE"), "{codes:?}");
    assert!(!codes.contains(&"PARTS_WITHOUT_SECTOR"), "{codes:?}");
    assert_eq!(mixed.planned_mutations.total, 0);

    // ── 연주 퇴역 ──
    let [old, keep_b, keep_c] = [
        fixture.performances[0],
        fixture.performances[1],
        fixture.performances[2],
    ];
    let retire_old = |successor: Option<i32>| {
        json!({
            "performanceId": old,
            "sectorId": fixture.sector_id,
            "reason": "performer_swap",
            "supersededByPerformanceId": successor
        })
    };
    let below = write_jsonl("retire-below.jsonl", &[retire_old(Some(keep_b))]);
    for dry_run in [true, false] {
        let error = PerformanceRetirement::run(&pool, &retire_options(below.clone(), dry_run))
            .await
            .expect_err("주 연주자 2명이 되는 퇴역 거절");
        assert_eq!(error.code(), "SECTOR_BELOW_MINIMUM");
    }
    let untouched = sqlx::query_as::<_, (String, Option<String>)>(
        "SELECT CAST(performance.publish_status AS CHAR), CAST(note.editorial_status AS CHAR)
         FROM performances performance
         LEFT JOIN performance_listening_notes note ON note.performance_id = performance.id
         WHERE performance.id = ?",
    )
    .bind(old)
    .fetch_one(&pool)
    .await
    .expect("되돌림 확인");
    assert_eq!(
        untouched,
        ("PUBLISHED".to_string(), Some("PUBLISHED".to_string()))
    );

    let successor = add_performance(&pool, &fixture, 3).await;
    let retire = write_jsonl("retire.jsonl", &[retire_old(Some(successor))]);
    let retired = PerformanceRetirement::run(&pool, &retire_options(retire.clone(), false))
        .await
        .expect("퇴역");
    assert_eq!(retired.mutations.performances_retired, 1);
    assert_eq!(retired.mutations.notes_retired, 1);
    assert_eq!(retired.sectors[0].primary_artist_count, 3);
    let after = sqlx::query_as::<_, (String, Option<String>, Option<i32>, bool, String)>(
        "SELECT CAST(performance.publish_status AS CHAR), CAST(performance.retire_reason AS CHAR),
                performance.superseded_by_performance_id, performance.retired_at IS NOT NULL,
                CAST(note.editorial_status AS CHAR)
         FROM performances performance
         JOIN performance_listening_notes note ON note.performance_id = performance.id
         WHERE performance.id = ?",
    )
    .bind(old)
    .fetch_one(&pool)
    .await
    .expect("퇴역 상태");
    assert_eq!(
        after,
        (
            "RETIRED".to_string(),
            Some("performer_swap".to_string()),
            Some(successor),
            true,
            "RETIRED".to_string()
        )
    );
    assert_eq!(
        count(
            &pool,
            "SELECT COUNT(*) FROM clip_assets WHERE is_current = TRUE AND status = 'PUBLISHED'"
        )
        .await,
        4,
        "클립은 그대로 둠"
    );

    let cli = Command::new(env!("CARGO_BIN_EXE_retire_performances"))
        .args([
            "--manifest",
            retire.to_str().expect("UTF-8 경로"),
            "--dry-run",
        ])
        .output()
        .expect("퇴역 CLI");
    assert!(
        cli.status.success(),
        "{}",
        String::from_utf8_lossy(&cli.stderr)
    );
    let report: Value = serde_json::from_slice(&cli.stdout).expect("CLI 보고서");
    assert_eq!(report["plannedMutations"]["total"], 0);
    assert_eq!(report["unchanged"], 1);

    let mut changed_reason = retire_old(Some(successor));
    changed_reason["reason"] = json!("source_dead");
    let changed_path = write_jsonl("retire-changed.jsonl", &[changed_reason]);
    let changed = PerformanceRetirement::run(&pool, &retire_options(changed_path.clone(), true))
        .await
        .expect_err("다른 사유로 다시 퇴역 거절");
    assert_eq!(changed.code(), "RETIREMENT_CONFLICT");

    sqlx::query("UPDATE performances SET editor_locked = TRUE, origin = 'manual' WHERE id = ?")
        .bind(keep_b)
        .execute(&pool)
        .await
        .expect("수동 연주 fixture");
    let locked_row =
        json!({"performanceId": keep_b, "sectorId": fixture.sector_id, "reason": "source_dead"});
    let locked_path = write_jsonl("retire-locked.jsonl", std::slice::from_ref(&locked_row));
    let locked = PerformanceRetirement::run(&pool, &retire_options(locked_path.clone(), true))
        .await
        .expect_err("수동 연주 거절");
    assert_eq!(locked.code(), "EDITOR_LOCKED");
    let mut override_row = locked_row;
    override_row["overrideEditorLock"] = json!(true);
    let override_path = write_jsonl("retire-override.jsonl", &[override_row]);
    let cli_below = Command::new(env!("CARGO_BIN_EXE_retire_performances"))
        .args(["--manifest", override_path.to_str().expect("UTF-8 경로")])
        .output()
        .expect("퇴역 CLI");
    assert_eq!(cli_below.status.code(), Some(2));
    let error_report: Value = serde_json::from_slice(&cli_below.stderr).expect("CLI 오류 보고서");
    assert_eq!(error_report["error"]["code"], "SECTOR_BELOW_MINIMUM");
    assert_eq!(
        count(&pool, &format!("SELECT COUNT(*) FROM performances WHERE id IN ({keep_b}, {keep_c}) AND publish_status = 'PUBLISHED'")).await,
        2
    );

    // 다른 연주자를 먼저 발행하면 override 로 수동 연주를 내리고 보고서에 따로 적는다
    add_performance(&pool, &fixture, 4).await;
    let overridden =
        PerformanceRetirement::run(&pool, &retire_options(override_path.clone(), false))
            .await
            .expect("override 퇴역");
    assert_eq!(overridden.mutations.performances_retired, 1);
    assert_eq!(overridden.editor_lock_overrides, vec![keep_b]);
    assert_eq!(overridden.sectors[0].primary_artist_count, 3);

    for path in [
        ready,
        publish,
        conflict_path,
        replacement,
        segments,
        below,
        retire,
        changed_path,
        locked_path,
        override_path,
    ] {
        fs::remove_file(path).expect("입력 삭제");
    }
}
