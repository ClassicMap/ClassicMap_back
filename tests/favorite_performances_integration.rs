use ClassicMap_back::{
    db,
    user::{
        model,
        service::{UserService, FAVORITE_PERFORMANCE_NOT_FOUND},
    },
};

const CLERK_ID: &str = "favorite-performances-integration";

async fn exec(pool: &db::DbPool, sql: &str) -> u64 {
    sqlx::query(sql)
        .execute(pool)
        .await
        .unwrap_or_else(|e| panic!("{sql}: {e}"))
        .last_insert_id()
}

/// 작품 A: 구간 둘(순서 2·1), 원본 넷이 두 구간 모두에 올라 공개된다. 원본 넷째(index 3)는 DRAFT 라 공개되지 않는다.
/// 공개 구간은 주 연주자 3명 이상이어야 해서, 하나를 내려도 셋이 남게 넷을 둔다.
/// 작품 B: 구간 없음. 돌려주는 값은 (작품 A, 작품 B, 원본 다섯, 구간[순서2, 순서1])
async fn seed(pool: &db::DbPool) -> (i32, i32, Vec<u64>, [i32; 2]) {
    let composer = exec(
        pool,
        "INSERT INTO composers (name, english_name) VALUES ('라흐마니노프', 'Rachmaninoff')",
    )
    .await;
    let piece_a = exec(
        pool,
        &format!(
            "INSERT INTO pieces (composer_id, title, title_en) VALUES ({composer}, '피아노 협주곡 2번', 'Piano Concerto No. 2')"
        ),
    )
    .await as i32;
    let piece_b = exec(
        pool,
        &format!("INSERT INTO pieces (composer_id, title) VALUES ({composer}, '전주곡')"),
    )
    .await as i32;
    let second = exec(
        pool,
        &format!(
            "INSERT INTO performance_sectors (piece_id, sector_name, display_order) VALUES ({piece_a}, '3악장', 2)"
        ),
    )
    .await as i32;
    let first = exec(
        pool,
        &format!(
            "INSERT INTO performance_sectors (piece_id, sector_name, display_order) VALUES ({piece_a}, '1악장', 1)"
        ),
    )
    .await as i32;
    let conductor = exec(
        pool,
        "INSERT INTO artists (name, english_name) VALUES ('지휘자', 'Conductor')",
    )
    .await;

    let mut sources = Vec::new();
    for (index, name) in ["조성진", "임윤찬", "손열음", "초안", "백건우"]
        .iter()
        .enumerate()
    {
        let artist = exec(
            pool,
            &format!(
                "INSERT INTO artists (name, english_name, image_url) VALUES ('{name}', 'Artist {index}', 'https://img/{index}.jpg')"
            ),
        )
        .await;
        let source = exec(
            pool,
            &format!(
                "INSERT INTO performance_sources (provider, provider_video_id) VALUES ('youtube', 'video-{index}')"
            ),
        )
        .await;
        // 주 연주자가 아닌 크레딧을 순서 앞에 둔다. 담은 목록의 연주자는 주 연주자여야 한다
        exec(
            pool,
            &format!(
                "INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary, display_order)
                 VALUES ({source}, {conductor}, 'conductor', FALSE, 0), ({source}, {artist}, 'soloist', TRUE, 1)"
            ),
        )
        .await;
        let status = if index == 3 { "DRAFT" } else { "PUBLISHED" };
        for sector in [second, first] {
            let performance = exec(
                pool,
                &format!(
                    "INSERT INTO performances (piece_id, sector_id, artist_id, performance_source_id, start_ms, end_ms, publish_status)
                     VALUES ({piece_a}, {sector}, {artist}, {source}, 1000, 61000, '{status}')"
                ),
            )
            .await;
            exec(
                pool,
                &format!(
                    "INSERT INTO clip_assets (performance_id, status, public_url, is_current)
                     VALUES ({performance}, 'READY', 'https://clip/{performance}.mp4', TRUE)"
                ),
            )
            .await;
        }
        sources.push(source);
    }
    (piece_a, piece_b, sources, [second, first])
}

async fn performance_id(pool: &db::DbPool, sector: i32, source: u64) -> i32 {
    sqlx::query_scalar(
        "SELECT id FROM performances WHERE sector_id = ? AND performance_source_id = ?",
    )
    .bind(sector)
    .bind(source)
    .fetch_one(pool)
    .await
    .expect("연주 id")
}

