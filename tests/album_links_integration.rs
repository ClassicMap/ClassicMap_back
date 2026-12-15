//! `scripts/test_album_links.sh` 가 최소 표와 새 migration(202612151001)을 올린 격리 MySQL 에서 돈다.

use serde_json::{json, Value};
use std::{
    fs,
    path::{Path, PathBuf},
    time::SystemTime,
};
use ClassicMap_back::{
    album_link::{
        catalog::{sha256_hex, CatalogManifest},
        model::ApproveAlbumLink,
        repository::AlbumLinkRepository,
    },
    album_link_loader::{
        manifest_path, AlbumLinkLoadError, AlbumLinkLoadOptions, AlbumLinkLoadReport,
        AlbumLinkLoader,
    },
    db::{self, DbPool},
};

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

fn write_lines(name: &str, rows: &[Value]) -> PathBuf {
    let path = unique_path(name);
    let text = rows
        .iter()
        .map(Value::to_string)
        .collect::<Vec<_>>()
        .join("\n");
    fs::write(&path, format!("{text}\n")).expect("입력 쓰기");
    path
}

fn album_json(id: &str, title: &str, tracks: &[(&str, u16, u32)]) -> Value {
    json!({
        "appleAlbumId": id,
        "storefront": "us",
        "fetchedAt": "2026-12-15T00:00:00Z",
        "found": true,
        "album": {"id": id, "type": "albums", "attributes": {
            "name": title, "releaseDate": "1999-03-01", "recordLabel": "RCA", "trackCount": tracks.len(),
            "artwork": {"url": "https://img.test/{w}x{h}bb.jpg", "width": 600, "height": 600},
            "url": format!("https://music.apple.com/us/album/x/{id}")}},
        "tracks": tracks.iter().map(|(track, number, ms)| json!({
            "id": track, "type": "songs",
            "attributes": {"name": format!("Track {number}"), "trackNumber": number, "discNumber": 1,
                           "durationInMillis": ms, "isrc": format!("USRC1990{:04}", number)}
        })).collect::<Vec<_>>()
    })
}

/// 스냅숏과 manifest 를 쓴다
fn write_catalog(albums: &[Value]) -> PathBuf {
    let path = write_lines("album-catalog", albums);
    let bytes = fs::read(&path).expect("스냅숏");
    let manifest = CatalogManifest {
        file: "catalog.jsonl".to_string(),
        sha256: sha256_hex(&bytes),
        album_count: albums.len(),
        found_count: albums.len(),
        storefront: "us".to_string(),
        run_id: None,
        created_at: "2026-12-15T00:00:00Z".to_string(),
    };
    fs::write(
        manifest_path(&path),
        serde_json::to_string(&manifest).expect("manifest"),
    )
    .expect("manifest 쓰기");
    path
}

async fn load(
    pool: &DbPool,
    input: &Path,
    catalog: Option<&PathBuf>,
    dry_run: bool,
) -> Result<AlbumLinkLoadReport, AlbumLinkLoadError> {
    AlbumLinkLoader::load(
        pool,
        &AlbumLinkLoadOptions {
            input_path: input.to_path_buf(),
            catalog_path: catalog.cloned(),
            dry_run,
            limit: None,
            run_id: Some("album-links-test".to_string()),
        },
    )
    .await
}

async fn exec(pool: &DbPool, sql: &str) -> u64 {
    sqlx::query(sql)
        .execute(pool)
        .await
        .unwrap_or_else(|error| panic!("{sql}: {error}"))
        .last_insert_id()
}

struct Fixture {
    piece_id: i32,
    /// v1: DB 에 같은 애플 앨범이 두 줄(100). 두 번째 줄에만 연주자 1 이 참여자
    dup_first: i32,
    dup_second: i32,
    sources: [u64; 4],
}

