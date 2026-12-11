use ClassicMap_back::{
    comparison::repository::ComparisonRepository,
    composer::{repository::ComposerRepository, service::ComposerSort},
    db,
    piece::repository::PieceRepository,
    piece_notation_loader::{
        PieceNotationLoadOptions, PieceNotationLoadReport, PieceNotationLoader,
    },
};

const COMPOSER_EN: &str = "Piece Parts Integration";
const OTHER_COMPOSER_EN: &str = "Piece Parts Integration Other";
const ARTIST_EN: &str = "Piece Parts Integration Artist";
const VIDEO_PREFIX: &str = "pp-integration-";

async fn cleanup_performances(pool: &db::DbPool) {
    let video = format!("{VIDEO_PREFIX}%");
    for (sql, label) in [
        (
            "DELETE asset FROM clip_assets asset
             JOIN performances performance ON performance.id = asset.performance_id
             WHERE performance.video_id LIKE ?",
            "클립 정리",
        ),
        (
            "DELETE job FROM clip_jobs job
             JOIN performances performance ON performance.id = job.performance_id
             WHERE performance.video_id LIKE ?",
            "클립 작업 정리",
        ),
        (
            "DELETE FROM performances WHERE video_id LIKE ?",
            "연주 정리",
        ),
        (
            "DELETE credit FROM performance_credits credit
             JOIN performance_sources source ON source.id = credit.performance_source_id
             WHERE source.provider_video_id LIKE ?",
            "크레딧 정리",
        ),
        (
            "DELETE FROM performance_sources WHERE provider_video_id LIKE ?",
            "출처 정리",
        ),
    ] {
        sqlx::query(sql)
            .bind(&video)
            .execute(pool)
            .await
            .expect(label);
    }
}

async fn cleanup(pool: &db::DbPool) {
    cleanup_performances(pool).await;
    cleanup_composers(pool, &format!("{COMPOSER_EN}%")).await;
    sqlx::query("DELETE FROM artists WHERE english_name LIKE ?")
        .bind(format!("{ARTIST_EN}%"))
        .execute(pool)
        .await
        .expect("연주자 정리");
}

/// 영문 이름이 `english_name_pattern`(LIKE)에 맞는 작곡가와 그 작품·part·구간을 지운다
async fn cleanup_composers(pool: &db::DbPool, english_name_pattern: &str) {
    for (sql, label) in [
        (
            "DELETE sector FROM performance_sectors sector
             JOIN pieces piece ON piece.id = sector.piece_id
             JOIN composers composer ON composer.id = piece.composer_id
             WHERE composer.english_name LIKE ?",
            "구간 정리",
        ),
        (
            "DELETE part FROM piece_parts part
             JOIN pieces piece ON piece.id = part.piece_id
             JOIN composers composer ON composer.id = piece.composer_id
             WHERE composer.english_name LIKE ?",
            "part 정리",
        ),
        (
            "DELETE piece FROM pieces piece
             JOIN composers composer ON composer.id = piece.composer_id
             WHERE composer.english_name LIKE ?",
            "작품 정리",
        ),
        (
            "DELETE FROM composers WHERE english_name LIKE ?",
            "작곡가 정리",
        ),
    ] {
        sqlx::query(sql)
            .bind(english_name_pattern)
            .execute(pool)
            .await
            .expect(label);
    }
}

async fn insert_composer(pool: &db::DbPool, english_name: &str) -> i32 {
    sqlx::query(
        "INSERT INTO composers (name, full_name, english_name, period, birth_year, nationality)
         VALUES ('파츠 통합', '파츠 통합 작곡가', ?, '낭만주의', 1810, '폴란드')",
    )
    .bind(english_name)
    .execute(pool)
    .await
    .expect("작곡가")
    .last_insert_id() as i32
}

/// 정렬 첫 단계(들을 거리)를 가르는 작품 속성
#[derive(Clone, Copy)]
enum Listening {
    /// 스트리밍 링크와 설명이 다 있다
    Full,
    /// 설명만 있다
    DescriptionOnly,
    /// 스트리밍 링크만 있다(카탈로그로 다시 짠 시드 작품)
    LinkOnly,
    /// 둘 다 없다(시드 작품, 새로 만든 묶음)
    Nothing,
}

async fn insert_piece(
    pool: &db::DbPool,
    composer_id: i32,
    title: &str,
    opus_number: Option<&str>,
    catalogue: Option<(&str, &str)>,
    listening: Listening,
) -> i32 {
    let (system, number) = catalogue.unzip();
    let description = matches!(listening, Listening::Full | Listening::DescriptionOnly);
    let streaming = matches!(listening, Listening::Full | Listening::LinkOnly);
    sqlx::query(
        "INSERT INTO pieces (
            composer_id, title, type, description, opus_number, spotify_url,
            catalogue_system, catalogue_number
         ) VALUES (?, ?, 'song', ?, ?, ?, ?, ?)",
    )
    .bind(composer_id)
    .bind(format!("파츠 통합 {title}"))
    .bind(description.then_some("설명"))
    .bind(opus_number)
    .bind(streaming.then_some("https://open.spotify.com/track/integration"))
    .bind(system)
    .bind(number)
    .execute(pool)
    .await
    .expect("작품")
    .last_insert_id() as i32
}

struct NewPart<'a> {
    key: &'a str,
    parent: Option<u64>,
    sequence: i32,
    movement: Option<&'a str>,
    name_ko: Option<&'a str>,
    name_en: Option<&'a str>,
    linked: Option<i32>,
}

fn part(key: &str, sequence: i32) -> NewPart<'_> {
    NewPart {
        key,
        parent: None,
        sequence,
        movement: None,
        name_ko: None,
        name_en: None,
        linked: None,
    }
}

/// 편집자가 확인한 part. 화면에 나온다
async fn insert_part(pool: &db::DbPool, piece_id: i32, part: NewPart<'_>) -> u64 {
    insert_part_as(pool, piece_id, part, "EDITOR_REVIEWED").await
}

