use serde_json::{json, Value};
use std::{fs, path::PathBuf, process::Command, time::SystemTime};
use ClassicMap_back::{
    comparison_seed_loader::{
        ComparisonSeedLoadOptions, ComparisonSeedLoader, ComparisonSeedMutationCounts,
    },
    db,
};

const COMPOSER_AUTHORITY_ID: &str = "aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa";
const ARTIST_AUTHORITY_ID: &str = "bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb";
const COMPOSER_WIKIDATA_ID: &str = "Q900000001";
const ARTIST_WIKIDATA_ID: &str = "Q900000002";
const WORK_MBID: &str = "11111111-2222-4333-8444-555555555555";
const PART_WORK_MBID: &str = "66666666-7777-4888-8999-aaaaaaaaaaaa";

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

async fn prepare_authority_fixture(pool: &db::DbPool) -> (i32, i32, i32, i32) {
    let composer_id = sqlx::query_scalar::<_, i32>("SELECT id FROM composers ORDER BY id LIMIT 1")
        .fetch_one(pool)
        .await
        .expect("legacy composer fixture");
    let piece_id = sqlx::query_scalar::<_, i32>(
        "SELECT id FROM pieces WHERE composer_id = ? ORDER BY id LIMIT 1",
    )
    .bind(composer_id)
    .fetch_one(pool)
    .await
    .expect("legacy piece fixture");
    let artist_id = sqlx::query_scalar::<_, i32>("SELECT id FROM artists ORDER BY id LIMIT 1")
        .fetch_one(pool)
        .await
        .expect("legacy artist fixture");

    sqlx::query(
        "INSERT INTO authority_entities (
            id, entity_kind, editorial_status, origin, editor_locked
         ) VALUES (?, 'person', 'FACTS_VERIFIED', 'seed', FALSE),
                  (?, 'person', 'FACTS_VERIFIED', 'seed', FALSE)",
    )
    .bind(COMPOSER_AUTHORITY_ID)
    .bind(ARTIST_AUTHORITY_ID)
    .execute(pool)
    .await
    .expect("authority fixture");
    sqlx::query("UPDATE composers SET authority_entity_id = ? WHERE id = ?")
        .bind(COMPOSER_AUTHORITY_ID)
        .bind(composer_id)
        .execute(pool)
        .await
        .expect("composer authority 연결");
    sqlx::query("UPDATE artists SET authority_entity_id = ? WHERE id = ?")
        .bind(ARTIST_AUTHORITY_ID)
        .bind(artist_id)
        .execute(pool)
        .await
        .expect("artist authority 연결");
    sqlx::query(
        "INSERT INTO external_identifiers (
            authority_entity_id, namespace, external_id, verified_at
         ) VALUES (?, 'wikidata', ?, CURRENT_TIMESTAMP(6)),
                  (?, 'wikidata', ?, CURRENT_TIMESTAMP(6))",
    )
    .bind(COMPOSER_AUTHORITY_ID)
    .bind(COMPOSER_WIKIDATA_ID)
    .bind(ARTIST_AUTHORITY_ID)
    .bind(ARTIST_WIKIDATA_ID)
    .execute(pool)
    .await
    .expect("Wikidata identifier fixture");
    sqlx::query(
        "INSERT INTO piece_identifiers (
            piece_id, namespace, external_id, verified_at
         ) VALUES (?, 'musicbrainz_work', ?, CURRENT_TIMESTAMP(6))",
    )
    .bind(piece_id)
    .bind(WORK_MBID)
    .execute(pool)
    .await
    .expect("MusicBrainz work fixture");
    let sector = sqlx::query(
        "INSERT INTO performance_sectors (
            piece_id, sector_name, sector_key, sector_type, name_ko, name_en,
            target_min_ms, target_max_ms, editorial_status, origin, editor_locked
         ) VALUES (?, '통합 테스트 수동 전곡', 'whole-work', 'WHOLE_WORK',
                   '통합 테스트 수동 전곡', 'Integration fixture', 30000, 50000,
                   'PUBLISHED', 'manual', TRUE)",
    )
    .bind(piece_id)
    .execute(pool)
    .await
    .expect("manual sector fixture");
    let sector_id = i32::try_from(sector.last_insert_id()).expect("sector ID");
    (composer_id, piece_id, artist_id, sector_id)
}

