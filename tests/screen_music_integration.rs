use std::{fs, path::Path};
use ClassicMap_back::{
    db,
    screen::repository::ScreenRepository,
    screen_music_loader::{ScreenMusicLoadOptions, ScreenMusicLoader},
    search::SearchText,
};

const SLUG: &str = "screen-music-integration";
const SECTOR_KEY: &str = "screen-music-integration-sector";

fn line(piece_id: i32, composer_id: i32, status: &str, note: &str) -> String {
    format!(
        r#"{{"slug":"{SLUG}","kind":"SERIES","titleKo":"오징어 게임 통합","titleOriginal":"Squid Integration","releaseYear":2021,"countryCode":"KR","creditLine":"테스트","displayOrder":1,"status":"{status}","identifiers":{{"tmdb_tv":"999999001"}},"cues":[{{"key":"first","order":1,"episode":"S1E1","composerId":{composer_id},"composerName":"작곡가","pieceId":{piece_id},"workTitle":"테스트 곡","part":"3악장","sectorKey":"{SECTOR_KEY}","usage":"SOURCE","arranged":false,"sceneNote":"{note}","spoiler":false,"officialClip":{{"videoId":"dQw4w9WgXcQ","startSec":0,"channel":"공식","title":"장면","thumbJpg":"hqdefault","sceneFrame":"2"}},"evidence":[{{"grade":"1","kind":"ost","url":"https://example.com/ost","note":"OST"}}],"status":"{status}"}},{{"key":"second","order":2,"composerName":"없는 작곡가","workTitle":"카탈로그 밖 곡","usage":"SCORE","arranged":true,"spoiler":true,"evidence":[{{"grade":"2","kind":"article","url":"https://a.example.com/1","note":"기사"}},{{"grade":"2","kind":"article","url":"https://b.example.org/2","note":"기사"}}],"status":"{status}"}}]}}"#
    )
}