async fn insert_part_as(pool: &db::DbPool, piece_id: i32, part: NewPart<'_>, status: &str) -> u64 {
    sqlx::query(
        "INSERT INTO piece_parts (
            piece_id, parent_part_id, linked_piece_id, part_key, sequence_number,
            movement_number, name_ko, name_en, editorial_status, origin
         ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'manual')",
    )
    .bind(piece_id)
    .bind(part.parent)
    .bind(part.linked)
    .bind(format!("piece-parts-integration:{}", part.key))
    .bind(part.sequence)
    .bind(part.movement)
    .bind(part.name_ko)
    .bind(part.name_en)
    .bind(status)
    .execute(pool)
    .await
    .expect("part")
    .last_insert_id()
}

/// 서로 다른 주연주자의 공개 연주 하나를 붙인다. 비교 화면 공개 기준의 모든 조건을 채운다.
async fn insert_ready_performance(pool: &db::DbPool, piece_id: i32, sector_id: i32, index: u32) {
    let video = format!("{VIDEO_PREFIX}{piece_id}-{index}");
    let artist_id = sqlx::query(
        "INSERT INTO artists (name, english_name, category, nationality)
         VALUES ('파츠 통합 연주자', ?, '피아니스트', '한국')",
    )
    .bind(format!("{ARTIST_EN} {index}"))
    .execute(pool)
    .await
    .expect("연주자")
    .last_insert_id() as i32;
    let source_id = sqlx::query(
        "INSERT INTO performance_sources (provider, provider_video_id) VALUES ('youtube', ?)",
    )
    .bind(&video)
    .execute(pool)
    .await
    .expect("출처")
    .last_insert_id();
    sqlx::query(
        "INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary)
         VALUES (?, ?, 'soloist', TRUE)",
    )
    .bind(source_id)
    .bind(artist_id)
    .execute(pool)
    .await
    .expect("크레딧");
    let performance_id = sqlx::query(
        "INSERT INTO performances (
            piece_id, sector_id, artist_id, video_id, performance_source_id,
            start_ms, end_ms, publish_status
         ) VALUES (?, ?, ?, ?, ?, 1000, 61000, 'PUBLISHED')",
    )
    .bind(piece_id)
    .bind(sector_id)
    .bind(artist_id)
    .bind(&video)
    .bind(source_id)
    .execute(pool)
    .await
    .expect("연주")
    .last_insert_id() as i32;
    let output_key = format!("{video}.mp4");
    let job_id = sqlx::query(
        "INSERT INTO clip_jobs (performance_id, status, output_key, encoding_profile_version)
         VALUES (?, 'READY', ?, 'integration-v1')",
    )
    .bind(performance_id)
    .bind(&output_key)
    .execute(pool)
    .await
    .expect("클립 작업")
    .last_insert_id();
    sqlx::query(
        "INSERT INTO clip_assets (
            performance_id, clip_job_id, status, storage_path, public_url,
            encoding_profile_version, file_size, duration_ms, sha256,
            ffprobe_result, range_verified, is_current
         ) VALUES (?, ?, 'READY', ?, ?, 'integration-v1', 1024, 60000, ?,
                   JSON_OBJECT('durationMs', 60000), TRUE, TRUE)",
    )
    .bind(performance_id)
    .bind(job_id)
    .bind(format!("/integration/{output_key}"))
    .bind(format!("https://media.example.test/{output_key}"))
    .bind("a".repeat(64))
    .execute(pool)
    .await
    .expect("클립");
}

