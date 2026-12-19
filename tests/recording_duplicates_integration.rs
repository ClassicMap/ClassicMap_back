//! 중복 음반(recording_duplicates)이 앨범 목록에서 빠지고 직접 조회는 그대로인지 본다.
//! 운영 사본에 202612190030 을 넣은 DB 가 필요하다: scripts/test_recording_duplicates.sh

use std::collections::HashSet;
use ClassicMap_back::{
    db,
    recording::browse::{find_browse, find_labels, find_new_for_user, BrowseFilter, BrowseSort},
    recording::repository::RecordingRepository,
};

const LOSER: i32 = 8086;
const WINNER: i32 = 6178;
const PAGE: i64 = 60;

async fn pool() -> db::DbPool {
    db::connect_pool().await.expect("DB 연결")
}

async fn scalar(pool: &db::DbPool, sql: &str) -> i64 {
    sqlx::query_scalar::<_, i64>(sql)
        .fetch_one(pool)
        .await
        .expect(sql)
}

async fn hidden_ids(pool: &db::DbPool) -> HashSet<i32> {
    sqlx::query_scalar::<_, i32>("SELECT recording_id FROM recording_duplicates")
        .fetch_all(pool)
        .await
        .expect("중복 표")
        .into_iter()
        .collect()
}