fn candidate(video_id: &str, artist_wikidata_id: &str) -> Value {
    candidate_for_work(video_id, artist_wikidata_id, WORK_MBID, "whole-work")
}

fn candidate_for_work(
    video_id: &str,
    artist_wikidata_id: &str,
    work_mbid: &str,
    sector_key: &str,
) -> Value {
    let base = PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("seed_pipeline/curation/pilot-2026-08-05/candidates.jsonl");
    let mut row: Value = serde_json::from_str(
        fs::read_to_string(base)
            .expect("pilot fixture 읽기")
            .lines()
            .next()
            .expect("pilot 첫 행"),
    )
    .expect("pilot JSON");
    row["candidateKey"] = json!(format!("yt:{video_id}:0:40"));
    row["workCandidate"]["naturalKey"] = json!(format!("musicbrainz-work:{work_mbid}"));
    row["workCandidate"]["externalIdentifiers"][0]["value"] = json!(work_mbid);
    row["workCandidate"]["externalIdentifiers"][0]["sourceUrl"] =
        json!(format!("https://musicbrainz.org/work/{work_mbid}"));
    row["workCandidate"]["composer"]["externalIdentifiers"][0]["value"] =
        json!(COMPOSER_WIKIDATA_ID);
    row["workCandidate"]["composer"]["externalIdentifiers"][0]["sourceUrl"] = json!(format!(
        "https://www.wikidata.org/wiki/{COMPOSER_WIKIDATA_ID}"
    ));
    row["source"]["videoId"] = json!(video_id);
    row["source"]["originalUrl"] = json!(format!("https://www.youtube.com/watch?v={video_id}"));
    row["sectorCandidate"]["sectorKey"] = json!(sector_key);
    row["credits"][0]["entityCandidate"]["externalIdentifiers"][0]["value"] =
        json!(artist_wikidata_id);
    row["credits"][0]["entityCandidate"]["externalIdentifiers"][0]["sourceUrl"] = json!(format!(
        "https://www.wikidata.org/wiki/{artist_wikidata_id}"
    ));
    row
}

fn write_bundle(name: &str, rows: &[Value]) -> PathBuf {
    let path = unique_path(name);
    let contents = rows
        .iter()
        .map(Value::to_string)
        .collect::<Vec<_>>()
        .join("\n");
    fs::write(&path, format!("{contents}\n")).expect("bundle fixture 쓰기");
    path
}

fn options(bundle_path: PathBuf, run_id: &str, dry_run: bool) -> ComparisonSeedLoadOptions {
    ComparisonSeedLoadOptions {
        bundle_path,
        run_id: run_id.to_string(),
        dry_run,
        resume: false,
        limit: None,
        source_code_version: Some("integration-test".to_string()),
    }
}

fn resume_options(bundle_path: PathBuf, run_id: &str, dry_run: bool) -> ComparisonSeedLoadOptions {
    let mut value = options(bundle_path, run_id, dry_run);
    value.resume = true;
    value
}