async fn composer_page(pool: &db::DbPool, composer_id: i32) -> Vec<i32> {
    PieceRepository::find_by_composer_id(pool, composer_id)
        .await
        .expect("작곡가 작품 목록")
        .into_iter()
        .map(|piece| piece.id)
        .collect()
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_piece_parts.sh"]
async fn bundle_parts_hide_linked_pieces_and_order_by_catalogue() {
    let pool = db::connect_pool().await.expect("DB 연결");
    cleanup(&pool).await;

    let composer = insert_composer(&pool, COMPOSER_EN).await;
    let other = insert_composer(&pool, OTHER_COMPOSER_EN).await;
    let piece = |title: &'static str,
                 opus: Option<&'static str>,
                 catalogue: Option<(&'static str, &'static str)>,
                 listening: Listening| {
        insert_piece(&pool, composer, title, opus, catalogue, listening)
    };

    // 쇼팽 데이터 꼴: 묶음은 catalogue 칼럼(Op. + 10), 낱곡은 opus_number("Op. 1", "B. 6").
    // 넣는 순서를 일부러 섞어 id 순이 작품번호 순과 다르게 한다
    let quiet = piece("조용한 곡", Some("Op. 3"), None, Listening::Nothing).await;
    let unnumbered = piece("번호 없는 곡", None, None, Listening::Full).await;
    let op100 = piece("Op. 100", Some("Op. 100"), None, Listening::Full).await;
    let b49 = piece("유작 49", Some("B. 49"), None, Listening::Full).await;
    let revolutionary = piece("연습곡 혁명", Some("Op. 10, No. 12"), None, Listening::Full).await;
    let op66 = piece("즉흥 환상곡", Some("Op. 66"), None, Listening::Full).await;
    let no3 = piece("이별의 곡", Some("Op. 10 No. 3"), None, Listening::Full).await;
    // catalogue_number 가 있으면 opus_number 보다 그것을 따른다
    let catalogued = piece(
        "전주곡집",
        Some("Op. 99"),
        Some(("Op.", "28")),
        Listening::Full,
    )
    .await;
    let cross_linked = piece("스케르초", Some("Op. 50"), None, Listening::Full).await;
    // 링크·설명이 없어도 들을 수 있는 낱곡을 품으면 들을 거리가 있는 묶음이다
    let bundle = piece(
        "연습곡 Op. 10",
        None,
        Some(("Op.", "10")),
        Listening::Nothing,
    )
    .await;
    let b6 = piece("유작 6", Some("B. 6"), None, Listening::Full).await;
    let op74 = piece("가곡집", Some("Op. 74"), None, Listening::Full).await;
    let op9 = piece("녹턴", Some("Op. 9, No. 2"), None, Listening::Full).await;
    let concerto = piece("협주곡", Some("Op. 11"), None, Listening::Full).await;
    // 확인 전 part 만 있는 묶음은 들을 수 있는 작품을 가리켜도 들을 거리가 없다
    let seed_bundle = piece("시드 묶음", None, Some(("Op.", "25")), Listening::Nothing).await;
    // 설명만 있어도 링크 있는 작품과 같은 단계다
    let described = piece(
        "설명만 있는 곡",
        Some("Op. 2"),
        None,
        Listening::DescriptionOnly,
    )
    .await;
    let op1 = piece("론도", Some("Op. 1"), None, Listening::Full).await;
    let other_bundle = insert_piece(
        &pool,
        other,
        "다른 묶음",
        Some("Op. 1"),
        None,
        Listening::Full,
    )
    .await;

    let revolutionary_part = insert_part(
        &pool,
        bundle,
        NewPart {
            name_ko: Some("C단조 \"혁명\""),
            name_en: Some("Étude Op. 10 No. 12"),
            linked: Some(revolutionary),
            ..part("op10-12", 12)
        },
    )
    .await;
    let second = insert_part(
        &pool,
        bundle,
        NewPart {
            name_ko: Some("A단조"),
            name_en: Some("Étude Op. 10 No. 2"),
            ..part("op10-2", 2)
        },
    )
    .await;
    let second_b = insert_part(
        &pool,
        bundle,
        NewPart {
            parent: Some(second),
            name_en: Some("Coda"),
            ..part("op10-2-b", 2)
        },
    )
    .await;
    let second_a = insert_part(
        &pool,
        bundle,
        NewPart {
            parent: Some(second),
            name_ko: Some("도입"),
            ..part("op10-2-a", 1)
        },
    )
    .await;
    let first = insert_part(
        &pool,
        bundle,
        NewPart {
            name_ko: Some("C장조"),
            name_en: Some("Étude Op. 10 No. 1"),
            ..part("op10-1", 1)
        },
    )
    .await;
    // 확인 전 part(FACTS_VERIFIED·IDENTIFIERS_MATCHED)는 셈·목록·종류·숨김·정렬 어디에도 안 든다.
    // 숨은 part 아래 자식은 확인됐어도 빠진다
    insert_part_as(
        &pool,
        bundle,
        NewPart {
            name_en: Some("Étude Op. 10 No. 3"),
            linked: Some(no3),
            ..part("op10-3", 3)
        },
        "FACTS_VERIFIED",
    )
    .await;
    let seed_part = insert_part_as(
        &pool,
        bundle,
        NewPart {
            movement: Some("5"),
            name_en: Some("Seed only"),
            ..part("op10-seed", 5)
        },
        "IDENTIFIERS_MATCHED",
    )
    .await;
    insert_part(
        &pool,
        bundle,
        NewPart {
            parent: Some(seed_part),
            name_ko: Some("숨은 부모 아래"),
            ..part("op10-seed-child", 1)
        },
    )
    .await;
    insert_part_as(
        &pool,
        seed_bundle,
        NewPart {
            name_en: Some("Seed link"),
            linked: Some(op100),
            ..part("op25-seed", 1)
        },
        "IDENTIFIERS_MATCHED",
    )
    .await;
    insert_part_as(
        &pool,
        seed_bundle,
        NewPart {
            name_en: Some("Unreviewed link"),
            linked: Some(op74),
            ..part("op25-facts", 2)
        },
        "FACTS_VERIFIED",
    )
    .await;
    for (key, sequence, movement) in [("op11-1", 1, "I"), ("op11-2", 2, "II")] {
        insert_part(
            &pool,
            concerto,
            NewPart {
                movement: Some(movement),
                name_en: Some(movement),
                ..part(key, sequence)
            },
        )
        .await;
    }
    for (key, sequence, status) in [
        ("op11-facts", 3, "FACTS_VERIFIED"),
        ("op11-seed", 4, "IDENTIFIERS_MATCHED"),
    ] {
        insert_part_as(
            &pool,
            concerto,
            NewPart {
                name_en: Some("Finale without movement number"),
                ..part(key, sequence)
            },
            status,
        )
        .await;
    }
    // 다른 작곡가의 묶음이 가리키는 작품, 자기 자신을 가리키는 part 는 목록에서 빼지 않는다
    insert_part(
        &pool,
        other_bundle,
        NewPart {
            name_en: Some("Borrowed"),
            linked: Some(cross_linked),
            ..part("other-1", 1)
        },
    )
    .await;
    insert_part(
        &pool,
        op66,
        NewPart {
            name_en: Some("Self"),
            linked: Some(op66),
            ..part("op66-self", 1)
        },
    )
    .await;

    // 목록: 확인된 part 로 이어진 혁명만 빠진다. 들을 거리 있는 작품 안에서
    // catalogue 꼴 묶음과 opus 꼴 낱곡이 한 줄로 Op. 번호 → B. 번호 → 번호 없음 순이다
    let expected = vec![
        op1,
        described,
        op9,
        bundle,
        no3,
        concerto,
        catalogued,
        cross_linked,
        op66,
        op74,
        op100,
        b6,
        b49,
        unnumbered,
        quiet,
        seed_bundle,
    ];
    assert_eq!(composer_page(&pool, composer).await, expected);
    let page = PieceRepository::find_page_by_composer_id(&pool, composer, 2, 3)
        .await
        .expect("작품 페이지");
    assert_eq!(
        page.iter().map(|piece| piece.id).collect::<Vec<_>>(),
        expected[2..5]
    );
    let listed = PieceRepository::find_by_composer_id(&pool, composer)
        .await
        .expect("작품 목록");
    let summary = |id: i32| {
        listed
            .iter()
            .find(|piece| piece.id == id)
            .map(|piece| (piece.part_count, piece.part_kind.as_deref()))
    };
    assert_eq!(
        summary(bundle),
        Some((3, Some("work"))),
        "확인된 최상위 part 만 센다. 악장 번호가 없으면 work"
    );
    assert_eq!(
        summary(concerto),
        Some((2, Some("movement"))),
        "확인 전 part 는 종류도 바꾸지 않는다"
    );
    assert_eq!(
        summary(seed_bundle),
        Some((0, None)),
        "확인 전 part 만 있으면 낱곡"
    );
    assert_eq!(summary(op66), Some((1, Some("work"))));
    assert_eq!(summary(no3), Some((0, None)));

    // 작곡가 작품 수도 같은 기준으로 센다
    let detail = ComposerRepository::find_by_id(&pool, composer)
        .await
        .expect("작곡가 상세")
        .expect("작곡가");
    assert_eq!(detail.piece_count, Some(expected.len() as i64));
    let searched = ComposerRepository::search_composers(
        &pool,
        Some(COMPOSER_EN.to_string()),
        None,
        0,
        20,
        ComposerSort::BirthYear,
    )
    .await
    .expect("작곡가 검색");
    let count_of = |id: i32| {
        searched
            .iter()
            .find(|composer| composer.id == id)
            .and_then(|composer| composer.piece_count)
    };
    assert_eq!(count_of(composer), Some(expected.len() as i64));
    assert_eq!(count_of(other), Some(1));

    // 단건·검색은 이어진 작품도 그대로 주고 part 수와 종류를 싣는다
    let single = PieceRepository::find_by_id(&pool, bundle)
        .await
        .expect("작품")
        .expect("묶음");
    assert_eq!(single.part_count, 3);
    assert_eq!(single.part_kind.as_deref(), Some("work"));
    let found = PieceRepository::search(&pool, Some("파츠 통합 연습곡"), 0, 20)
        .await
        .expect("작품 검색");
    assert!(found
        .iter()
        .any(|result| result.piece.id == revolutionary && result.piece.part_count == 0));
    assert!(found
        .iter()
        .any(|result| result.piece.id == bundle && result.piece.part_count == 3));
    let all = PieceRepository::find_all(&pool).await.expect("전체 작품");
    assert!(all
        .iter()
        .any(|piece| piece.id == bundle && piece.part_count == 3));

    // part: 확인된 것만, 부모 순서 안에서 자식, 이름은 한국어 → 영어
    let parts = PieceRepository::find_parts(&pool, bundle)
        .await
        .expect("part 목록");
    assert_eq!(
        parts.iter().map(|part| part.id).collect::<Vec<_>>(),
        vec![first, second, second_a, second_b, revolutionary_part]
    );
    assert_eq!(parts[0].name, "C장조");
    assert_eq!(parts[3].name, "Coda");
    assert_eq!(parts[2].parent_part_id, Some(second));
    let linked = parts[4].linked_piece.as_ref().expect("이어진 작품");
    assert_eq!(linked.id, revolutionary);
    assert_eq!(linked.title, "파츠 통합 연습곡 혁명");
    assert_eq!(
        linked.spotify_url.as_deref(),
        Some("https://open.spotify.com/track/integration")
    );
    assert!(!linked.comparable, "공개 구간이 없으면 비교 불가");
    assert!(PieceRepository::find_parts(&pool, i32::MAX)
        .await
        .expect("없는 작품")
        .is_empty());
    assert!(PieceRepository::find_parts(&pool, seed_bundle)
        .await
        .expect("확인 전 part 만 있는 작품")
        .is_empty());
    let concerto_parts = PieceRepository::find_parts(&pool, concerto)
        .await
        .expect("협주곡 part");
    assert_eq!(
        concerto_parts
            .iter()
            .map(|part| part.movement_number.as_deref())
            .collect::<Vec<_>>(),
        vec![Some("I"), Some("II")]
    );

    // 비교 가능: 비교 화면과 같이 주연주자 3명이 모여야 켜진다
    let sector_id = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, sector_name, editorial_status)
         VALUES (?, '파츠 통합 구간', 'EDITOR_REVIEWED')",
    )
    .bind(revolutionary)
    .execute(&pool)
    .await
    .expect("구간")
    .last_insert_id() as i32;
    insert_ready_performance(&pool, revolutionary, sector_id, 1).await;
    insert_ready_performance(&pool, revolutionary, sector_id, 2).await;
    let comparable = |parts: &[ClassicMap_back::piece::model::PiecePart]| {
        parts[4].linked_piece.as_ref().map(|piece| piece.comparable)
    };
    let two = PieceRepository::find_parts(&pool, bundle)
        .await
        .expect("연주자 둘");
    assert_eq!(comparable(&two), Some(false));
    insert_ready_performance(&pool, revolutionary, sector_id, 3).await;
    let three = PieceRepository::find_parts(&pool, bundle)
        .await
        .expect("연주자 셋");
    assert_eq!(comparable(&three), Some(true));
    let catalog = ComparisonRepository::find_public_pieces(&pool, Some(composer), 0, 50)
        .await
        .expect("비교 카탈로그");
    assert_eq!(
        catalog
            .iter()
            .map(|piece| piece.piece_id)
            .collect::<Vec<_>>(),
        vec![revolutionary],
        "비교 카탈로그도 같은 작품을 연다"
    );

    // 이어진 작품이 지워지면 part 는 남고 연결만 끊긴다
    cleanup_performances(&pool).await;
    sqlx::query("DELETE FROM performance_sectors WHERE id = ?")
        .bind(sector_id)
        .execute(&pool)
        .await
        .expect("구간 삭제");
    PieceRepository::delete(&pool, revolutionary)
        .await
        .expect("이어진 작품 삭제");
    let after = PieceRepository::find_parts(&pool, bundle)
        .await
        .expect("삭제 뒤 part");
    assert_eq!(after.len(), 5);
    assert_eq!(after[4].linked_piece, None);
    assert_eq!(after[4].name, "C단조 \"혁명\"");

    cleanup(&pool).await;
}