/// offset 으로 끝까지 넘겨 모은 id. 겹친 id 가 있으면 실패한다.
async fn walk(pool: &db::DbPool, filter: &BrowseFilter<'_>) -> Vec<i32> {
    let mut ids = Vec::new();
    let mut seen = HashSet::new();
    let mut offset = 0;
    loop {
        let page = find_browse(pool, filter, offset, PAGE)
            .await
            .expect("browse");
        for item in &page {
            assert!(seen.insert(item.id), "페이지 사이에 {} 가 겹침", item.id);
            ids.push(item.id);
        }
        if (page.len() as i64) < PAGE {
            return ids;
        }
        offset += PAGE;
    }
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_recording_duplicates.sh"]
async fn browse_pages_hide_duplicates_and_add_up() {
    let pool = pool().await;
    let hidden = hidden_ids(&pool).await;
    assert!(hidden.contains(&LOSER));
    let total = scalar(&pool, "SELECT COUNT(*) FROM recordings").await;
    let visible = total - hidden.len() as i64;

    for sort in [BrowseSort::Release, BrowseSort::Title] {
        let ids = walk(
            &pool,
            &BrowseFilter {
                sort: Some(sort),
                ..BrowseFilter::default()
            },
        )
        .await;
        assert_eq!(ids.len() as i64, visible, "{sort:?} 총개수");
        assert!(ids.iter().all(|id| !hidden.contains(id)), "{sort:?}");
        assert!(ids.contains(&WINNER));
        println!(
            "browse {sort:?}: {} 줄 = 전체 {total} - 중복 {}, 페이지 {}",
            ids.len(),
            hidden.len(),
            (ids.len() as i64 + PAGE - 1) / PAGE
        );
    }

    // 남은 목록에 같은 Apple 앨범이 두 번 나오지 않는다
    let same_album_twice = scalar(
        &pool,
        "SELECT COUNT(*) FROM (
             SELECT r.apple_music_id FROM recordings r
             WHERE r.apple_music_id IS NOT NULL AND TRIM(r.apple_music_id) <> ''
               AND NOT EXISTS (SELECT 1 FROM recording_duplicates d WHERE d.recording_id = r.id)
             GROUP BY r.apple_music_id HAVING COUNT(*) > 1) x",
    )
    .await;
    assert_eq!(same_album_twice, 0);
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_recording_duplicates.sh"]
async fn search_artist_and_labels_hide_duplicates() {
    let pool = pool().await;
    let hidden = hidden_ids(&pool).await;

    let searched = walk(
        &pool,
        &BrowseFilter {
            query: Some("Berlioz: Requiem"),
            ..BrowseFilter::default()
        },
    )
    .await;
    assert!(searched.contains(&WINNER), "{searched:?}");
    assert!(!searched.contains(&LOSER), "{searched:?}");

    // 중복 행의 연주자마다 남긴 앨범이 연주자 필터·연주자 앨범 목록에 나온다
    let pairs = sqlx::query_as::<_, (i32, i32, i32)>(
        "SELECT d.recording_id, d.canonical_recording_id, r.artist_id
         FROM recording_duplicates d JOIN recordings r ON r.id = d.recording_id
         ORDER BY d.recording_id LIMIT 40",
    )
    .fetch_all(&pool)
    .await
    .expect("짝");
    assert!(!pairs.is_empty());
    for (loser, winner, artist) in pairs {
        let by_filter = walk(
            &pool,
            &BrowseFilter {
                artist: Some(artist),
                ..BrowseFilter::default()
            },
        )
        .await;
        assert!(
            by_filter.contains(&winner),
            "연주자 {artist} 필터에 {winner} 없음"
        );
        assert!(!by_filter.contains(&loser));
        let by_artist = RecordingRepository::find_by_artist(&pool, artist)
            .await
            .expect("연주자 앨범");
        assert!(by_artist.iter().any(|r| r.id == winner));
        assert!(by_artist.iter().all(|r| !hidden.contains(&r.id)));
    }

    let labels = find_labels(&pool, 100_000).await.expect("레이블");
    let label_sum: i64 = labels.iter().map(|l| l.album_count).sum();
    let expected = scalar(
        &pool,
        "SELECT COUNT(*) FROM recordings r WHERE r.label IS NOT NULL AND TRIM(r.label) <> ''
           AND NOT EXISTS (SELECT 1 FROM recording_duplicates d WHERE d.recording_id = r.id)",
    )
    .await;
    assert_eq!(label_sum, expected);
    println!("레이블 {} 개, 앨범 수 합 {label_sum}", labels.len());

    let all = RecordingRepository::find_all(&pool)
        .await
        .expect("GET /recordings");
    let total = scalar(&pool, "SELECT COUNT(*) FROM recordings").await;
    assert_eq!(all.len() as i64, total - hidden.len() as i64);
    assert!(all.iter().all(|r| !hidden.contains(&r.id)));
    println!("GET /recordings {} 줄", all.len());
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_recording_duplicates.sh"]
async fn direct_lookup_of_duplicate_still_answers_itself() {
    let pool = pool().await;
    let loser = RecordingRepository::find_by_id(&pool, LOSER)
        .await
        .expect("상세")
        .expect("8086 은 지우지 않음");
    let winner = RecordingRepository::find_by_id(&pool, WINNER)
        .await
        .expect("상세")
        .expect("6178 있음");
    assert_eq!(loser.id, LOSER);
    assert_eq!(loser.title, winner.title);
    assert_eq!(loser.apple_music_id, winner.apple_music_id);
    assert_eq!(loser.upc, winner.upc);
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_recording_duplicates.sh"]
async fn new_albums_for_user_hide_duplicates() {
    // 사본에는 사용자 줄이 없다. 가짜 사용자 하나가 중복 행 연주자를 담은 것으로 하고 끝나면 지운다.
    const FAKE_USER: i32 = 2_000_000_001;
    let pool = pool().await;
    let (loser, winner, artist) = sqlx::query_as::<_, (i32, i32, i32)>(
        "SELECT d.recording_id, d.canonical_recording_id, l.artist_id
         FROM recording_duplicates d
         JOIN recordings l ON l.id = d.recording_id
         JOIN recordings w ON w.id = d.canonical_recording_id
         WHERE w.release_date >= '1950-01-01'
         ORDER BY d.recording_id LIMIT 1",
    )
    .fetch_one(&pool)
    .await
    .expect("짝");
    sqlx::query("INSERT INTO user_favorite_artists (user_id, artist_id) VALUES (?, ?)")
        .bind(FAKE_USER)
        .bind(artist)
        .execute(&pool)
        .await
        .expect("가짜 담기");
    let found = find_new_for_user(&pool, FAKE_USER, 36_500, 0, 60_000).await;
    sqlx::query("DELETE FROM user_favorite_artists WHERE user_id = ?")
        .bind(FAKE_USER)
        .execute(&pool)
        .await
        .expect("가짜 지우기");
    let ids: Vec<i32> = found.expect("새 앨범").into_iter().map(|r| r.id).collect();
    assert!(ids.contains(&winner), "{winner} 없음: {ids:?}");
    assert!(!ids.contains(&loser));
    println!(
        "/me/recordings/new 연주자 {artist}: {} 줄, {winner} 있음·{loser} 없음",
        ids.len()
    );
}