/// 공개 섹터는 주 연주자 3명 이상이어야 하므로 연주 4개를 둔다
async fn seed(pool: &DbPool) -> Fixture {
    exec(pool, "INSERT INTO composers (name) VALUES ('쇼팽')").await;
    let piece_id = exec(
        pool,
        "INSERT INTO pieces (composer_id, title) VALUES (1, '발라드 1번')",
    )
    .await as i32;
    for name in ["키신", "폴리니", "루빈스타인", "지메르만"] {
        exec(
            pool,
            &format!("INSERT INTO artists (name) VALUES ('{name}')"),
        )
        .await;
    }
    let sector = exec(
        pool,
        &format!("INSERT INTO performance_sectors (piece_id, sector_name, editorial_status) VALUES ({piece_id}, '도입', 'EDITOR_REVIEWED')"),
    )
    .await;
    let mut sources = [0u64; 4];
    for (index, video) in ["vid-a", "vid-b", "vid-c", "vid-d"].iter().enumerate() {
        let artist = index + 1;
        let source = exec(
            pool,
            &format!("INSERT INTO performance_sources (provider, provider_video_id, availability_status) VALUES ('youtube', '{video}', 'AVAILABLE')"),
        )
        .await;
        sources[index] = source;
        exec(pool, &format!("INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary) VALUES ({source}, {artist}, 'soloist', TRUE)")).await;
        let performance = exec(
            pool,
            &format!("INSERT INTO performances (piece_id, sector_id, artist_id, performance_source_id, start_ms, end_ms) VALUES ({piece_id}, {sector}, {artist}, {source}, 1500, 60000)"),
        )
        .await;
        exec(pool, &format!("INSERT INTO clip_assets (performance_id, status, public_url, is_current) VALUES ({performance}, 'READY', 'https://clip.test/{performance}.mp4', TRUE)")).await;
    }
    // 같은 애플 앨범(100)이 연주자별 동기화로 두 줄. 연주자 1(키신)은 두 번째 줄에만 있다
    let dup_first = exec(pool, "INSERT INTO recordings (artist_id, title, year, apple_music_id) VALUES (2, 'Chopin: Ballades', '1999', '100')").await as i32;
    let dup_second = exec(pool, "INSERT INTO recordings (artist_id, title, year, apple_music_id, apple_music_url) VALUES (1, 'Chopin: Ballades', '1999', '100', 'https://music.apple.com/us/album/x/100')").await as i32;
    exec(pool, &format!("INSERT INTO recording_contributors (recording_id, artist_id, role_code, is_primary) VALUES ({dup_first}, 2, 'primary_performer', TRUE), ({dup_second}, 1, 'primary_performer', TRUE)")).await;
    Fixture {
        piece_id,
        dup_first,
        dup_second,
        sources,
    }
}

fn link(video: &str, source: u64, album: &str, track: Option<&str>, proposal: &str) -> Value {
    json!({
        "videoId": video, "performanceSourceId": source, "appleAlbumId": album,
        "appleTrackId": track, "proposal": proposal, "matchMethod": "topic_edition_track",
        "evidence": {"why": format!("{video} 근거")}
    })
}

async fn link_state(
    pool: &DbPool,
    source: u64,
    album: &str,
) -> (String, Option<i32>, Option<u64>, bool) {
    sqlx::query_as::<_, (String, Option<i32>, Option<u64>, bool)>(
        "SELECT CAST(link_status AS CHAR CHARACTER SET utf8mb4), recording_id, track_id, is_primary
         FROM performance_source_album_links WHERE performance_source_id = ? AND apple_album_id = ?",
    )
    .bind(source)
    .bind(album)
    .fetch_one(pool)
    .await
    .expect("연결 줄")
}