async fn favorite_rows(pool: &db::DbPool, user_id: i32) -> i64 {
    sqlx::query_scalar("SELECT COUNT(*) FROM user_favorite_performances WHERE user_id = ?")
        .bind(user_id)
        .fetch_one(pool)
        .await
        .expect("행 수")
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_favorite_performances.sh"]
async fn favorite_performance_follows_piece_and_source() {
    let pool = db::connect_pool().await.expect("DB 연결");
    let (piece_a, piece_b, sources, [second, first]) = seed(&pool).await;
    let user_id = exec(
        &pool,
        &format!("INSERT INTO users (clerk_id) VALUES ('{CLERK_ID}')"),
    )
    .await as i32;
    let cho = sources[0];

    // 두 번 담아도 한 행
    for _ in 0..2 {
        UserService::add_favorite_performance(&pool, user_id, piece_a, cho)
            .await
            .expect("담기");
    }
    assert_eq!(favorite_rows(&pool, user_id).await, 1);

    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed.len(), 1);
    let item = &listed[0];
    assert_eq!((item.piece_id, item.source_id), (piece_a, cho));
    assert_eq!(item.piece_title, "피아노 협주곡 2번");
    assert_eq!(item.piece_title_en.as_deref(), Some("Piano Concerto No. 2"));
    assert_eq!(item.composer_name, "라흐마니노프");
    // 비교 화면 primaryCredit 과 같이 주 연주자를 고른다
    assert_eq!(item.artist_name.as_deref(), Some("조성진"));
    assert_eq!(item.artist_image_url.as_deref(), Some("https://img/0.jpg"));
    // 여는 구간은 순서가 가장 앞인 공개 구간
    assert!(item.available);
    assert_eq!(item.sector_id, Some(first));
    assert_eq!(
        item.performance_id,
        Some(performance_id(&pool, first, cho).await)
    );

    // 비교 화면에 없는 쌍은 담지 않는다
    let draft = UserService::add_favorite_performance(&pool, user_id, piece_a, sources[3]).await;
    assert_eq!(draft.unwrap_err(), FAVORITE_PERFORMANCE_NOT_FOUND);
    let other_piece = UserService::add_favorite_performance(&pool, user_id, piece_b, cho).await;
    assert_eq!(other_piece.unwrap_err(), FAVORITE_PERFORMANCE_NOT_FOUND);
    let zero = UserService::add_favorite_performance(&pool, user_id, piece_a, 0).await;
    assert!(zero.unwrap_err().contains("must be positive"));
    assert_eq!(favorite_rows(&pool, user_id).await, 1);

    // 앞 구간만 내려가면 다음 구간을 연다
    exec(
        &pool,
        &format!(
            "UPDATE performances SET publish_status = 'RETIRED' WHERE sector_id = {first} AND performance_source_id = {cho}"
        ),
    )
    .await;
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed[0].sector_id, Some(second));
    assert_eq!(
        listed[0].performance_id,
        Some(performance_id(&pool, second, cho).await)
    );

    // 모두 내려가면 목록에 남되 「내려간 연주」다
    exec(
        &pool,
        &format!("UPDATE performances SET publish_status = 'RETIRED' WHERE performance_source_id = {cho}"),
    )
    .await;
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed.len(), 1);
    assert!(!listed[0].available);
    assert_eq!(listed[0].performance_id, None);
    assert_eq!(listed[0].sector_id, None);
    assert_eq!(listed[0].artist_name.as_deref(), Some("조성진"));
    // 내려간 연주는 새로 담지 못하지만 뺄 수는 있다
    let retired = UserService::add_favorite_performance(&pool, user_id, piece_a, cho).await;
    assert_eq!(retired.unwrap_err(), FAVORITE_PERFORMANCE_NOT_FOUND);
    let removed = UserService::delete_favorite_performance(&pool, user_id, piece_a, cho)
        .await
        .expect("빼기");
    assert_eq!(removed, 1);
    assert_eq!(favorite_rows(&pool, user_id).await, 0);

    // 계정을 지우면 담은 연주도 지워진다
    for source in &sources[1..3] {
        UserService::add_favorite_performance(&pool, user_id, piece_a, *source)
            .await
            .expect("담기");
    }
    assert_eq!(favorite_rows(&pool, user_id).await, 2);
    UserService::delete_account(&pool, user_id, CLERK_ID)
        .await
        .expect("계정 삭제");
    assert_eq!(favorite_rows(&pool, user_id).await, 0);
}

