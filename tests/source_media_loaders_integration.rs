//! `scripts/test_source_media_loaders.sh` 가 최소 표와 새 migration 을 올린 격리 MySQL 에서 돈다.

use serde_json::{json, Value};
use std::{fs, path::PathBuf, process::Command, time::SystemTime};
use ClassicMap_back::{
    db,
    listening_note_loader::{ListeningNoteLoadOptions, ListeningNoteLoader},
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
        "INSERT INTO performance_sectors (piece_id, piece_part_id, sector_key, sector_name, editorial_status)
         VALUES (?, ?, 'mvt-1-theme', '1악장 첫 주제', 'EDITOR_REVIEWED')",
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
        "INSERT INTO performance_listening_notes (performance_id, headline, note, evidence, editorial_status)
         VALUES (?, '처음부터 천둥처럼', '두세 문장.', JSON_ARRAY(), 'PUBLISHED')",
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
        allow_editor_lock_override: false,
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

    // 공개된 줄의 내용은 --publish 없이 바꾸지 않는다
    let moved = write_jsonl(
        "segments-moved.jsonl",
        &[segment(source, video, fixture.piece_id, None, (0, 599_000))],
    );
    let moved_error =
        SourceSegmentLoader::load(&pool, &segment_options(moved.clone(), true, false))
            .await
            .expect_err("공개 줄 내용 바꾸기 거절");
    assert_eq!(moved_error.code(), "PUBLISHED_SEGMENT_CONFLICT");
    fs::remove_file(moved).expect("입력 삭제");

    // 줄은 지금 공개된 파일(0~600430) 안에 들어야 한다. 끝 오차는 파일 적재기와 같다
    let past_file = write_jsonl(
        "segments-past-file.jsonl",
        &[segment(source, video, fixture.piece_id, None, (0, 600_500))],
    );
    let past_file_error =
        SourceSegmentLoader::load(&pool, &segment_options(past_file.clone(), true, true))
            .await
            .expect_err("파일 밖 줄 거절");
    assert_eq!(past_file_error.code(), "SEGMENT_OUTSIDE_FILE");
    fs::remove_file(past_file).expect("입력 삭제");

    // 파일을 공개할 때도 이미 있는 줄이 그 파일 안에 드는지 본다
    let sha_three = format!("{}{}", "3".repeat(12), "c".repeat(52));
    let short_file = write_jsonl(
        "media-short.jsonl",
        &[media_row(
            source,
            video,
            &sha_three,
            json!({"durationMs": 598_500, "warmedAt": "2026-12-04T05:00:00Z"}),
        )],
    );
    let short_error = MediaFileLoader::load(&pool, &media_options(short_file.clone(), true, true))
        .await
        .expect_err("줄보다 짧은 파일 공개 거절");
    assert_eq!(short_error.code(), "SEGMENT_OUTSIDE_FILE");
    fs::remove_file(short_file).expect("입력 삭제");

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

    // 악장 줄이 공개면 WORK 줄도 공개여야 한다
    let draft_c = write_jsonl(
        "segments-c.jsonl",
        &[
            segment(source_c, video_c, fixture.piece_id, None, (0, 600_000)),
            segment(
                source_c,
                video_c,
                fixture.piece_id,
                Some(fixture.part_a),
                (0, 300_000),
            ),
        ],
    );
    SourceSegmentLoader::load(&pool, &segment_options(draft_c.clone(), false, false))
        .await
        .expect("원본 C 초안 적재");
    let part_only = write_jsonl(
        "segments-c-part.jsonl",
        &[segment(
            source_c,
            video_c,
            fixture.piece_id,
            Some(fixture.part_a),
            (0, 300_000),
        )],
    );
    let part_only_error =
        SourceSegmentLoader::load(&pool, &segment_options(part_only.clone(), true, true))
            .await
            .expect_err("WORK 없이 악장 공개 거절");
    assert_eq!(part_only_error.code(), "PUBLISHED_PART_WITHOUT_WORK");
    fs::remove_file(draft_c).expect("입력 삭제");
    fs::remove_file(part_only).expect("입력 삭제");

    // 구간이 하위 파트에 걸려 있으면 최상위 악장(1악장 0~300000)으로 올라가 띠를 본다
    let child_sector = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, piece_part_id, sector_name, editorial_status)
         VALUES (?, ?, '1악장 하위 대목', 'EDITOR_REVIEWED')",
    )
    .bind(fixture.piece_id)
    .bind(fixture.child_part)
    .execute(&pool)
    .await
    .expect("하위 파트 구간")
    .last_insert_id();
    let child_performance = sqlx::query(
        "INSERT INTO performances (piece_id, sector_id, artist_id, video_id, performance_source_id,
                                   start_ms, end_ms, publish_status)
         VALUES (?, ?, 1, ?, ?, 310000, 370000, 'PUBLISHED')",
    )
    .bind(fixture.piece_id)
    .bind(child_sector)
    .bind(VIDEOS[0])
    .bind(source)
    .execute(&pool)
    .await
    .expect("하위 파트 연주")
    .last_insert_id();
    let child_error =
        SourceSegmentLoader::load(&pool, &segment_options(segments.clone(), true, true))
            .await
            .expect_err("하위 파트 구간 띠가 최상위 악장 밖");
    assert_eq!(child_error.code(), "BAND_OUTSIDE_PART");
    sqlx::query("UPDATE performances SET publish_status = 'DRAFT' WHERE id = ?")
        .bind(child_performance)
        .execute(&pool)
        .await
        .expect("하위 파트 연주 내림");

    // ── 원본 좌표 들을 곳 ──
    // 띠(10000~70000) 밖이어도 WORK(0~600000) 안이면 받고, 원본 밖이면 그 줄을 건너뛴다
    let note_line = |label_at: Vec<Value>| {
        json!({
            "kind": "performance",
            "pieceId": fixture.piece_id,
            "sectorKey": "mvt-1-theme",
            "videoId": VIDEOS[0],
            "headline": "처음부터 천둥처럼",
            "note": "두세 문장.",
            "moments": label_at,
            "evidence": [{"kind": "listening", "status": "done"}],
            "status": "PUBLISHED"
        })
    };
    let note_options = |input_path: PathBuf| ListeningNoteLoadOptions {
        input_path,
        dry_run: false,
        limit: None,
        run_id: None,
    };
    let at_notes = write_jsonl(
        "notes-at.jsonl",
        &[note_line(vec![
            json!({"offsetMs": 1000, "label": "띠 안(오프셋)"}),
            json!({"atMs": 400000, "label": "띠 밖, 작품 안"}),
        ])],
    );
    let at_report = ListeningNoteLoader::load(&pool, &note_options(at_notes.clone()))
        .await
        .expect("원본 좌표 노트 적재");
    assert!(at_report.skipped.is_empty(), "{:?}", at_report.skipped);
    assert_eq!(
        at_report.hidden_file_moments, 0,
        "WORK 와 파일이 공개된 원본은 숨김 없음"
    );
    let stored_moments = sqlx::query_scalar::<_, String>(
        "SELECT CAST(moments AS CHAR) FROM performance_listening_notes WHERE performance_id = ?",
    )
    .bind(fixture.performances[0])
    .fetch_one(&pool)
    .await
    .expect("저장된 들을 곳");
    let stored_moments: Value = serde_json::from_str(&stored_moments).expect("들을 곳 JSON");
    assert_eq!(stored_moments[0]["atMs"], 11000);
    assert_eq!(stored_moments[1]["atMs"], 400000);
    let again = ListeningNoteLoader::load(&pool, &note_options(at_notes.clone()))
        .await
        .expect("다시 적재");
    assert_eq!(again.mutations.total, 0, "같은 입력은 바뀌는 것 없음");
    fs::remove_file(at_notes).expect("입력 삭제");

    let outside_notes = write_jsonl(
        "notes-outside.jsonl",
        &[note_line(vec![json!({"atMs": 700000, "label": "원본 밖"})])],
    );
    let outside_report = ListeningNoteLoader::load(&pool, &note_options(outside_notes.clone()))
        .await
        .expect("원본 밖 들을 곳은 건너뜀");
    assert_eq!(outside_report.skipped[0].reason, "MOMENT_OUTSIDE_WORK");
    fs::remove_file(outside_notes).expect("입력 삭제");

    // 원본 C 는 WORK 가 DRAFT 다. 띠 밖 atMs 는 저장하되 숨김으로 센다
    let mut draft_line = note_line(vec![json!({"atMs": 400000, "label": "띠 밖, 공개 전"})]);
    draft_line["videoId"] = json!(VIDEOS[2]);
    let draft_notes = write_jsonl("notes-draft-work.jsonl", &[draft_line]);
    let draft_report = ListeningNoteLoader::load(&pool, &note_options(draft_notes.clone()))
        .await
        .expect("공개 전 WORK 노트 적재");
    assert!(
        draft_report.skipped.is_empty(),
        "{:?}",
        draft_report.skipped
    );
    assert_eq!(draft_report.mutations.notes_inserted, 1);
    assert_eq!(draft_report.hidden_file_moments, 1);

    // WORK 줄이 없으면 띠 밖 atMs 는 WORK_SEGMENT_MISSING 으로 건너뛴다
    sqlx::query(
        "UPDATE source_segments SET editorial_status = 'RETIRED'
         WHERE performance_source_id = ? AND piece_part_id IS NULL",
    )
    .bind(fixture.sources[2])
    .execute(&pool)
    .await
    .expect("원본 C WORK 내림");
    let missing_report = ListeningNoteLoader::load(&pool, &note_options(draft_notes.clone()))
        .await
        .expect("WORK 없는 노트는 건너뜀");
    assert_eq!(missing_report.skipped[0].reason, "WORK_SEGMENT_MISSING");
    sqlx::query(
        "UPDATE source_segments SET editorial_status = 'DRAFT'
         WHERE performance_source_id = ? AND piece_part_id IS NULL",
    )
    .bind(fixture.sources[2])
    .execute(&pool)
    .await
    .expect("원본 C WORK 되돌림");
    fs::remove_file(draft_notes).expect("입력 삭제");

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

    // 이미 같은 값으로 퇴역한 줄은 후임이 그 뒤에 바뀌어도 다시 보지 않는다
    sqlx::query("UPDATE performances SET publish_status = 'DRAFT' WHERE id = ?")
        .bind(successor)
        .execute(&pool)
        .await
        .expect("후임 내림");
    let after_successor_change =
        PerformanceRetirement::run(&pool, &retire_options(retire.clone(), true))
            .await
            .expect("후임이 바뀌어도 같은 퇴역은 그대로");
    assert_eq!(after_successor_change.planned_mutations.total, 0);
    sqlx::query("UPDATE performances SET publish_status = 'PUBLISHED' WHERE id = ?")
        .bind(successor)
        .execute(&pool)
        .await
        .expect("후임 되살림");

    // 퇴역한 연주의 노트를 다시 넣어도 RETIRED 로 둔다
    let notes = write_jsonl(
        "notes.jsonl",
        &[json!({
            "kind": "performance",
            "pieceId": fixture.piece_id,
            "sectorKey": "mvt-1-theme",
            "videoId": VIDEOS[0],
            "headline": "처음부터 천둥처럼",
            "note": "고친 두세 문장.",
            "moments": [{"offsetMs": 1000, "label": "시작"}],
            "evidence": [{"kind": "listening", "status": "done"}],
            "status": "PUBLISHED"
        })],
    );
    ListeningNoteLoader::load(
        &pool,
        &ListeningNoteLoadOptions {
            input_path: notes.clone(),
            dry_run: false,
            limit: None,
            run_id: None,
        },
    )
    .await
    .expect("노트 다시 적재");
    let note_status = sqlx::query_scalar::<_, String>(
        "SELECT CAST(editorial_status AS CHAR) FROM performance_listening_notes WHERE performance_id = ?",
    )
    .bind(old)
    .fetch_one(&pool)
    .await
    .expect("노트 상태");
    assert_eq!(note_status, "RETIRED");
    fs::remove_file(notes).expect("입력 삭제");

    // 원래 공개가 아니던 구간(초안)의 연주는 주 연주자 수와 상관없이 내릴 수 있다(죽은 원본)
    let hidden_sector = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, piece_part_id, sector_name, editorial_status)
         VALUES (?, ?, '2악장 초안 구간', 'DISCOVERED')",
    )
    .bind(fixture.piece_id)
    .bind(fixture.part_b)
    .execute(&pool)
    .await
    .expect("초안 구간")
    .last_insert_id();
    let hidden_performance = sqlx::query(
        "INSERT INTO performances (piece_id, sector_id, artist_id, video_id, performance_source_id,
                                   start_ms, end_ms, publish_status)
         VALUES (?, ?, 3, ?, ?, 320000, 380000, 'PUBLISHED')",
    )
    .bind(fixture.piece_id)
    .bind(hidden_sector)
    .bind(VIDEOS[2])
    .bind(fixture.sources[2])
    .execute(&pool)
    .await
    .expect("초안 구간 연주")
    .last_insert_id();
    let dead = write_jsonl(
        "retire-dead.jsonl",
        &[
            json!({"performanceId": hidden_performance, "sectorId": hidden_sector, "reason": "source_dead"}),
        ],
    );
    let dead_report = PerformanceRetirement::run(&pool, &retire_options(dead.clone(), false))
        .await
        .expect("초안 구간 연주 퇴역");
    assert_eq!(dead_report.mutations.performances_retired, 1);
    assert_eq!(dead_report.sectors[0].primary_artist_count_before, 0);
    fs::remove_file(dead).expect("입력 삭제");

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
    // 줄 표시만으로는 부족하다. CLI 플래그도 있어야 한다
    let row_only = PerformanceRetirement::run(&pool, &retire_options(override_path.clone(), true))
        .await
        .expect_err("플래그 없는 override 거절");
    assert_eq!(row_only.code(), "EDITOR_LOCKED");
    let cli_below = Command::new(env!("CARGO_BIN_EXE_retire_performances"))
        .args([
            "--manifest",
            override_path.to_str().expect("UTF-8 경로"),
            "--allow-editor-lock-override",
        ])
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
    let mut allowed = retire_options(override_path.clone(), false);
    allowed.allow_editor_lock_override = true;
    let overridden = PerformanceRetirement::run(&pool, &allowed)
        .await
        .expect("override 퇴역");
    assert_eq!(overridden.mutations.performances_retired, 1);
    assert_eq!(overridden.editor_lock_overrides, vec![keep_b]);
    assert_eq!(overridden.sectors[0].primary_artist_count_before, 4);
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