const HIDDEN_EN: &str = "Catalog Hidden Integration";
const HIDDEN_VIDEO_PREFIX: &str = "ch-integration-";

async fn cleanup_hidden(pool: &db::DbPool) {
    sqlx::query("DELETE FROM performances WHERE video_id LIKE ?")
        .bind(format!("{HIDDEN_VIDEO_PREFIX}%"))
        .execute(pool)
        .await
        .expect("숨김 연주 정리");
    cleanup_composers(pool, &format!("{HIDDEN_EN}%")).await;
    sqlx::query("DELETE FROM artists WHERE english_name LIKE ?")
        .bind(format!("{HIDDEN_EN}%"))
        .execute(pool)
        .await
        .expect("숨김 연주자 정리");
}

async fn set_hidden(pool: &db::DbPool, table: &str, id: i32, reason: Option<&str>) {
    sqlx::query(&format!(
        "UPDATE {table} SET hidden_reason = ? WHERE id = ?"
    ))
    .bind(reason)
    .bind(id)
    .execute(pool)
    .await
    .expect("숨김 까닭");
}

fn sorted(mut ids: Vec<i32>) -> Vec<i32> {
    ids.sort_unstable();
    ids
}

async fn listed_composers(pool: &db::DbPool, query: Option<&str>, sort: ComposerSort) -> Vec<i32> {
    ComposerRepository::search_composers(pool, query.map(str::to_string), None, 0, 0, sort)
        .await
        .expect("작곡가 목록")
        .into_iter()
        .map(|composer| composer.id)
        .collect()
}