const SUPERSEDE_CLERK_ID: &str = "favorite-performances-supersede";

/// 공개 연주 하나(클립 포함)를 넣고 id 를 돌려준다
async fn add_performance(
    pool: &db::DbPool,
    piece: i32,
    sector: i32,
    artist: u64,
    source: u64,
) -> i32 {
    let performance = exec(
        pool,
        &format!(
            "INSERT INTO performances (piece_id, sector_id, artist_id, performance_source_id, start_ms, end_ms)
             VALUES ({piece}, {sector}, {artist}, {source}, 1000, 61000)"
        ),
    )
    .await;
    exec(
        pool,
        &format!(
            "INSERT INTO clip_assets (performance_id, status, public_url, is_current)
             VALUES ({performance}, 'READY', 'https://clip/{performance}.mp4', TRUE)"
        ),
    )
    .await;
    performance as i32
}

async fn add_source(pool: &db::DbPool, video: &str, artist: u64) -> u64 {
    let source = exec(
        pool,
        &format!(
            "INSERT INTO performance_sources (provider, provider_video_id) VALUES ('youtube', '{video}')"
        ),
    )
    .await;
    exec(
        pool,
        &format!(
            "INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary, display_order)
             VALUES ({source}, {artist}, 'soloist', TRUE, 0)"
        ),
    )
    .await;
    source
}

async fn add_artist(pool: &db::DbPool, name: &str) -> u64 {
    exec(
        pool,
        &format!("INSERT INTO artists (name) VALUES ('{name}')"),
    )
    .await
}

/// 원본을 바꿔 퇴역시킨다(retire_performances 와 같은 모양: RETIRED + superseded_by)
async fn supersede(pool: &db::DbPool, older: i32, newer: i32) {
    exec(
        pool,
        &format!(
            "UPDATE performances SET publish_status = 'RETIRED', superseded_by_performance_id = {newer} WHERE id = {older}"
        ),
    )
    .await;
}

