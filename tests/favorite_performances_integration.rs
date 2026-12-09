use ClassicMap_back::{
    db,
    user::service::{UserService, FAVORITE_PERFORMANCE_NOT_FOUND},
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