fn options(path: &Path, dry_run: bool) -> ScreenMusicLoadOptions {
    ScreenMusicLoadOptions {
        input_path: path.to_path_buf(),
        dry_run,
        limit: Some(10),
        run_id: Some("screen-music-integration".to_string()),
    }
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_screen_music.sh"]
async fn screen_music_loads_idempotently_and_is_served() {
    let pool = db::connect_pool().await.expect("DB 연결");
    sqlx::query("DELETE FROM screen_titles WHERE slug = ?")
        .bind(SLUG)
        .execute(&pool)
        .await
        .expect("이전 작품 정리");

    let (piece_id, composer_id): (i32, i32) =
        sqlx::query_as("SELECT id, composer_id FROM pieces ORDER BY id LIMIT 1")
            .fetch_one(&pool)
            .await
            .expect("작품");
    sqlx::query("DELETE FROM performance_sectors WHERE sector_key = ?")
        .bind(SECTOR_KEY)
        .execute(&pool)
        .await
        .expect("이전 구간 정리");
    sqlx::query(
        "INSERT INTO performance_sectors (piece_id, sector_name, sector_key) VALUES (?, '테스트 구간', ?)",
    )
    .bind(piece_id)
    .bind(SECTOR_KEY)
    .execute(&pool)
    .await
    .expect("구간");

    let path = std::env::temp_dir().join(format!("screen-music-{}.jsonl", std::process::id()));
    fs::write(
        &path,
        line(
            piece_id,
            composer_id,
            "PUBLISHED",
            "숙소에 기상 음악으로 틀어요.",
        ),
    )
    .expect("입력");

    let dry = ScreenMusicLoader::load(&pool, &options(&path, true))
        .await
        .expect("dry-run");
    assert_eq!(dry.planned_mutations.titles_inserted, 1);
    assert_eq!(dry.planned_mutations.cues_inserted, 2);
    assert_eq!(dry.mutations.total, 0);
    assert!(dry.skipped.is_empty(), "{:?}", dry.skipped);

    let applied = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("적재");
    assert_eq!(applied.mutations.cues_inserted, 2);
    let again = ScreenMusicLoader::load(&pool, &options(&path, true))
        .await
        .expect("두 번째 dry-run");
    assert_eq!(
        again.planned_mutations.total, 0,
        "{:?}",
        again.planned_mutations
    );
    assert_eq!(again.unchanged_cues, 2);

    // 연주가 붙기 전에는 같은 대목이라도 비교로 들을 수 없다
    let title_id: i32 = sqlx::query_scalar("SELECT id FROM screen_titles WHERE slug = ?")
        .bind(SLUG)
        .fetch_one(&pool)
        .await
        .expect("작품 id");
    // TMDB 포스터를 받기 전에는 어디에도 보이지 않는다(데이터는 남는다)
    assert!(ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("포스터 없는 작품 조회")
        .is_none());
    assert!(ScreenRepository::list_works(&pool, None, Some(50))
        .await
        .expect("포스터 없는 곡 목록")
        .items
        .iter()
        .all(|work| work.titles.iter().all(|title| title.title_id != title_id)));
    assert!(ScreenRepository::find_piece_cues(&pool, piece_id)
        .await
        .expect("포스터 없는 띠")
        .is_empty());
    // refresh_screen_images 가 포스터를 받은 것처럼 적는다
    sqlx::query("UPDATE screen_titles SET poster_path = '/poster.jpg' WHERE id = ?")
        .bind(title_id)
        .execute(&pool)
        .await
        .expect("포스터 경로");

    let detail = ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("작품 조회")
        .expect("공개 작품");
    assert_eq!(detail.cues.len(), 2);
    assert_eq!(detail.title.poster_path.as_deref(), Some("/poster.jpg"));
    assert_eq!(detail.cues[0].episode_label.as_deref(), Some("S1E1"));
    // 장면을 모르는 곡은 곡만 공개하고, 응답의 sceneNote 는 null 이다
    assert_eq!(
        detail.cues[0].scene_note.as_deref(),
        Some("숙소에 기상 음악으로 틀어요.")
    );
    assert_eq!(detail.cues[1].scene_note, None);
    let second = serde_json::to_value(&detail.cues[1]).expect("직렬화");
    assert!(second["sceneNote"].is_null(), "{second}");
    assert!(second["sceneNoteEn"].is_null(), "{second}");
    assert_eq!(detail.title.cover_video_id.as_deref(), Some("dQw4w9WgXcQ"));
    assert_eq!(detail.title.cover_channel.as_deref(), Some("공식"));
    assert_eq!(detail.title.cover_thumb_jpg.as_deref(), Some("hqdefault"));
    assert_eq!(detail.title.cover_thumb_webp, None);
    assert_eq!(
        detail.cues[0]
            .official_clip
            .as_ref()
            .and_then(|clip| clip.thumb_jpg.as_deref()),
        Some("hqdefault")
    );
    assert_eq!(
        detail.cues[0]
            .official_clip
            .as_ref()
            .and_then(|clip| clip.scene_frame.as_deref()),
        Some("2")
    );
    assert_ne!(detail.cues[0].listen.kind, "sector");

    // 곡으로 찾기: 카탈로그 작품과 카탈로그 밖 곡이 각각 한 줄씩, 이 작품이 붙어 나온다
    let works = ScreenRepository::list_works(&pool, None, Some(50))
        .await
        .expect("곡 목록");
    let piece_work = works
        .items
        .iter()
        .find(|work| work.piece_id == Some(piece_id))
        .expect("카탈로그 곡");
    assert!(piece_work
        .titles
        .iter()
        .any(|title| title.title_id == title_id));
    assert!(works
        .items
        .iter()
        .any(|work| work.piece_id.is_none() && work.work_title == "카탈로그 밖 곡"));

    // 서로 다른 주 연주자 셋의 공개 연주가 붙으면 그 구간으로 바로 듣는다
    let sector_id: i32 =
        sqlx::query_scalar("SELECT id FROM performance_sectors WHERE sector_key = ?")
            .bind(SECTOR_KEY)
            .fetch_one(&pool)
            .await
            .expect("구간 id");
    for artist in 1..=3_i64 {
        let source = 9_000_000 + artist;
        let performance = sqlx::query(
            "INSERT INTO performances (sector_id, piece_id, performance_source_id, start_ms, end_ms, publish_status)
             VALUES (?, ?, ?, 0, 60000, 'PUBLISHED')",
        )
        .bind(sector_id)
        .bind(piece_id)
        .bind(source)
        .execute(&pool)
        .await
        .expect("연주")
        .last_insert_id();
        sqlx::query(
            "INSERT INTO clip_assets (performance_id, is_current, status, public_url)
             VALUES (?, TRUE, 'READY', 'https://clips.example.com/a.mp4')",
        )
        .bind(performance)
        .execute(&pool)
        .await
        .expect("클립");
        sqlx::query(
            "INSERT INTO performance_credits (performance_source_id, artist_id, is_primary) VALUES (?, ?, TRUE)",
        )
        .bind(source)
        .bind(artist)
        .execute(&pool)
        .await
        .expect("크레딧");
    }
    let detail = ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("작품 조회")
        .expect("공개 작품");
    assert_eq!(detail.cues[0].listen.kind, "sector");
    assert_eq!(detail.cues[0].listen.ready_performance_count, Some(3));
    let featured = ScreenRepository::find_featured_cues(&pool, Some(5))
        .await
        .expect("바로 듣기");
    assert!(featured
        .iter()
        .any(|cue| cue.sector_id == sector_id && cue.title_id == title_id));
    assert_eq!(detail.cues[1].listen.kind, "none");
    assert!(detail.cues[1].spoiler);
    assert_eq!(detail.cues[1].evidence.len(), 2);

    let search = ScreenRepository::search_titles(
        &pool,
        &SearchText::parse(Some("오징어게임")).expect("검색어"),
        None,
        None,
        None,
    )
    .await
    .expect("검색");
    assert!(search.items.iter().any(|item| item.id == title_id));
    let by_work = ScreenRepository::search_titles(
        &pool,
        &SearchText::parse(Some("카탈로그 밖")).expect("검색어"),
        None,
        None,
        None,
    )
    .await
    .expect("곡 이름 검색");
    assert!(by_work.items.iter().any(|item| item.id == title_id));
    let other_kind = ScreenRepository::search_titles(
        &pool,
        &SearchText::parse(Some("오징어게임")).expect("검색어"),
        Some("MOVIE"),
        None,
        None,
    )
    .await
    .expect("종류 검색");
    assert!(other_kind.items.iter().all(|item| item.id != title_id));

    let piece_cues = ScreenRepository::find_piece_cues(&pool, piece_id)
        .await
        .expect("곡 쪽 띠");
    assert!(piece_cues.iter().any(|cue| cue.title_id == title_id));

    // 스틸은 후보 안에서만 고르고, 적재기를 다시 돌려도 남는다
    let cue_id = detail.cues[0].id;
    assert_eq!(
        ScreenRepository::set_cue_still(&pool, cue_id, Some("/nope.jpg"))
            .await
            .expect("스틸"),
        Some(false)
    );
    sqlx::query("UPDATE screen_titles SET still_paths = JSON_ARRAY('/a.jpg') WHERE id = ?")
        .bind(title_id)
        .execute(&pool)
        .await
        .expect("후보");
    assert_eq!(
        ScreenRepository::set_cue_still(&pool, cue_id, Some("/a.jpg"))
            .await
            .expect("스틸"),
        Some(true)
    );
    fs::write(
        &path,
        line(
            piece_id,
            composer_id,
            "PUBLISHED",
            "숙소에 아침마다 틀어요.",
        ),
    )
    .expect("입력");
    let changed = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("고친 적재");
    assert_eq!(changed.mutations.cues_updated, 1);
    let still: Option<String> =
        sqlx::query_scalar("SELECT still_path FROM screen_music_cues WHERE id = ?")
            .bind(cue_id)
            .fetch_one(&pool)
            .await
            .expect("스틸 조회");
    assert_eq!(still.as_deref(), Some("/a.jpg"));

    // 작품에 정한 예고편이 큐 클립보다 먼저다. 작품 정보 줄 영어(creditLineEn)도 같이 쓴다
    let covered_line = |credit_en: &str| {
        line(piece_id, composer_id, "PUBLISHED", "숙소에 아침마다 틀어요.").replacen(
            r#""displayOrder":1,"#,
            &format!(
                r#"{credit_en}"coverClip":{{"videoId":"aaaaaaaaaaa","startSec":0,"channel":"예고편 채널","title":"예고편"}},"posterUrl":"https://file.koreafilm.or.kr/thm/02/00/02/08/tn_DPK006270.JPG","posterCredit":"KMDb","displayOrder":1,"#
            ),
            1,
        )
    };
    fs::write(&path, covered_line(r#""creditLineEn":"Test credit","#)).expect("입력");
    let covered = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("예고편 적재");
    assert_eq!(covered.mutations.titles_updated, 1);
    let again = ScreenMusicLoader::load(&pool, &options(&path, true))
        .await
        .expect("예고편 dry-run");
    assert_eq!(again.planned_mutations.total, 0);
    let detail = ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("조회")
        .expect("공개");
    assert_eq!(detail.title.cover_video_id.as_deref(), Some("aaaaaaaaaaa"));
    assert_eq!(detail.title.cover_channel.as_deref(), Some("예고편 채널"));
    // 예고편에 화질을 안 적었으면 큐 클립의 화질을 섞어 쓰지 않는다
    assert_eq!(detail.title.cover_thumb_jpg, None);
    assert_eq!(
        detail.title.poster_url.as_deref(),
        Some("https://file.koreafilm.or.kr/thm/02/00/02/08/tn_DPK006270.JPG")
    );
    assert_eq!(detail.title.poster_credit.as_deref(), Some("KMDb"));
    assert_eq!(detail.title.credit_line.as_deref(), Some("테스트"));
    assert_eq!(detail.title.credit_line_en.as_deref(), Some("Test credit"));

    // 기록에 영어가 없으면 표의 영어를 그대로 두고 바뀐 것으로 치지 않는다
    fs::write(&path, covered_line("")).expect("영어 뺀 입력");
    let kept = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("영어 뺀 적재");
    assert_eq!(kept.mutations.total, 0, "{:?}", kept.mutations);
    let detail = ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("조회")
        .expect("공개");
    assert_eq!(detail.title.credit_line_en.as_deref(), Some("Test credit"));

    // 초안으로 돌리면 화면에서 빠진다
    fs::write(
        &path,
        line(piece_id, composer_id, "DRAFT", "숙소에 아침마다 틀어요."),
    )
    .expect("입력");
    ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("초안 적재");
    assert!(ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("조회")
        .is_none());

    sqlx::query("DELETE FROM screen_titles WHERE slug = ?")
        .bind(SLUG)
        .execute(&pool)
        .await
        .expect("정리");
    for cleanup in [
        "DELETE FROM clip_assets WHERE performance_id IN (SELECT id FROM performances WHERE performance_source_id BETWEEN 9000001 AND 9000003)",
        "DELETE FROM performances WHERE performance_source_id BETWEEN 9000001 AND 9000003",
        "DELETE FROM performance_credits WHERE performance_source_id BETWEEN 9000001 AND 9000003",
    ] {
        sqlx::query(cleanup).execute(&pool).await.expect("연주 정리");
    }
    sqlx::query("DELETE FROM performance_sectors WHERE sector_key = ?")
        .bind(SECTOR_KEY)
        .execute(&pool)
        .await
        .expect("구간 정리");
    let _ = fs::remove_file(&path);
}

const USED_SLUG: &str = "screen-music-used-recording";
const USED_SECTOR_KEY: &str = "screen-music-used-sector";

fn used_cue(key: &str, order: u16, piece_id: i32, composer_id: i32, recording: &str) -> String {
    format!(
        r#"{{"key":"{key}","order":{order},"composerId":{composer_id},"composerName":"작곡가","pieceId":{piece_id},"workTitle":"테스트 곡","sectorKey":"{USED_SECTOR_KEY}","arranged":false,"spoiler":false,"evidence":[{{"grade":"1","kind":"ost","url":"https://example.com/ost","note":"OST"}}],"usedRecording":{recording},"status":"PUBLISHED"}}"#
    )
}

fn recording(artist_id: i32, source: Option<&str>) -> String {
    let source = source
        .map(|video| format!(r#","source":{{"provider":"youtube","videoId":"{video}"}}"#))
        .unwrap_or_default();
    format!(
        r#"{{"performers":[{{"name":"지휘자","nameEn":"Conductor","role":"conductor","artistId":{artist_id}}},{{"name":"악단","nameEn":"Orchestra","role":"orchestra"}}],"album":{{"title":"OST","year":1984,"label":"Fantasy"}},"track":"1-6","basis":"ost"{source}}}"#
    )
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_screen_music.sh"]
async fn used_recording_links_only_the_same_public_source() {
    let pool = db::connect_pool().await.expect("DB 연결");
    sqlx::query("DELETE FROM screen_titles WHERE slug = ?")
        .bind(USED_SLUG)
        .execute(&pool)
        .await
        .expect("이전 작품 정리");
    let (piece_id, composer_id): (i32, i32) =
        sqlx::query_as("SELECT id, composer_id FROM pieces ORDER BY id LIMIT 1")
            .fetch_one(&pool)
            .await
            .expect("작품");
    let sector_id = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, sector_name, sector_key) VALUES (?, '쓰인 녹음 구간', ?)",
    )
    .bind(piece_id)
    .bind(USED_SECTOR_KEY)
    .execute(&pool)
    .await
    .expect("구간")
    .last_insert_id() as i32;
    let artist_id = sqlx::query("INSERT INTO artists (name) VALUES ('지휘자')")
        .execute(&pool)
        .await
        .expect("연주자")
        .last_insert_id() as i32;

    // 공개 구간(주 연주자 셋)의 연주 셋과, 연주가 하나도 없는 영상 하나
    let mut performance_ids = Vec::new();
    for index in 1..=4_u64 {
        let source_id = sqlx::query(
            "INSERT INTO performance_sources (provider, provider_video_id) VALUES ('youtube', ?)",
        )
        .bind(format!("usedrec000{index}"))
        .execute(&pool)
        .await
        .expect("영상")
        .last_insert_id();
        if index == 4 {
            continue;
        }
        let performance_id = sqlx::query(
            "INSERT INTO performances (sector_id, piece_id, performance_source_id, start_ms, end_ms, publish_status)
             VALUES (?, ?, ?, 0, 60000, 'PUBLISHED')",
        )
        .bind(sector_id)
        .bind(piece_id)
        .bind(source_id)
        .execute(&pool)
        .await
        .expect("연주")
        .last_insert_id() as i32;
        sqlx::query(
            "INSERT INTO clip_assets (performance_id, is_current, status, public_url)
             VALUES (?, TRUE, 'READY', 'https://clips.example.com/a.mp4')",
        )
        .bind(performance_id)
        .execute(&pool)
        .await
        .expect("클립");
        sqlx::query(
            "INSERT INTO performance_credits (performance_source_id, artist_id, is_primary) VALUES (?, ?, TRUE)",
        )
        .bind(source_id)
        .bind(8_000_000 + index as i64)
        .execute(&pool)
        .await
        .expect("크레딧");
        performance_ids.push((source_id, performance_id));
    }

    let cues = [
        used_cue(
            "same",
            1,
            piece_id,
            composer_id,
            &recording(artist_id, Some("usedrec0001")),
        ),
        used_cue(
            "text-only",
            2,
            piece_id,
            composer_id,
            &recording(artist_id, None),
        ),
        used_cue(
            "unknown-video",
            3,
            piece_id,
            composer_id,
            &recording(artist_id, Some("nope0000000")),
        ),
        used_cue(
            "other-piece",
            4,
            piece_id,
            composer_id,
            &recording(artist_id, Some("usedrec0004")),
        ),
        used_cue(
            "unknown-artist",
            5,
            piece_id,
            composer_id,
            &recording(i32::MAX, None),
        ),
    ];
    let line = format!(
        r#"{{"slug":"{USED_SLUG}","kind":"MOVIE","titleKo":"쓰인 녹음 통합","releaseYear":1984,"displayOrder":2,"status":"PUBLISHED","identifiers":{{"tmdb_movie":"999999002"}},"cues":[{}]}}"#,
        cues.join(",")
    );
    let path = std::env::temp_dir().join(format!("screen-used-{}.jsonl", std::process::id()));
    fs::write(&path, &line).expect("입력");

    let applied = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("적재");
    assert_eq!(applied.mutations.cues_inserted, 2);
    let mut reasons = applied
        .skipped
        .iter()
        .map(|skip| (skip.key.as_str(), skip.reason))
        .collect::<Vec<_>>();
    reasons.sort();
    assert_eq!(
        reasons,
        vec![
            ("other-piece", "USED_SOURCE_PIECE_MISMATCH"),
            ("unknown-artist", "ARTIST_NOT_FOUND"),
            ("unknown-video", "USED_SOURCE_NOT_FOUND"),
        ]
    );
    let again = ScreenMusicLoader::load(&pool, &options(&path, true))
        .await
        .expect("두 번째 dry-run");
    assert_eq!(
        again.planned_mutations.total, 0,
        "{:?}",
        again.planned_mutations
    );
    assert_eq!(again.unchanged_cues, 2);

    let (stored, usage): (String, Option<String>) = sqlx::query_as(
        "SELECT CAST(c.used_recording AS CHAR CHARACTER SET utf8mb4), c.usage_kind
         FROM screen_music_cues c JOIN screen_titles t ON t.id = c.screen_title_id
         WHERE t.slug = ? AND c.cue_key = 'same'",
    )
    .bind(USED_SLUG)
    .fetch_one(&pool)
    .await
    .expect("저장된 녹음");
    assert!(!stored.contains("source"), "{stored}");
    assert_eq!(usage, None);

    let title_id: i32 = sqlx::query_scalar("SELECT id FROM screen_titles WHERE slug = ?")
        .bind(USED_SLUG)
        .fetch_one(&pool)
        .await
        .expect("작품 id");
    sqlx::query("UPDATE screen_titles SET poster_path = '/used.jpg' WHERE id = ?")
        .bind(title_id)
        .execute(&pool)
        .await
        .expect("포스터");
    let detail = ScreenRepository::find_title(&pool, title_id)
        .await
        .expect("작품 조회")
        .expect("공개 작품");
    assert_eq!(detail.cues.len(), 2);
    let same = detail.cues[0].used_recording.as_ref().expect("쓰인 녹음");
    assert_eq!(same.performer_line, "지휘자 · 악단");
    assert_eq!(
        same.performer_line_en.as_deref(),
        Some("Conductor · Orchestra")
    );
    assert_eq!(same.album_year, Some(1984));
    let (first_source, first_performance) = performance_ids[0];
    let linked = same.performance.expect("같은 녹음 연주");
    assert_eq!(linked.performance_id, first_performance);
    assert_eq!(linked.sector_id, sector_id);
    assert_eq!(
        detail.cues[1]
            .used_recording
            .as_ref()
            .expect("글만 있는 녹음")
            .performance,
        None
    );
    let json = serde_json::to_value(&detail.cues[0]).expect("직렬화");
    assert!(json["usage"].is_null(), "{json}");
    assert_eq!(
        json["usedRecording"]["performance"]["performanceId"],
        first_performance
    );

    // 쓰임을 모르는 큐가 있어도 곡 쪽 띠가 깨지지 않는다
    let piece_cues = ScreenRepository::find_piece_cues(&pool, piece_id)
        .await
        .expect("곡 쪽 띠");
    assert!(piece_cues
        .iter()
        .any(|cue| cue.title_id == title_id && cue.usage.is_none()));

    // 비교 연주 쪽: 같은 영상에만 작품이 붙는다
    let source_ids = performance_ids
        .iter()
        .map(|(source_id, _)| *source_id)
        .collect::<Vec<_>>();
    let uses = ScreenRepository::find_recording_uses(&pool, piece_id, &source_ids)
        .await
        .expect("쓰인 작품");
    assert_eq!(uses.len(), 1);
    let first = &uses[&first_source];
    assert_eq!(first.len(), 1);
    assert_eq!(first[0].title_id, title_id);
    assert_eq!(first[0].cue_id, detail.cues[0].id);
    assert!(
        ScreenRepository::find_recording_uses(&pool, piece_id + 1_000_000, &source_ids)
            .await
            .expect("다른 곡")
            .is_empty()
    );

    // NULL 을 허용해도 쓰임 값 목록 CHECK 와 녹음 JSON 꼴 CHECK 는 남아 있다
    for bad in [
        "UPDATE screen_music_cues SET usage_kind = 'UNKNOWN' WHERE id = ?",
        "UPDATE screen_music_cues SET used_recording = JSON_ARRAY() WHERE id = ?",
    ] {
        assert!(sqlx::query(bad)
            .bind(detail.cues[0].id)
            .execute(&pool)
            .await
            .is_err());
    }

    // 초안 작품의 녹음은 연주 쪽에 붙지 않는다
    sqlx::query("UPDATE screen_titles SET editorial_status = 'DRAFT' WHERE id = ?")
        .bind(title_id)
        .execute(&pool)
        .await
        .expect("초안");
    assert!(
        ScreenRepository::find_recording_uses(&pool, piece_id, &source_ids)
            .await
            .expect("초안 작품")
            .is_empty()
    );

    sqlx::query("DELETE FROM screen_titles WHERE slug = ?")
        .bind(USED_SLUG)
        .execute(&pool)
        .await
        .expect("정리");
    for cleanup in [
        "DELETE FROM clip_assets WHERE performance_id IN (SELECT id FROM performances WHERE performance_source_id IN (SELECT id FROM performance_sources WHERE provider_video_id LIKE 'usedrec%'))",
        "DELETE FROM performances WHERE performance_source_id IN (SELECT id FROM performance_sources WHERE provider_video_id LIKE 'usedrec%')",
        "DELETE FROM performance_credits WHERE artist_id BETWEEN 8000001 AND 8000004",
        "DELETE FROM performance_sources WHERE provider_video_id LIKE 'usedrec%'",
    ] {
        sqlx::query(cleanup).execute(&pool).await.expect("연주 정리");
    }
    sqlx::query("DELETE FROM artists WHERE id = ?")
        .bind(artist_id)
        .execute(&pool)
        .await
        .expect("연주자 정리");
    sqlx::query("DELETE FROM performance_sectors WHERE sector_key = ?")
        .bind(USED_SECTOR_KEY)
        .execute(&pool)
        .await
        .expect("구간 정리");
    let _ = fs::remove_file(&path);
}

const ENGLISH_SLUG: &str = "screen-music-english";

fn english_line(piece_id: i32, composer_id: i32, first_english: &str) -> String {
    format!(
        r#"{{"slug":"{ENGLISH_SLUG}","kind":"MOVIE","titleKo":"영어 칸 통합","titleOriginal":"English Integration","releaseYear":1984,"countryCode":"US","displayOrder":1,"status":"DRAFT","identifiers":{{"tmdb_movie":"999999003"}},"cues":[{{"key":"first","order":1,"composerId":{composer_id},"composerName":"작곡가","pieceId":{piece_id},"workTitle":"테스트 곡","part":"1악장","sceneNote":"장면이에요.","usage":"SCORE","arranged":false,"spoiler":false,"evidence":[{{"grade":"1","kind":"credits","url":"https://example.com/credits","note":"크레딧"}}],"status":"DRAFT"{first_english}}},{{"key":"second","order":2,"composerName":"작곡가","workTitle":"카탈로그 밖 곡","part":"2악장","sceneNote":"두 번째 장면이에요.","usage":"SCORE","arranged":false,"spoiler":false,"evidence":[{{"grade":"1","kind":"credits","url":"https://example.com/credits","note":"크레딧"}}],"status":"DRAFT"}}]}}"#
    )
}

async fn english_of(pool: &sqlx::MySqlPool, key: &str) -> (Option<String>, Option<String>) {
    sqlx::query_as(
        "SELECT cue.part_label_en, cue.scene_note_en
         FROM screen_music_cues cue
         JOIN screen_titles title ON title.id = cue.screen_title_id
         WHERE title.slug = ? AND cue.cue_key = ?",
    )
    .bind(ENGLISH_SLUG)
    .bind(key)
    .fetch_one(pool)
    .await
    .expect("영어 칸")
}

/// 기록에 적은 영어는 같이 쓰고, 안 적은 영어(마이그레이션이 채운 것)는 그대로 둔다
#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_screen_music.sh"]
async fn english_text_is_written_with_the_cue_and_kept_when_absent() {
    let pool = db::connect_pool().await.expect("DB 연결");
    sqlx::query("DELETE FROM screen_titles WHERE slug = ?")
        .bind(ENGLISH_SLUG)
        .execute(&pool)
        .await
        .expect("이전 작품 정리");
    let (piece_id, composer_id): (i32, i32) =
        sqlx::query_as("SELECT id, composer_id FROM pieces ORDER BY id LIMIT 1")
            .fetch_one(&pool)
            .await
            .expect("작품");
    let path = std::env::temp_dir().join(format!("screen-music-en-{}.jsonl", std::process::id()));
    let english = r#","partEn":"1st movement","sceneNoteEn":"A scene.""#;
    fs::write(&path, english_line(piece_id, composer_id, english)).expect("입력");

    let applied = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("적재");
    assert_eq!(applied.mutations.cues_inserted, 2);
    assert_eq!(
        english_of(&pool, "first").await,
        (
            Some("1st movement".to_string()),
            Some("A scene.".to_string())
        )
    );
    assert_eq!(english_of(&pool, "second").await, (None, None));
    let again = ScreenMusicLoader::load(&pool, &options(&path, true))
        .await
        .expect("두 번째 dry-run");
    assert_eq!(
        again.planned_mutations.total, 0,
        "{:?}",
        again.planned_mutations
    );

    // 마이그레이션이 채운 영어는 기록에 영어가 없어도 남고, 바뀐 것으로 치지 않는다
    sqlx::query(
        "UPDATE screen_music_cues cue
         JOIN screen_titles title ON title.id = cue.screen_title_id
         SET cue.scene_note_en = 'Filled by a migration.'
         WHERE title.slug = ? AND cue.cue_key = 'second'",
    )
    .bind(ENGLISH_SLUG)
    .execute(&pool)
    .await
    .expect("마이그레이션처럼 채우기");
    fs::write(&path, english_line(piece_id, composer_id, "")).expect("영어 뺀 입력");
    let without = ScreenMusicLoader::load(&pool, &options(&path, true))
        .await
        .expect("영어 뺀 dry-run");
    assert_eq!(
        without.planned_mutations.total, 0,
        "{:?}",
        without.planned_mutations
    );
    assert_eq!(
        english_of(&pool, "second").await.1.as_deref(),
        Some("Filled by a migration.")
    );

    // 영어를 고치면 그 큐만 다시 쓴다
    let changed = r#","partEn":"1st movement","sceneNoteEn":"A better scene.""#;
    fs::write(&path, english_line(piece_id, composer_id, changed)).expect("고친 입력");
    let rewritten = ScreenMusicLoader::load(&pool, &options(&path, false))
        .await
        .expect("고친 적재");
    assert_eq!(rewritten.mutations.cues_updated, 1);
    assert_eq!(
        english_of(&pool, "first").await.1.as_deref(),
        Some("A better scene.")
    );
    assert_eq!(
        english_of(&pool, "second").await.1.as_deref(),
        Some("Filled by a migration.")
    );

    sqlx::query("DELETE FROM screen_titles WHERE slug = ?")
        .bind(ENGLISH_SLUG)
        .execute(&pool)
        .await
        .expect("정리");
    let _ = fs::remove_file(&path);
}