#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_favorite_performances.sh"]
async fn favorite_performance_follows_same_artist_replacement() {
    let pool = db::connect_pool().await.expect("DB 연결");
    let composer = exec(&pool, "INSERT INTO composers (name) VALUES ('쇼팽')").await;
    let piece = exec(
        &pool,
        &format!(
            "INSERT INTO pieces (composer_id, title) VALUES ({composer}, '피아노 협주곡 1번')"
        ),
    )
    .await as i32;
    let sector = exec(
        &pool,
        &format!(
            "INSERT INTO performance_sectors (piece_id, sector_name, display_order) VALUES ({piece}, '1악장', 1)"
        ),
    )
    .await as i32;
    let zimerman = add_artist(&pool, "짐머만").await;
    let others = [
        add_artist(&pool, "아르헤리치").await,
        add_artist(&pool, "폴리니").await,
        add_artist(&pool, "조성진").await,
    ];
    // 짐머만의 같은 녹음: 옛 업로드 → 새 업로드 → 더 새 업로드(사슬 두 단계)
    let old_upload = add_source(&pool, "zimerman-old", zimerman).await;
    let old_performance = add_performance(&pool, piece, sector, zimerman, old_upload).await;
    for (index, artist) in others.iter().enumerate() {
        let source = add_source(&pool, &format!("other-{index}"), *artist).await;
        add_performance(&pool, piece, sector, *artist, source).await;
    }
    let user_id = exec(
        &pool,
        &format!("INSERT INTO users (clerk_id) VALUES ('{SUPERSEDE_CLERK_ID}')"),
    )
    .await as i32;
    UserService::add_favorite_performance(&pool, user_id, piece, old_upload)
        .await
        .expect("옛 업로드 담기");
    let saved_at = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록")[0]
        .created_at
        .clone();

    let middle_upload = add_source(&pool, "zimerman-middle", zimerman).await;
    let middle_performance = add_performance(&pool, piece, sector, zimerman, middle_upload).await;
    supersede(&pool, old_performance, middle_performance).await;
    let new_upload = add_source(&pool, "zimerman-new", zimerman).await;
    let new_performance = add_performance(&pool, piece, sector, zimerman, new_upload).await;
    supersede(&pool, middle_performance, new_performance).await;

    // 저장된 행은 옛 업로드 그대로, 목록은 새 업로드를 연다
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed.len(), 1);
    assert!(listed[0].available);
    assert_eq!(listed[0].source_id, new_upload);
    assert_eq!(listed[0].performance_id, Some(new_performance));
    assert_eq!(listed[0].sector_id, Some(sector));
    assert_eq!(listed[0].artist_name.as_deref(), Some("짐머만"));
    assert_eq!(listed[0].created_at, saved_at);
    let stored: u64 = sqlx::query_scalar(
        "SELECT performance_source_id FROM user_favorite_performances WHERE user_id = ?",
    )
    .bind(user_id)
    .fetch_one(&pool)
    .await
    .expect("저장된 원본");
    assert_eq!(stored, old_upload);

    // 새 업로드도 담으면 목록에서는 하나로 합친다
    UserService::add_favorite_performance(&pool, user_id, piece, new_upload)
        .await
        .expect("새 업로드 담기");
    assert_eq!(favorite_rows(&pool, user_id).await, 2);
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed.len(), 1);
    assert_eq!(listed[0].source_id, new_upload);

    // 새 원본을 빼면 그 원본으로 보이던 옛 원본 행도 함께 빠진다
    UserService::delete_favorite_performance(&pool, user_id, piece, new_upload)
        .await
        .expect("빼기");
    assert_eq!(favorite_rows(&pool, user_id).await, 0);

    // 연주자가 바뀐 교체는 따라가지 않고 내려간 연주로 둔다
    let swapped_in = add_artist(&pool, "임윤찬").await;
    let swap_source = add_source(&pool, "swap-new", swapped_in).await;
    let swap_performance = add_performance(&pool, piece, sector, swapped_in, swap_source).await;
    let argerich_source: u64 = sqlx::query_scalar(
        "SELECT performance_source_id FROM performances WHERE artist_id = ? LIMIT 1",
    )
    .bind(others[0])
    .fetch_one(&pool)
    .await
    .expect("아르헤리치 원본");
    UserService::add_favorite_performance(&pool, user_id, piece, argerich_source)
        .await
        .expect("아르헤리치 담기");
    let argerich_performance: i32 =
        sqlx::query_scalar("SELECT id FROM performances WHERE performance_source_id = ?")
            .bind(argerich_source)
            .fetch_one(&pool)
            .await
            .expect("아르헤리치 연주");
    supersede(&pool, argerich_performance, swap_performance).await;
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed.len(), 1);
    assert!(!listed[0].available);
    assert_eq!(listed[0].source_id, argerich_source);
    assert_eq!(listed[0].artist_name.as_deref(), Some("아르헤리치"));

    // 같은 연주자 원본끼리 서로를 가리키는 고리여도 멈추고 내려간 연주로 둔다
    let ring_a = add_source(&pool, "ring-a", others[1]).await;
    let ring_a_performance = add_performance(&pool, piece, sector, others[1], ring_a).await;
    let ring_b = add_source(&pool, "ring-b", others[1]).await;
    let ring_b_performance = add_performance(&pool, piece, sector, others[1], ring_b).await;
    UserService::add_favorite_performance(&pool, user_id, piece, ring_a)
        .await
        .expect("고리 담기");
    supersede(&pool, ring_a_performance, ring_b_performance).await;
    supersede(&pool, ring_b_performance, ring_a_performance).await;
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("고리 목록");
    let ring = listed
        .iter()
        .find(|item| item.source_id == ring_a)
        .expect("고리 원본 줄");
    assert!(!ring.available);
}