async fn searched_pieces(pool: &db::DbPool, query: Option<&str>) -> Vec<i32> {
    PieceRepository::search(pool, query, 0, 100)
        .await
        .expect("작품 검색")
        .into_iter()
        .map(|result| result.piece.id)
        .collect()
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_piece_parts.sh"]
async fn hidden_rows_leave_lists_and_counts_but_details_open() {
    let pool = db::connect_pool().await.expect("DB 연결");
    cleanup_hidden(&pool).await;

    let classical = insert_composer(&pool, &format!("{HIDDEN_EN} Classical")).await;
    let pop = insert_composer(&pool, &format!("{HIDDEN_EN} Pop")).await;
    let emptied = insert_composer(&pool, &format!("{HIDDEN_EN} Emptied")).await;
    let piece = |composer: i32, title: &'static str, opus: Option<&'static str>| {
        insert_piece(&pool, composer, title, opus, None, Listening::Full)
    };

    let kept = piece(classical, "숨김확인 남는 곡", Some("Op. 1")).await;
    let noise = piece(classical, "숨김확인 잡음", Some("Op. 2")).await;
    let bundle = insert_piece(
        &pool,
        classical,
        "숨김확인 묶음",
        None,
        Some(("Op.", "3")),
        Listening::Nothing,
    )
    .await;
    let hidden_bundle = insert_piece(
        &pool,
        classical,
        "숨김확인 숨긴 묶음",
        None,
        Some(("Op.", "4")),
        Listening::Nothing,
    )
    .await;
    let promoted = piece(classical, "숨김확인 풀린 곡", Some("Op. 4, No. 1")).await;
    let pop_song = piece(pop, "숨김확인 팝", Some("Op. 5")).await;
    let emptied_only = piece(emptied, "숨김확인 전부 숨김", None).await;

    // 보이는 묶음이 숨긴 작품을 가리키고, 숨긴 묶음이 보이는 작품을 가리킨다
    insert_part(
        &pool,
        bundle,
        NewPart {
            name_ko: Some("잡음을 가리키는 곡"),
            linked: Some(noise),
            ..part("hidden-bundle-noise", 1)
        },
    )
    .await;
    insert_part(
        &pool,
        hidden_bundle,
        NewPart {
            name_ko: Some("풀린 곡"),
            linked: Some(promoted),
            ..part("hidden-bundle-promoted", 1)
        },
    )
    .await;

    set_hidden(&pool, "pieces", noise, Some("catalog_unmatched")).await;
    set_hidden(&pool, "pieces", hidden_bundle, Some("catalog_unmatched")).await;
    set_hidden(&pool, "pieces", emptied_only, Some("catalog_unmatched")).await;
    set_hidden(&pool, "composers", pop, Some("non_classical")).await;

    // 작곡가 목록·검색: 숨긴 작곡가와 곡을 전부 숨긴 작곡가는 빠지고, 작품 수는 남는 최상위 작품만 센다.
    // 숨긴 묶음이 가리키던 작품은 펼칠 길이 없으니 최상위로 올라온다
    for sort in [ComposerSort::BirthYear, ComposerSort::Recommended] {
        assert_eq!(
            listed_composers(&pool, Some(HIDDEN_EN), sort).await,
            vec![classical]
        );
        let all = listed_composers(&pool, None, sort).await;
        assert!(all.contains(&classical));
        assert!(!all.contains(&pop) && !all.contains(&emptied));
    }
    let searched = ComposerRepository::search_composers(
        &pool,
        Some(HIDDEN_EN.to_string()),
        None,
        0,
        20,
        ComposerSort::BirthYear,
    )
    .await
    .expect("작곡가 검색");
    assert_eq!(searched[0].piece_count, Some(3));
    let paged = ComposerRepository::find_all(&pool, 0, 100)
        .await
        .expect("작곡가 페이지");
    assert!(paged.iter().any(|composer| composer.id == classical));
    assert!(!paged
        .iter()
        .any(|composer| composer.id == pop || composer.id == emptied));

    // 작곡가 상세는 숨겨도 열리고 작품 수는 목록과 같은 기준이다
    let piece_count = |id: i32| {
        let pool = pool.clone();
        async move {
            ComposerRepository::find_by_id(&pool, id)
                .await
                .expect("작곡가 상세")
                .expect("숨겨도 열린다")
                .piece_count
        }
    };
    assert_eq!(piece_count(classical).await, Some(3));
    assert_eq!(piece_count(pop).await, Some(1));
    assert_eq!(piece_count(emptied).await, Some(0));

    // 작곡가 작품 목록: 숨긴 작품만 빠진다. 숨긴 작곡가의 상세에서 여는 목록은 그대로다
    assert_eq!(
        sorted(composer_page(&pool, classical).await),
        sorted(vec![kept, bundle, promoted])
    );
    let page = PieceRepository::find_page_by_composer_id(&pool, classical, 0, 20)
        .await
        .expect("작품 페이지");
    assert_eq!(
        sorted(page.iter().map(|piece| piece.id).collect()),
        sorted(vec![kept, bundle, promoted])
    );
    assert_eq!(composer_page(&pool, pop).await, vec![pop_song]);
    assert!(composer_page(&pool, emptied).await.is_empty());

    // 작품 검색·전체: 숨긴 작품과 숨긴 작곡가의 작품이 빠진다
    assert_eq!(
        sorted(searched_pieces(&pool, Some("숨김확인")).await),
        sorted(vec![kept, bundle, promoted])
    );
    assert!(searched_pieces(&pool, Some(&format!("{HIDDEN_EN} Pop")))
        .await
        .is_empty());
    let browsed = searched_pieces(&pool, None).await;
    let everything: Vec<i32> = PieceRepository::find_all(&pool)
        .await
        .expect("전체 작품")
        .into_iter()
        .map(|piece| piece.id)
        .collect();
    for listed in [&browsed, &everything] {
        assert!(listed.contains(&kept) && listed.contains(&promoted));
        for hidden in [noise, hidden_bundle, pop_song, emptied_only] {
            assert!(!listed.contains(&hidden), "숨긴 작품 {hidden}");
        }
    }

    // 작품 상세와 part 는 숨겨도 열리고, 묶음 안의 이어진 작품도 그대로 보인다
    for hidden in [noise, hidden_bundle, pop_song] {
        assert!(PieceRepository::find_by_id(&pool, hidden)
            .await
            .expect("작품 상세")
            .is_some());
    }
    let bundle_parts = PieceRepository::find_parts(&pool, bundle)
        .await
        .expect("묶음 part");
    assert_eq!(
        bundle_parts[0].linked_piece.as_ref().map(|piece| piece.id),
        Some(noise)
    );
    let hidden_parts = PieceRepository::find_parts(&pool, hidden_bundle)
        .await
        .expect("숨긴 묶음 part");
    assert_eq!(
        hidden_parts[0].linked_piece.as_ref().map(|piece| piece.id),
        Some(promoted)
    );

    // 연주 있는 작곡가 목록에서도 빠진다
    let artist_id = sqlx::query(
        "INSERT INTO artists (name, english_name, category, nationality)
         VALUES ('숨김 통합 연주자', ?, '피아니스트', '한국')",
    )
    .bind(format!("{HIDDEN_EN} Artist"))
    .execute(&pool)
    .await
    .expect("연주자")
    .last_insert_id() as i32;
    for piece_id in [kept, noise, pop_song] {
        sqlx::query(
            "INSERT INTO performances (piece_id, sector_id, artist_id, video_id)
             VALUES (?, 0, ?, ?)",
        )
        .bind(piece_id)
        .bind(artist_id)
        .bind(format!("{HIDDEN_VIDEO_PREFIX}{piece_id}"))
        .execute(&pool)
        .await
        .expect("연주");
    }
    let performed: Vec<i32> = ComposerRepository::find_with_performances(&pool, 1000)
        .await
        .expect("연주 있는 작곡가")
        .into_iter()
        .map(|row| row.piece_id)
        .filter(|id| [kept, noise, pop_song].contains(id))
        .collect();
    assert_eq!(performed, vec![kept]);

    // 지우지 않았으니 까닭을 비우면 다시 보인다
    set_hidden(&pool, "composers", pop, None).await;
    set_hidden(&pool, "pieces", noise, None).await;
    assert_eq!(
        sorted(listed_composers(&pool, Some(HIDDEN_EN), ComposerSort::BirthYear).await),
        sorted(vec![classical, pop])
    );
    assert_eq!(
        sorted(searched_pieces(&pool, Some("숨김확인")).await),
        sorted(vec![kept, noise, bundle, promoted, pop_song])
    );

    cleanup_hidden(&pool).await;
}

const CURATED_EN: &str = "Curated Order Integration";

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_piece_parts.sh"]
async fn curated_pieces_come_before_link_only_pieces() {
    let pool = db::connect_pool().await.expect("DB 연결");
    cleanup_composers(&pool, &format!("{CURATED_EN}%")).await;

    let composer = insert_composer(&pool, CURATED_EN).await;
    let piece = |title: &'static str, number: &'static str, listening: Listening| {
        insert_piece(
            &pool,
            composer,
            title,
            None,
            Some(("BWV", number)),
            listening,
        )
    };
    // 바흐 꼴: 링크만 있는 칸타타가 번호로는 앞서지만, 편집자가 손본 작품 뒤로 간다
    let cantata = piece("칸타타", "1", Listening::LinkOnly).await;
    let plain = piece("번호만 있는 곡", "2", Listening::Nothing).await;
    let concertos = piece("협주곡집", "1046", Listening::DescriptionOnly).await;
    // 설명·링크가 없어도 비교 구간이 붙으면 손본 작품이다
    let variations = piece("변주곡", "988", Listening::Nothing).await;
    sqlx::query("INSERT INTO performance_sectors (piece_id, sector_name) VALUES (?, '주제')")
        .bind(variations)
        .execute(&pool)
        .await
        .expect("구간");
    // 손본 낱곡을 품은 묶음도 손본 작품이다. 낱곡은 묶음 안으로 들어가 목록에서 빠진다
    let bundle = piece("칸타타 묶음", "147", Listening::Nothing).await;
    let chorale = insert_piece(
        &pool,
        composer,
        "코랄",
        Some("BWV 147/10"),
        None,
        Listening::DescriptionOnly,
    )
    .await;
    insert_part(
        &pool,
        bundle,
        NewPart {
            name_ko: Some("코랄"),
            linked: Some(chorale),
            ..part("curated-147-10", 10)
        },
    )
    .await;

    assert_eq!(
        composer_page(&pool, composer).await,
        vec![bundle, variations, concertos, cantata, plain]
    );

    cleanup_composers(&pool, &format!("{CURATED_EN}%")).await;
}

const NOTATION_EN: &str = "Piece Notation Integration";

fn notation_input(lines: &[String]) -> std::path::PathBuf {
    let path = std::env::temp_dir().join(format!(
        "piece-notation-integration-{}-{}.jsonl",
        std::process::id(),
        lines.len()
    ));
    std::fs::write(&path, lines.join("\n")).expect("입력 파일");
    path
}

async fn load_notation(
    pool: &db::DbPool,
    lines: &[String],
    dry_run: bool,
) -> PieceNotationLoadReport {
    let path = notation_input(lines);
    let report = PieceNotationLoader::load(
        pool,
        &PieceNotationLoadOptions {
            input_path: path.clone(),
            dry_run,
            run_id: None,
        },
    )
    .await
    .expect("적재");
    std::fs::remove_file(path).expect("입력 파일 정리");
    report
}

async fn notation_rows(pool: &db::DbPool, piece_id: i32) -> (i64, i64) {
    let pieces: i64 =
        sqlx::query_scalar("SELECT COUNT(*) FROM piece_tonalities WHERE piece_id = ?")
            .bind(piece_id)
            .fetch_one(pool)
            .await
            .expect("작품 조성 수");
    let parts: i64 = sqlx::query_scalar(
        "SELECT COUNT(*) FROM piece_part_notations notation
         JOIN piece_parts part ON part.id = notation.piece_part_id
         WHERE part.piece_id = ?",
    )
    .bind(piece_id)
    .fetch_one(pool)
    .await
    .expect("악장 조성·박자 수");
    (pieces, parts)
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_piece_parts.sh"]
async fn notation_loader_fills_piece_and_movement_heads() {
    let pool = db::connect_pool().await.expect("DB 연결");
    cleanup_performances(&pool).await;
    cleanup_composers(&pool, &format!("{NOTATION_EN}%")).await;

    let composer = insert_composer(&pool, NOTATION_EN).await;
    let piece = insert_piece(
        &pool,
        composer,
        "교향곡 C단조",
        None,
        None,
        Listening::Nothing,
    )
    .await;
    let title = "파츠 통합 교향곡 C단조";
    for (key, sequence, movement, name) in [
        ("notation-i", 1, "I", "I. Allegro con brio"),
        ("notation-ii", 2, "II", "II. Andante con moto"),
        ("notation-iii", 3, "III", "III. Scherzo"),
    ] {
        insert_part(
            &pool,
            piece,
            NewPart {
                movement: Some(movement),
                name_en: Some(name),
                ..part(key, sequence)
            },
        )
        .await;
    }

    let piece_line = |tonality: &str, source: &str, evidence: &str, reason: &str| {
        format!(
            r#"{{"kind":"piece","pieceId":{piece},"pieceTitle":"{title}","tonality":{tonality},"tonalitySource":{source},"tonalityEvidence":{evidence}{reason}}}"#
        )
    };
    let with_key = piece_line(
        r#"{"tonic":"C","mode":"minor"}"#,
        r#""https://www.wikidata.org/wiki/Q188709""#,
        r#""P826 = C minor""#,
        "",
    );
    let lines = vec![
        with_key.clone(),
        format!(
            r#"{{"kind":"part","pieceId":{piece},"partKey":"piece-parts-integration:notation-i","partName":"I. Allegro con brio","tonality":{{"tonic":"C","mode":"minor"}},"tonalitySource":"https://imslp.org/wiki/x","tonalityEvidence":"Allegro con brio ({{{{K|c}}}})","meter":{{"beats":2,"unit":4,"symbol":null}},"meterSource":"https://archive.org/download/x/x.pdf","meterSourceKind":"score","meterEvidence":"p.1: 2/4"}}"#
        ),
        format!(
            r#"{{"kind":"part","pieceId":{piece},"partKey":"piece-parts-integration:notation-ii","partName":"II. Andante con moto","tonality":null,"tonalitySource":null,"tonalityEvidence":null,"tonalityNullReason":"출처 없음","meter":{{"beats":4,"unit":4,"symbol":"common"}},"meterSource":"https://archive.org/download/x/x.pdf","meterSourceKind":"score","meterEvidence":"p.31: C"}}"#
        ),
        format!(
            r#"{{"kind":"part","pieceId":{piece},"partKey":"piece-parts-integration:notation-iii","partName":"III. Scherzo","tonality":null,"tonalitySource":null,"tonalityEvidence":null,"tonalityNullReason":"출처 없음","meter":null,"meterSource":null,"meterSourceKind":null,"meterEvidence":null,"meterNullReason":"출처 없음"}}"#
        ),
        // 다른 DB 에 없는 작품, 이름이 바뀐 악장은 건너뛴다
        format!(
            r#"{{"kind":"piece","pieceId":{},"pieceTitle":"없는 작품","tonality":null,"tonalitySource":null,"tonalityEvidence":null,"nullReason":"없음"}}"#,
            i32::MAX
        ),
        format!(
            r#"{{"kind":"part","pieceId":{piece},"partKey":"piece-parts-integration:notation-i","partName":"I. Allegro","tonality":null,"tonalitySource":null,"tonalityEvidence":null,"tonalityNullReason":"x","meter":null,"meterSource":null,"meterSourceKind":null,"meterEvidence":null,"meterNullReason":"x"}}"#
        )
        .replace("notation-i\"", "notation-x\""),
    ];

    let dry = load_notation(&pool, &lines, true).await;
    assert_eq!(dry.planned_piece_tonalities.inserted, 1);
    assert_eq!(dry.planned_part_notations.inserted, 2);
    assert_eq!(
        dry.planned_part_notations.unchanged, 1,
        "둘 다 없는 악장은 행이 없다"
    );
    assert_eq!(dry.piece_tonalities.inserted, 0, "dry-run 은 쓰지 않는다");
    assert_eq!(
        dry.skipped
            .iter()
            .map(|skip| skip.reason)
            .collect::<Vec<_>>(),
        vec!["PIECE_NOT_FOUND", "PART_NOT_FOUND"]
    );
    assert_eq!(notation_rows(&pool, piece).await, (0, 0));

    let applied = load_notation(&pool, &lines, false).await;
    assert_eq!(applied.piece_tonalities.inserted, 1);
    assert_eq!(applied.part_notations.inserted, 2);
    assert_eq!(notation_rows(&pool, piece).await, (1, 2));
    let again = load_notation(&pool, &lines, true).await;
    assert_eq!(again.planned_piece_tonalities.unchanged, 1);
    assert_eq!(again.planned_part_notations.unchanged, 3);
    assert_eq!(
        again.planned_part_notations.inserted + again.planned_part_notations.updated,
        0,
        "같은 입력을 다시 넣으면 바뀌는 것이 없다"
    );

    // 이름이 바뀐 악장은 건너뛴다
    let renamed = lines[1].replace("I. Allegro con brio", "I. Allegro");
    let report = load_notation(&pool, &[renamed], true).await;
    assert_eq!(report.skipped[0].reason, "PART_NAME_CHANGED");

    // 응답: 작품 상세·악장 목록
    let single = PieceRepository::find_by_id(&pool, piece)
        .await
        .expect("작품")
        .expect("있는 작품");
    let json = serde_json::to_value(&single).expect("직렬화");
    assert_eq!(
        json["tonality"],
        serde_json::json!({ "tonic": "C", "mode": "minor" })
    );
    assert!(
        json.get("tonalityTonic").is_none(),
        "DB 칸은 내보내지 않는다"
    );
    let parts = PieceRepository::find_parts(&pool, piece)
        .await
        .expect("악장");
    let parts_json = serde_json::to_value(&parts).expect("직렬화");
    assert_eq!(
        parts_json[0]["tonality"],
        serde_json::json!({ "tonic": "C", "mode": "minor" })
    );
    assert_eq!(
        parts_json[0]["meter"],
        serde_json::json!({ "beats": 2, "unit": 4, "symbol": null })
    );
    assert_eq!(parts_json[1]["tonality"], serde_json::Value::Null);
    assert_eq!(
        parts_json[1]["meter"],
        serde_json::json!({ "beats": 4, "unit": 4, "symbol": "common" })
    );
    assert_eq!(parts_json[2]["tonality"], serde_json::Value::Null);
    assert_eq!(parts_json[2]["meter"], serde_json::Value::Null);

    // 목록 응답(작곡가 작품)은 조성을 읽지 않으므로 칸을 싣지 않는다
    let listed = PieceRepository::find_by_composer_id(&pool, composer)
        .await
        .expect("작품 목록");
    let listed_json = serde_json::to_value(&listed).expect("직렬화");
    assert!(listed_json[0].get("tonality").is_none());

    // 비교 카탈로그도 작품 조성을 싣는다
    let sector_id = sqlx::query(
        "INSERT INTO performance_sectors (piece_id, sector_name, editorial_status)
         VALUES (?, '조성 통합 구간', 'EDITOR_REVIEWED')",
    )
    .bind(piece)
    .execute(&pool)
    .await
    .expect("구간")
    .last_insert_id() as i32;
    for index in 1..=3 {
        insert_ready_performance(&pool, piece, sector_id, index).await;
    }
    let catalog = ComparisonRepository::find_public_pieces(&pool, Some(composer), 0, 50)
        .await
        .expect("비교 카탈로그");
    let catalog_json = serde_json::to_value(&catalog).expect("직렬화");
    assert_eq!(
        catalog_json[0]["tonality"],
        serde_json::json!({ "tonic": "C", "mode": "minor" })
    );
    assert!(catalog_json[0].get("tonalityMode").is_none());

    // 값을 null 로 바꾸면 행을 지우고 응답은 null 이다
    let cleared = piece_line("null", "null", "null", r#","nullReason":"출처 다시 봄""#);
    let report = load_notation(&pool, &[cleared], false).await;
    assert_eq!(report.piece_tonalities.deleted, 1);
    let single = PieceRepository::find_by_id(&pool, piece)
        .await
        .expect("작품")
        .expect("있는 작품");
    let json = serde_json::to_value(&single).expect("직렬화");
    assert_eq!(json["tonality"], serde_json::Value::Null);
    let catalog = ComparisonRepository::find_public_pieces(&pool, Some(composer), 0, 50)
        .await
        .expect("비교 카탈로그");
    assert_eq!(catalog[0].tonality, None);

    // DB 제약: 기호는 4/4·2/2 에만, 출처 없는 값은 못 넣는다
    let first_part: u64 = sqlx::query_scalar(
        "SELECT id FROM piece_parts WHERE piece_id = ? AND part_key = 'piece-parts-integration:notation-iii'",
    )
    .bind(piece)
    .fetch_one(&pool)
    .await
    .expect("악장 id");
    for sql in [
        "INSERT INTO piece_part_notations (piece_part_id, meter_beats, meter_unit, meter_symbol, meter_source_url)
         VALUES (?, 3, 4, 'common', 'https://x')",
        "INSERT INTO piece_part_notations (piece_part_id, tonic, key_mode) VALUES (?, 'C', 'major')",
        "INSERT INTO piece_part_notations (piece_part_id, tonic, key_mode, tonality_source_url)
         VALUES (?, 'c', 'major', 'https://x')",
        "INSERT INTO piece_part_notations (piece_part_id) VALUES (?)",
        "INSERT INTO piece_part_notations (piece_part_id, meter_beats, meter_unit) VALUES (?, 3, 4)",
        "INSERT INTO piece_part_notations (piece_part_id, meter_beats, meter_source_url)
         VALUES (?, 3, 'https://x')",
        "INSERT INTO piece_part_notations (piece_part_id, tonic, tonality_source_url)
         VALUES (?, 'C', 'https://x')",
    ] {
        assert!(
            sqlx::query(sql).bind(first_part).execute(&pool).await.is_err(),
            "제약이 막아야 함: {sql}"
        );
    }

    cleanup_performances(&pool).await;
    cleanup_composers(&pool, &format!("{NOTATION_EN}%")).await;
}