#[tokio::test]
#[ignore]
async fn album_links_load_publish_review_and_promote() {
    let pool = db::connect_pool().await.expect("테스트 DB");
    let fixture = seed(&pool).await;
    let [a, b, c, d] = fixture.sources;

    let input = write_lines(
        "album-links",
        &[
            // DB 중복 줄 앨범, 트랙은 스냅숏으로 채움
            link("vid-a", a, "100", Some("11"), "PUBLISH"),
            // DB 에 없는 앨범 → 스냅숏으로 새로 넣음, 트랙 없는 앨범 단위 연결
            link("vid-b", b, "200", None, "PUBLISH"),
            // 검수 대기 → 앨범을 넣지 않음
            link("vid-c", c, "300", Some("31"), "REVIEW"),
            // 스냅숏에 없는 새 앨범 → APPROVED 로 기다림
            link("vid-d", d, "400", Some("41"), "PUBLISH"),
        ],
    );
    let catalog = write_catalog(&[
        album_json(
            "100",
            "Chopin: Ballades",
            &[("11", 1, 589_000), ("12", 2, 455_000)],
        ),
        album_json("200", "Ballades & Scherzi", &[("21", 1, 540_000)]),
        album_json("300", "Other edition", &[("31", 1, 600_000)]),
    ]);

    // 1) dry-run 은 계획만 세고 쓰지 않는다
    let dry = load(&pool, &input, Some(&catalog), true)
        .await
        .expect("dry-run");
    assert_eq!(dry.mutations.total, 0);
    assert_eq!(dry.planned_mutations.links_inserted, 4);
    assert_eq!(dry.planned_mutations.recordings_inserted, 1);
    let count: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM performance_source_album_links WHERE performance_source_id IN (?, ?, ?, ?)",
    )
    .bind(a)
    .bind(b)
    .bind(c)
    .bind(d)
    .fetch_one(&pool)
        .await
        .expect("개수");
    assert_eq!(count, 0);

    // 2) 적재
    let report = load(&pool, &input, Some(&catalog), false)
        .await
        .expect("적재");
    assert_eq!(report.statuses.published, 2);
    assert_eq!(report.statuses.approved, 1);
    assert_eq!(report.statuses.review_required, 1);
    assert_eq!(report.planned_mutations.tracks_inserted, 3);
    assert!(report
        .notes
        .iter()
        .any(|note| note.video_id == "vid-d" && note.code == "ALBUM_NOT_IN_CATALOG"));

    // 중복 줄 중 연주자가 든 두 번째 줄로 걸린다
    let (status, recording, track, primary) = link_state(&pool, a, "100").await;
    assert_eq!(status, "PUBLISHED");
    assert_eq!(recording, Some(fixture.dup_second));
    assert!(track.is_some() && primary);
    // 새 앨범은 넣고 연주자 2 를 첫 참여자로
    let (status, recording_b, track_b, _) = link_state(&pool, b, "200").await;
    assert_eq!(status, "PUBLISHED");
    assert!(recording_b.is_some() && track_b.is_none());
    let performer: i32 = sqlx::query_scalar(
        "SELECT artist_id FROM recording_contributors WHERE recording_id = ? AND is_primary = TRUE",
    )
    .bind(recording_b)
    .fetch_one(&pool)
    .await
    .expect("참여자");
    assert_eq!(performer, 2);
    // 검수 대기는 앨범을 넣지 않는다
    let (status, recording_c, _, primary_c) = link_state(&pool, c, "300").await;
    assert_eq!(status, "REVIEW_REQUIRED");
    assert!(recording_c.is_none() && !primary_c);
    let (status, _, _, _) = link_state(&pool, d, "400").await;
    assert_eq!(status, "APPROVED");

    // 3) 두 번째 dry-run 은 바뀌는 것이 없다
    let again = load(&pool, &input, Some(&catalog), true)
        .await
        .expect("두 번째 dry-run");
    assert_eq!(
        again.planned_mutations.total, 0,
        "{:?}",
        again.planned_mutations
    );
    assert_eq!(again.unchanged, 4);

    // 4) 공개 GET: 곡 화면
    let piece_links = AlbumLinkRepository::find_piece_links(&pool, fixture.piece_id)
        .await
        .expect("곡 연결");
    assert_eq!(piece_links.len(), 2);
    let first = piece_links
        .iter()
        .find(|item| item.video_id == "vid-a")
        .expect("vid-a");
    assert_eq!(first.album.recording_id, fixture.dup_second);
    let track = first.track.as_ref().expect("트랙");
    assert_eq!(track.track_number, 1);
    assert_eq!(
        track.apple_music_url.as_deref(),
        Some("https://music.apple.com/us/album/x/100?i=11")
    );
    let second = piece_links
        .iter()
        .find(|item| item.video_id == "vid-b")
        .expect("vid-b");
    assert!(second.track.is_none());

    // 앨범 화면: 중복 첫 줄로 들어와도 같은 영상이 보인다
    let videos = AlbumLinkRepository::find_recording_videos(&pool, fixture.dup_first)
        .await
        .expect("앨범 영상");
    assert_eq!(videos.len(), 1);
    assert_eq!(videos[0].track_number, Some(1));
    assert_eq!(videos[0].performances[0].video_id, "vid-a");
    assert_eq!(videos[0].performances[0].start_time, 1);
    assert_eq!(videos[0].performances[0].end_time, 60);
    assert_eq!(videos[0].performances[0].artist_id, Some(1));

    // 영상이 내려가면 공개 응답에서 빠진다
    exec(
        &pool,
        &format!("UPDATE performance_sources SET availability_status = 'REMOVED' WHERE id = {b}"),
    )
    .await;
    let piece_links = AlbumLinkRepository::find_piece_links(&pool, fixture.piece_id)
        .await
        .expect("곡 연결");
    assert_eq!(piece_links.len(), 1);
    exec(
        &pool,
        &format!("UPDATE performance_sources SET availability_status = 'AVAILABLE' WHERE id = {b}"),
    )
    .await;

    // 이어 붙인 원본 안의 구간도 그 구간이 든 YouTube 영상의 연결을 따른다. 시각은 영상 안 시각이다
    let sector: i32 = sqlx::query_scalar("SELECT id FROM performance_sectors LIMIT 1")
        .fetch_one(&pool)
        .await
        .expect("섹터");
    let assembled = exec(
        &pool,
        "INSERT INTO performance_sources (provider, provider_video_id, availability_status) VALUES ('classicmap_assembled', 'asm-1', 'AVAILABLE')",
    )
    .await;
    exec(&pool, &format!("INSERT INTO assembled_source_items (assembled_source_id, item_order, provider, provider_video_id, track_start_ms, track_end_ms, assembled_start_ms, assembled_end_ms) VALUES ({assembled}, 1, 'youtube', 'vid-c', 0, 90000, 0, 90000), ({assembled}, 2, 'youtube', 'vid-a', 100000, 300000, 90000, 290000)")).await;
    exec(&pool, &format!("INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary) VALUES ({assembled}, 1, 'soloist', TRUE)")).await;
    let assembled_performance = exec(
        &pool,
        &format!("INSERT INTO performances (piece_id, sector_id, artist_id, performance_source_id, start_ms, end_ms) VALUES ({}, {sector}, 1, {assembled}, 130000, 160500)", fixture.piece_id),
    )
    .await;
    exec(&pool, &format!("INSERT INTO clip_assets (performance_id, status, public_url, is_current) VALUES ({assembled_performance}, 'READY', 'https://clip.test/asm.mp4', TRUE)")).await;
    let piece_links = AlbumLinkRepository::find_piece_links(&pool, fixture.piece_id)
        .await
        .expect("곡 연결");
    let from_assembled = piece_links
        .iter()
        .find(|item| item.performance_id == assembled_performance as i32)
        .expect("이어 붙인 원본 구간");
    assert_eq!(from_assembled.video_id, "vid-a");
    assert_eq!(from_assembled.album.recording_id, fixture.dup_second);
    let videos = AlbumLinkRepository::find_recording_videos(&pool, fixture.dup_second)
        .await
        .expect("앨범 영상");
    let assembled_video = videos[0]
        .performances
        .iter()
        .find(|item| item.performance_id == assembled_performance as i32)
        .expect("앨범 화면의 이어 붙인 원본 구간");
    assert_eq!(assembled_video.video_id, "vid-a");
    assert_eq!(assembled_video.start_time, 140);
    assert_eq!(assembled_video.end_time, 171);

    // 5) 검수: 대기 목록
    let page = AlbumLinkRepository::find_admin_page(&pool, "REVIEW_REQUIRED", None, 50)
        .await
        .expect("검수 목록");
    assert_eq!(page.items.len(), 1);
    assert_eq!(page.items[0].video_id, "vid-c");
    assert_eq!(page.items[0].evidence["why"], "vid-c 근거");
    let review_id = page.items[0].id;
    assert!(
        AlbumLinkRepository::find_admin_page(&pool, "NOPE", None, 50)
            .await
            .is_err()
    );

    // 승인: 앨범(300)이 DB 에 없어 APPROVED 로 기다린다
    let approved = AlbumLinkRepository::approve(&pool, review_id, &ApproveAlbumLink::default())
        .await
        .expect("승인");
    assert_eq!(approved.status, "APPROVED");

    // 거절한 줄은 적재기가 다시 바꾸지 않는다
    let rejected_id: u64 = sqlx::query_scalar(
        "SELECT id FROM performance_source_album_links WHERE performance_source_id = ? AND apple_album_id = '400'",
    )
    .bind(d)
    .fetch_one(&pool)
    .await
    .expect("400 줄");
    let rejected = AlbumLinkRepository::reject(&pool, rejected_id, "같은 녹음이 아님")
        .await
        .expect("거절");
    assert_eq!(rejected.status, "REJECTED");
    assert!(AlbumLinkRepository::reject(&pool, rejected_id, "  ")
        .await
        .is_err());

    // 6) 다시 적재: 승인 줄은 스냅숏으로 앨범을 넣고 공개, 거절 줄은 그대로
    let report = load(&pool, &input, Some(&catalog), false)
        .await
        .expect("다시 적재");
    assert_eq!(report.statuses.kept_reviewed, 2);
    assert_eq!(report.planned_mutations.recordings_inserted, 1);
    let (status, recording_c, track_c, primary_c) = link_state(&pool, c, "300").await;
    assert_eq!(status, "PUBLISHED");
    assert!(recording_c.is_some() && track_c.is_some() && primary_c);
    let (status, _, _, _) = link_state(&pool, d, "400").await;
    assert_eq!(status, "REJECTED");
    let again = load(&pool, &input, Some(&catalog), true)
        .await
        .expect("세 번째 dry-run");
    assert_eq!(
        again.planned_mutations.total, 0,
        "{:?}",
        again.planned_mutations
    );

    // 다른 판으로 승인하면 그 판 줄이 대표가 되고 원래 줄은 거절로 남는다
    let current: u64 = sqlx::query_scalar(
        "SELECT id FROM performance_source_album_links WHERE performance_source_id = ? AND apple_album_id = '200'",
    )
    .bind(b)
    .fetch_one(&pool)
    .await
    .expect("200 줄");
    let moved = AlbumLinkRepository::approve(
        &pool,
        current,
        &ApproveAlbumLink {
            recording_id: Some(fixture.dup_second),
            note: Some("원래 판으로".to_string()),
            ..ApproveAlbumLink::default()
        },
    )
    .await
    .expect("다른 판 승인");
    assert_eq!(moved.status, "PUBLISHED");
    assert_eq!(moved.apple_album_id, "100");
    assert!(moved.is_primary);
    let (status, _, _, primary) = link_state(&pool, b, "200").await;
    assert_eq!(status, "REJECTED");
    assert!(!primary);
    // 연주자 2 가 앨범 100 의 두 번째 줄 참여자로 더해졌다
    let contributor: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM recording_contributors WHERE recording_id = ? AND artist_id = 2",
    )
    .bind(fixture.dup_second)
    .fetch_one(&pool)
    .await
    .expect("참여자");
    assert_eq!(contributor, 1);
}