/// #128 모양: 후임 연주 없이 `source_replaced` 로 내린 옛 업로드. 같은 구간의 같은 연주자 원본이 하나면 따라간다
#[tokio::test]
#[ignore = "격리 MySQL 에서 실행: scripts/test_favorite_performances.sh"]
async fn favorite_performance_follows_pointerless_source_replaced() {
    let pool = db::connect_pool().await.expect("DB 연결");
    let composer = exec(
        &pool,
        "INSERT INTO composers (name) VALUES ('라흐마니노프')",
    )
    .await;
    let piece = exec(
        &pool,
        &format!(
            "INSERT INTO pieces (composer_id, title) VALUES ({composer}, '피아노 협주곡 2번')"
        ),
    )
    .await as i32;
    let mut sectors = Vec::new();
    for (order, name) in [(1, "1악장 도입"), (2, "2악장")] {
        sectors.push(
            exec(
                &pool,
                &format!(
                    "INSERT INTO performance_sectors (piece_id, sector_name, display_order) VALUES ({piece}, '{name}', {order})"
                ),
            )
            .await as i32,
        );
    }
    // 두 구간 모두 공개되게 다른 연주자 셋
    for name in ["조성진", "페도로바", "유자 왕"] {
        let artist = add_artist(&pool, name).await;
        let source = add_source(&pool, &format!("full-{name}"), artist).await;
        for sector in &sectors {
            add_performance(&pool, piece, *sector, artist, source).await;
        }
    }
    let user_id = exec(
        &pool,
        "INSERT INTO users (clerk_id) VALUES ('favorite-performances-pointerless')",
    )
    .await as i32;

    // 짐머만: 1악장 트랙뿐인 옛 업로드 → 전곡 업로드. retire.jsonl 처럼 후임 연주 없이 내린다
    let zimerman = add_artist(&pool, "짐머만").await;
    let one_track = add_source(&pool, "zimerman-mv1", zimerman).await;
    let one_track_performance =
        add_performance(&pool, piece, sectors[0], zimerman, one_track).await;
    UserService::add_favorite_performance(&pool, user_id, piece, one_track)
        .await
        .expect("옛 업로드 담기");
    let full = add_source(&pool, "zimerman-full", zimerman).await;
    let full_first = add_performance(&pool, piece, sectors[0], zimerman, full).await;
    add_performance(&pool, piece, sectors[1], zimerman, full).await;
    exec(
        &pool,
        &format!(
            "UPDATE performances SET publish_status = 'RETIRED', retire_reason = 'source_replaced' WHERE id = {one_track_performance}"
        ),
    )
    .await;
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(listed.len(), 1);
    assert!(listed[0].available);
    assert_eq!(listed[0].source_id, full);
    assert_eq!(listed[0].performance_id, Some(full_first));

    // 같은 구간에 같은 연주자 원본이 둘이면 어느 것인지 몰라 내려간 연주로 둔다
    let trifonov = add_artist(&pool, "트리포노프").await;
    let trifonov_old = add_source(&pool, "trifonov-mv1", trifonov).await;
    let trifonov_old_performance =
        add_performance(&pool, piece, sectors[0], trifonov, trifonov_old).await;
    UserService::add_favorite_performance(&pool, user_id, piece, trifonov_old)
        .await
        .expect("트리포노프 담기");
    for video in ["trifonov-a", "trifonov-b"] {
        let source = add_source(&pool, video, trifonov).await;
        add_performance(&pool, piece, sectors[0], trifonov, source).await;
    }
    exec(
        &pool,
        &format!(
            "UPDATE performances SET publish_status = 'RETIRED', retire_reason = 'source_replaced' WHERE id = {trifonov_old_performance}"
        ),
    )
    .await;
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    let trifonov_row = listed
        .iter()
        .find(|item| item.source_id == trifonov_old)
        .expect("트리포노프 줄");
    assert!(!trifonov_row.available);

    // 두 구간 중 한 구간만 바뀐 옛 원본은 따로 살아 있다. 새 원본을 빼도 옛 원본 행은 남는다
    let kissin = add_artist(&pool, "키신").await;
    let kissin_old = add_source(&pool, "kissin-old", kissin).await;
    let kissin_old_first = add_performance(&pool, piece, sectors[0], kissin, kissin_old).await;
    add_performance(&pool, piece, sectors[1], kissin, kissin_old).await;
    let kissin_new = add_source(&pool, "kissin-new", kissin).await;
    let kissin_new_first = add_performance(&pool, piece, sectors[0], kissin, kissin_new).await;
    supersede(&pool, kissin_old_first, kissin_new_first).await;
    UserService::add_favorite_performance(&pool, user_id, piece, kissin_old)
        .await
        .expect("키신 옛 원본 담기");
    UserService::add_favorite_performance(&pool, user_id, piece, kissin_new)
        .await
        .expect("키신 새 원본 담기");
    let kissin_rows = |items: &[model::FavoritePerformanceItem]| {
        items
            .iter()
            .filter(|item| item.source_id == kissin_old || item.source_id == kissin_new)
            .count()
    };
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(kissin_rows(&listed), 2);
    UserService::delete_favorite_performance(&pool, user_id, piece, kissin_new)
        .await
        .expect("키신 새 원본 빼기");
    let listed = UserService::get_favorite_performances(&pool, user_id)
        .await
        .expect("목록");
    assert_eq!(kissin_rows(&listed), 1);
    assert!(listed
        .iter()
        .any(|item| item.source_id == kissin_old && item.available));
}