#[tokio::test]
#[ignore = "scripts/test_comparison_candidate_loader.sh에서 격리 MySQL로 실행"]
async fn load_is_atomic_idempotent_and_rights_gated() {
    let pool = db::create_pool().await.expect("격리 테스트 DB 연결");
    let (_composer_id, piece_id, artist_id, sector_id) = prepare_authority_fixture(&pool).await;
    let part_id = sqlx::query(
        "INSERT INTO piece_parts (
            piece_id, part_key, sequence_number, name_ko, name_en,
            editorial_status, origin, editor_locked
         ) VALUES (?, ?, 1, '통합 테스트 악장', 'Integration movement',
                   'FACTS_VERIFIED', 'seed', FALSE)",
    )
    .bind(piece_id)
    .bind(format!("musicbrainz:{PART_WORK_MBID}"))
    .execute(&pool)
    .await
    .expect("MusicBrainz part fixture")
    .last_insert_id();
    let manual_sector_before = sqlx::query_as::<_, (String, String, bool)>(
        "SELECT sector_name, origin, editor_locked FROM performance_sectors WHERE id = ?",
    )
    .bind(sector_id)
    .fetch_one(&pool)
    .await
    .expect("manual sector snapshot");

    let dry_video = "dryvideo001";
    let dry_bundle = write_bundle(
        "comparison-dry.jsonl",
        &[candidate(dry_video, ARTIST_WIKIDATA_ID)],
    );
    let dry = ComparisonSeedLoader::load(
        &pool,
        &options(
            dry_bundle.clone(),
            "10000000-0000-4000-8000-000000000001",
            true,
        ),
    )
    .await
    .expect("dry-run");
    assert_eq!(dry.mutations, ComparisonSeedMutationCounts::default());
    assert_eq!(dry.planned_mutations.total, 5);
    let dry_persisted = sqlx::query_scalar::<_, i64>(
        "SELECT COUNT(*) FROM performance_sources WHERE provider_video_id = ?",
    )
    .bind(dry_video)
    .fetch_one(&pool)
    .await
    .expect("dry-run rollback 확인");
    assert_eq!(dry_persisted, 0);

    let video_id = "seedvideo01";
    let bundle = write_bundle(
        "comparison-valid.jsonl",
        &[candidate(video_id, ARTIST_WIKIDATA_ID)],
    );
    let first = ComparisonSeedLoader::load(
        &pool,
        &options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect("첫 적재");
    assert_eq!(first.mutations.total, 5);
    let first_mutations =
        sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM seed_mutations WHERE seed_run_id = ?")
            .bind("20000000-0000-4000-8000-000000000001")
            .fetch_one(&pool)
            .await
            .expect("첫 적재 mutation 확인");
    assert_eq!(first_mutations, 5);

    let states = sqlx::query_as::<_, (String, String, String, String, String, i32, i32)>(
        "SELECT
            CAST(candidate.candidate_status AS CHAR CHARACTER SET utf8mb4),
            CAST(performance.publish_status AS CHAR CHARACTER SET utf8mb4),
            CAST(job.status AS CHAR CHARACTER SET utf8mb4),
            CAST(source.rights_mode AS CHAR CHARACTER SET utf8mb4),
            CAST(credit.role_code AS CHAR CHARACTER SET utf8mb4),
            performance.piece_id,
            performance.artist_id
         FROM performance_candidates candidate
         JOIN performance_sources source ON source.id = candidate.performance_source_id
         JOIN performances performance
           ON performance.performance_source_id = source.id
          AND performance.start_ms = candidate.proposed_start_ms
          AND performance.end_ms = candidate.proposed_end_ms
         JOIN clip_jobs job ON job.performance_id = performance.id
         JOIN performance_credits credit
           ON credit.performance_source_id = source.id AND credit.is_primary = TRUE
         WHERE source.provider_video_id = ?",
    )
    .bind(video_id)
    .fetch_one(&pool)
    .await
    .expect("권리 gate 상태");
    assert_eq!(states.0, "REVIEW_REQUIRED");
    assert_eq!(states.1, "DRAFT");
    assert_eq!(states.2, "PENDING");
    assert_eq!(states.3, "unknown");
    assert_eq!(states.4, "soloist");
    assert_eq!(states.5, piece_id);
    assert_eq!(states.6, artist_id);
    let no_assets = sqlx::query_scalar::<_, i64>(
        "SELECT COUNT(*) FROM clip_assets asset
         JOIN performances performance ON performance.id = asset.performance_id
         JOIN performance_sources source ON source.id = performance.performance_source_id
         WHERE source.provider_video_id = ?",
    )
    .bind(video_id)
    .fetch_one(&pool)
    .await
    .expect("클립 미생성 확인");
    assert_eq!(no_assets, 0);

    let second = ComparisonSeedLoader::load(
        &pool,
        &resume_options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect("재실행");
    assert_eq!(second.mutations.total, 0);
    let second_mutations =
        sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM seed_mutations WHERE seed_run_id = ?")
            .bind("20000000-0000-4000-8000-000000000001")
            .fetch_one(&pool)
            .await
            .expect("재실행 mutation 확인");
    assert_eq!(second_mutations, first_mutations);

    let part_video = "partvid0001";
    let part_bundle = write_bundle(
        "comparison-part.jsonl",
        &[candidate_for_work(
            part_video,
            ARTIST_WIKIDATA_ID,
            PART_WORK_MBID,
            "first-movement",
        )],
    );
    let part_result = ComparisonSeedLoader::load(
        &pool,
        &options(
            part_bundle.clone(),
            "20000000-0000-4000-8000-000000000004",
            false,
        ),
    )
    .await
    .expect("악장 후보 적재");
    assert_eq!(part_result.mutations.total, 6);
    let part_scope = sqlx::query_as::<_, (i32, Option<u64>, i32)>(
        "SELECT sector.piece_id, sector.piece_part_id, performance.piece_id
         FROM performance_sectors sector
         JOIN performance_candidates candidate ON candidate.sector_id = sector.id
         JOIN performance_sources source ON source.id = candidate.performance_source_id
         JOIN performances performance
           ON performance.performance_source_id = source.id
          AND performance.start_ms = candidate.proposed_start_ms
          AND performance.end_ms = candidate.proposed_end_ms
         WHERE source.provider_video_id = ?",
    )
    .bind(part_video)
    .fetch_one(&pool)
    .await
    .expect("악장 범위 연결 확인");
    assert_eq!(part_scope, (piece_id, Some(part_id), piece_id));

    // 악장에 이어진 구간에 작품 단위 후보(같은 sectorKey)가 오면 기존 연결을 그대로 쓴다
    let work_level_bundle = write_bundle(
        "comparison-part-work-level.jsonl",
        &[candidate_for_work(
            "partvid0002",
            ARTIST_WIKIDATA_ID,
            WORK_MBID,
            "first-movement",
        )],
    );
    ComparisonSeedLoader::load(
        &pool,
        &options(
            work_level_bundle.clone(),
            "20000000-0000-4000-8000-000000000011",
            false,
        ),
    )
    .await
    .expect("이어진 구간에 작품 단위 후보 적재");
    let linked_sectors = sqlx::query_as::<_, (i64, Option<u64>)>(
        "SELECT COUNT(*), MAX(piece_part_id) FROM performance_sectors
         WHERE piece_id = ? AND sector_key = 'first-movement'",
    )
    .bind(piece_id)
    .fetch_one(&pool)
    .await
    .expect("이어진 구간 확인");
    assert_eq!(
        linked_sectors,
        (1, Some(part_id)),
        "구간을 새로 만들거나 연결을 지우지 않는다"
    );

    // 비어 있는 구간(whole-work)에 악장 후보가 오면 자동으로 잇지 않고 지금처럼 충돌이다
    let part_on_work_sector = write_bundle(
        "comparison-part-on-work-sector.jsonl",
        &[candidate_for_work(
            "partvid0003",
            ARTIST_WIKIDATA_ID,
            PART_WORK_MBID,
            "whole-work",
        )],
    );
    let conflict = ComparisonSeedLoader::load(
        &pool,
        &options(
            part_on_work_sector.clone(),
            "20000000-0000-4000-8000-000000000012",
            false,
        ),
    )
    .await
    .expect_err("비어 있는 구간에 악장 후보 거절");
    assert_eq!(conflict.code(), "SECTOR_PART_CONFLICT");
    let cli = Command::new(env!("CARGO_BIN_EXE_load_comparison_candidates"))
        .args([
            "--bundle",
            bundle.to_str().expect("bundle UTF-8 경로"),
            "--run-id",
            "20000000-0000-4000-8000-000000000001",
            "--resume",
        ])
        .output()
        .expect("comparison candidate CLI 실행");
    assert!(
        cli.status.success(),
        "CLI 실패: {}",
        String::from_utf8_lossy(&cli.stderr)
    );
    let cli_report: Value = serde_json::from_slice(&cli.stdout).expect("CLI JSON report");
    assert_eq!(cli_report["mutations"]["total"], 0);

    let duplicate = ComparisonSeedLoader::load(
        &pool,
        &options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("--resume 없는 기존 run-id 거절");
    assert_eq!(duplicate.code(), "DUPLICATE_RUN_ID");

    let changed_bundle = unique_path("comparison-changed-sha.jsonl");
    let original_bundle = fs::read_to_string(&bundle).expect("원본 bundle 읽기");
    fs::write(
        &changed_bundle,
        format!("{} \n", original_bundle.trim_end()),
    )
    .expect("SHA 변경 bundle 쓰기");
    let sha_conflict = ComparisonSeedLoader::load(
        &pool,
        &resume_options(
            changed_bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("다른 bundle SHA resume 거절");
    assert_eq!(sha_conflict.code(), "SEED_RUN_RESUME_CONFLICT");

    sqlx::query(
        "UPDATE seed_runs SET manifest = JSON_SET(manifest, '$.rowCount', 99) WHERE id = ?",
    )
    .bind("20000000-0000-4000-8000-000000000001")
    .execute(&pool)
    .await
    .expect("row count 계약 변조");
    let row_count_conflict = ComparisonSeedLoader::load(
        &pool,
        &resume_options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("다른 row count resume 거절");
    assert_eq!(row_count_conflict.code(), "SEED_RUN_RESUME_CONFLICT");
    sqlx::query("UPDATE seed_runs SET manifest = JSON_SET(manifest, '$.rowCount', 1) WHERE id = ?")
        .bind("20000000-0000-4000-8000-000000000001")
        .execute(&pool)
        .await
        .expect("row count 계약 복구");

    sqlx::query("UPDATE seed_runs SET run_kind = 'other' WHERE id = ?")
        .bind("20000000-0000-4000-8000-000000000001")
        .execute(&pool)
        .await
        .expect("run kind 계약 변조");
    let kind_conflict = ComparisonSeedLoader::load(
        &pool,
        &resume_options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("다른 run kind resume 거절");
    assert_eq!(kind_conflict.code(), "SEED_RUN_RESUME_CONFLICT");
    sqlx::query("UPDATE seed_runs SET run_kind = 'comparison_candidates' WHERE id = ?")
        .bind("20000000-0000-4000-8000-000000000001")
        .execute(&pool)
        .await
        .expect("run kind 계약 복구");

    sqlx::query("UPDATE seed_runs SET status = 'FAILED' WHERE id = ?")
        .bind("20000000-0000-4000-8000-000000000001")
        .execute(&pool)
        .await
        .expect("status 계약 변조");
    let status_conflict = ComparisonSeedLoader::load(
        &pool,
        &resume_options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("성공하지 않은 run resume 거절");
    assert_eq!(status_conflict.code(), "SEED_RUN_RESUME_CONFLICT");
    sqlx::query("UPDATE seed_runs SET status = 'SUCCEEDED' WHERE id = ?")
        .bind("20000000-0000-4000-8000-000000000001")
        .execute(&pool)
        .await
        .expect("status 계약 복구");

    let dry_run_conflict = ComparisonSeedLoader::load(
        &pool,
        &resume_options(bundle.clone(), "20000000-0000-4000-8000-000000000001", true),
    )
    .await
    .expect_err("다른 dry-run 계약 resume 거절");
    assert_eq!(dry_run_conflict.code(), "SEED_RUN_RESUME_CONFLICT");

    let atomic_video = "atomicvid01";
    let missing_video = "missingvid1";
    let atomic_bundle = write_bundle(
        "comparison-atomic.jsonl",
        &[
            candidate(atomic_video, ARTIST_WIKIDATA_ID),
            candidate(missing_video, "Q999999999"),
        ],
    );
    let error = ComparisonSeedLoader::load(
        &pool,
        &options(
            atomic_bundle.clone(),
            "30000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("미해소 artist 전체 rollback");
    assert_eq!(error.code(), "UNRESOLVED_ARTIST_IDENTIFIER");
    let atomic_sources = sqlx::query_scalar::<_, i64>(
        "SELECT COUNT(*) FROM performance_sources WHERE provider_video_id IN (?, ?)",
    )
    .bind(atomic_video)
    .bind(missing_video)
    .fetch_one(&pool)
    .await
    .expect("원자 rollback 확인");
    assert_eq!(atomic_sources, 0);
    let failure_audit = sqlx::query_as::<_, (String, i64, i64)>(
        "SELECT
            CAST(run.status AS CHAR CHARACTER SET utf8mb4),
            (SELECT COUNT(*) FROM seed_mutations mutation WHERE mutation.seed_run_id = run.id),
            (SELECT COUNT(*) FROM review_queue review WHERE review.seed_run_id = run.id)
         FROM seed_runs run WHERE run.id = ?",
    )
    .bind("30000000-0000-4000-8000-000000000001")
    .fetch_one(&pool)
    .await
    .expect("실패 audit 확인");
    assert_eq!(failure_audit.0, "FAILED");
    assert_eq!(failure_audit.1, 0);
    assert_eq!(failure_audit.2, 1);

    // 발행된 원본(licensed_self_hosted)을 크레딧까지 같으면 바꾸지 않고 다시 쓴다
    sqlx::query(
        "UPDATE performance_sources SET rights_mode = 'licensed_self_hosted'
         WHERE provider_video_id = ?",
    )
    .bind(part_video)
    .execute(&pool)
    .await
    .expect("발행된 원본 fixture");
    let source_before = sqlx::query_as::<_, (u64, String, i64)>(
        "SELECT source.id, CAST(source.updated_at AS CHAR),
                (SELECT COUNT(*) FROM performance_credits credit
                 WHERE credit.performance_source_id = source.id)
         FROM performance_sources source WHERE source.provider_video_id = ?",
    )
    .bind(part_video)
    .fetch_one(&pool)
    .await
    .expect("발행된 원본 스냅샷");
    let mut reuse_row = candidate(part_video, ARTIST_WIKIDATA_ID);
    // 같은 영상의 다른 범위(새 구간)다. candidateKey 는 영상·범위로 정해진다
    reuse_row["clip"]["endSeconds"] = json!(36);
    reuse_row["candidateKey"] = json!(format!("yt:{part_video}:0:36"));
    reuse_row["sectorCandidate"]["sectorKey"] = json!("reuse-whole-work");
    let reuse_bundle = write_bundle("comparison-reuse.jsonl", &[reuse_row.clone()]);
    let reuse = ComparisonSeedLoader::load(
        &pool,
        &options(
            reuse_bundle.clone(),
            "20000000-0000-4000-8000-000000000005",
            false,
        ),
    )
    .await
    .expect("발행된 원본 재사용");
    assert_eq!(reuse.mutations.performance_sources, 0);
    assert_eq!(reuse.mutations.performance_credits, 0);
    assert_eq!(reuse.mutations.performances, 1);
    let source_after = sqlx::query_as::<_, (u64, String, i64)>(
        "SELECT source.id, CAST(source.updated_at AS CHAR),
                (SELECT COUNT(*) FROM performance_credits credit
                 WHERE credit.performance_source_id = source.id)
         FROM performance_sources source WHERE source.provider_video_id = ?",
    )
    .bind(part_video)
    .fetch_one(&pool)
    .await
    .expect("발행된 원본 재확인");
    assert_eq!(source_after, source_before);
    let reuse_dry = ComparisonSeedLoader::load(
        &pool,
        &options(
            reuse_bundle.clone(),
            "20000000-0000-4000-8000-000000000006",
            true,
        ),
    )
    .await
    .expect("재사용 두 번째 dry-run");
    assert_eq!(reuse_dry.planned_mutations.total, 0);

    // 같은 구간에 그 원본의 연주가 이미 있으면 범위만 달라도 거부한다(같은 녹음이 두 번 들어감)
    let mut shifted_row = reuse_row.clone();
    shifted_row["clip"]["endSeconds"] = json!(38);
    shifted_row["candidateKey"] = json!(format!("yt:{part_video}:0:38"));
    let shifted_bundle = write_bundle("comparison-reuse-shifted.jsonl", &[shifted_row]);
    let shifted = ComparisonSeedLoader::load(
        &pool,
        &options(
            shifted_bundle.clone(),
            "20000000-0000-4000-8000-000000000009",
            true,
        ),
    )
    .await
    .expect_err("같은 구간 같은 원본 거부");
    assert_eq!(shifted.code(), "SOURCE_ALREADY_IN_SECTOR");
    fs::remove_file(shifted_bundle).expect("shifted bundle 삭제");

    // 크레딧이 다르면 발행된 원본을 다시 쓰지 않는다
    sqlx::query(
        "UPDATE performance_credits credit
         JOIN performance_sources source ON source.id = credit.performance_source_id
         SET credit.display_order = credit.display_order + 1
         WHERE source.provider_video_id = ?",
    )
    .bind(part_video)
    .execute(&pool)
    .await
    .expect("크레딧 변조");
    let mut conflict_row = reuse_row.clone();
    conflict_row["clip"]["endSeconds"] = json!(37);
    conflict_row["candidateKey"] = json!(format!("yt:{part_video}:0:37"));
    conflict_row["sectorCandidate"]["sectorKey"] = json!("reuse-conflict");
    let conflict_bundle = write_bundle("comparison-reuse-conflict.jsonl", &[conflict_row]);
    let credit_conflict = ComparisonSeedLoader::load(
        &pool,
        &options(
            conflict_bundle.clone(),
            "20000000-0000-4000-8000-000000000007",
            true,
        ),
    )
    .await
    .expect_err("크레딧이 다른 발행 원본 거절");
    assert_eq!(credit_conflict.code(), "SOURCE_STATE_CONFLICT");
    sqlx::query(
        "UPDATE performance_credits credit
         JOIN performance_sources source ON source.id = credit.performance_source_id
         SET credit.display_order = credit.display_order - 1
         WHERE source.provider_video_id = ?",
    )
    .bind(part_video)
    .execute(&pool)
    .await
    .expect("크레딧 복구");

    // youtube_embed_only 는 재사용하지 않는다
    sqlx::query(
        "UPDATE performance_sources SET rights_mode = 'youtube_embed_only'
         WHERE provider_video_id = ?",
    )
    .bind(part_video)
    .execute(&pool)
    .await
    .expect("embed 전용 fixture");
    let embed_conflict = ComparisonSeedLoader::load(
        &pool,
        &options(
            conflict_bundle.clone(),
            "20000000-0000-4000-8000-000000000008",
            true,
        ),
    )
    .await
    .expect_err("embed 전용 원본 거절");
    assert_eq!(embed_conflict.code(), "SOURCE_STATE_CONFLICT");

    let manual_sector_after = sqlx::query_as::<_, (String, String, bool)>(
        "SELECT sector_name, origin, editor_locked FROM performance_sectors WHERE id = ?",
    )
    .bind(sector_id)
    .fetch_one(&pool)
    .await
    .expect("manual sector 재확인");
    assert_eq!(manual_sector_after, manual_sector_before);

    sqlx::query(
        "DELETE job FROM clip_jobs job
         JOIN performances performance ON performance.id = job.performance_id
         JOIN performance_sources source ON source.id = performance.performance_source_id
         WHERE source.provider_video_id = ?",
    )
    .bind(video_id)
    .execute(&pool)
    .await
    .expect("resume drift fixture");
    let drift = ComparisonSeedLoader::load(
        &pool,
        &resume_options(
            bundle.clone(),
            "20000000-0000-4000-8000-000000000001",
            false,
        ),
    )
    .await
    .expect_err("성공 run의 mutation 필요 상태 거절");
    assert_eq!(drift.code(), "RESUME_MUTATION_DETECTED");
    let drift_was_not_applied = sqlx::query_scalar::<_, i64>(
        "SELECT COUNT(*) FROM clip_jobs job
         JOIN performances performance ON performance.id = job.performance_id
         JOIN performance_sources source ON source.id = performance.performance_source_id
         WHERE source.provider_video_id = ?",
    )
    .bind(video_id)
    .fetch_one(&pool)
    .await
    .expect("resume drift rollback 확인");
    assert_eq!(drift_was_not_applied, 0);

    fs::remove_file(dry_bundle).expect("dry bundle 삭제");
    fs::remove_file(bundle).expect("valid bundle 삭제");
    fs::remove_file(changed_bundle).expect("SHA 변경 bundle 삭제");
    fs::remove_file(part_bundle).expect("part bundle 삭제");
    fs::remove_file(atomic_bundle).expect("atomic bundle 삭제");
    fs::remove_file(reuse_bundle).expect("reuse bundle 삭제");
    fs::remove_file(conflict_bundle).expect("conflict bundle 삭제");
}