#[tokio::test]
#[ignore]
async fn album_links_approved_line_is_published_when_snapshot_arrives() {
    let pool = db::connect_pool().await.expect("테스트 DB");
    let artist = exec(&pool, "INSERT INTO artists (name) VALUES ('기다림')").await;
    let source = exec(
        &pool,
        "INSERT INTO performance_sources (provider, provider_video_id) VALUES ('youtube', 'vid-wait')",
    )
    .await;
    exec(&pool, &format!("INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary) VALUES ({source}, {artist}, 'soloist', TRUE)")).await;
    let input = write_lines(
        "album-links-wait",
        &[link("vid-wait", source, "950", Some("951"), "PUBLISH")],
    );

    // 스냅숏 없이 넣으면 앨범을 기다린다
    let report = load(&pool, &input, None, false)
        .await
        .expect("스냅숏 없이 적재");
    assert_eq!(report.statuses.approved, 1);
    let (status, recording, _, primary) = link_state(&pool, source, "950").await;
    assert_eq!(status, "APPROVED");
    assert!(recording.is_none() && !primary);

    // 스냅숏이 오면 같은 입력으로 다시 넣어 공개한다
    let catalog = write_catalog(&[album_json("950", "Waiting", &[("951", 1, 300_000)])]);
    let report = load(&pool, &input, Some(&catalog), false)
        .await
        .expect("스냅숏으로 적재");
    assert_eq!(report.statuses.published, 1);
    let (status, recording, track, primary) = link_state(&pool, source, "950").await;
    assert_eq!(status, "PUBLISHED");
    assert!(recording.is_some() && track.is_some() && primary);
    let again = load(&pool, &input, Some(&catalog), true)
        .await
        .expect("다시 dry-run");
    assert_eq!(
        again.planned_mutations.total, 0,
        "{:?}",
        again.planned_mutations
    );
}

#[tokio::test]
#[ignore]
async fn album_links_reject_bad_inputs() {
    let pool = db::connect_pool().await.expect("테스트 DB");
    let source = exec(
        &pool,
        "INSERT INTO performance_sources (provider, provider_video_id) VALUES ('youtube', 'vid-bad')",
    )
    .await;

    // 영상 id 가 다르면 입력 오류
    let input = write_lines(
        "album-links-bad",
        &[link("vid-other", source, "900", None, "PUBLISH")],
    );
    let error = load(&pool, &input, None, true)
        .await
        .expect_err("영상 어긋남");
    assert_eq!(error.code(), "SOURCE_MISMATCH");

    // manifest 와 다른 스냅숏은 읽지 않는다
    let input = write_lines(
        "album-links-ok",
        &[link("vid-bad", source, "900", None, "PUBLISH")],
    );
    let catalog = write_catalog(&[album_json("900", "x", &[])]);
    fs::write(&catalog, "{}\n").expect("스냅숏 바꿈");
    let error = load(&pool, &input, Some(&catalog), true)
        .await
        .expect_err("manifest");
    assert_eq!(error.code(), "CATALOG_MANIFEST_MISMATCH");

    // 매처가 고른 앨범 줄이 그 애플 앨범 줄이 아니면 입력 오류
    let artist = exec(&pool, "INSERT INTO artists (name) VALUES ('x')").await;
    exec(
        &pool,
        &format!("INSERT INTO recordings (artist_id, title, year, apple_music_id) VALUES ({artist}, 'x', '2000', '901')"),
    )
    .await;
    let mut line = link("vid-bad", source, "901", None, "PUBLISH");
    line["recordingId"] = json!(999_999);
    let input = write_lines("album-links-hint", &[line]);
    let error = load(&pool, &input, None, true)
        .await
        .expect_err("앨범 줄 어긋남");
    assert_eq!(error.code(), "RECORDING_MISMATCH");
}
