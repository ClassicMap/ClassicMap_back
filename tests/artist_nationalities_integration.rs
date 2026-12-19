//! 연주자 국적 여러 개·수상 근거·부문 영어가 저장소(목록·상세·검색)에서 나가는지 본다.
//! 운영 사본에 202612190007~202612190012 을 넣은 DB 가 필요하다: scripts/test_award_nation.sh

use ClassicMap_back::{
    artist::model::{CreateArtist, UpdateArtist},
    artist::repository::ArtistRepository,
    db,
};

async fn pool() -> db::DbPool {
    db::connect_pool().await.expect("DB 연결")
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_award_nation.sh"]
async fn detail_has_nationalities_and_award_evidence() {
    let pool = pool().await;

    let argerich = ArtistRepository::find_by_id_with_awards(&pool, 204)
        .await
        .expect("상세")
        .expect("204 있음");
    assert_eq!(argerich.artist.nationalities, ["AR", "CH"]);
    assert_eq!(argerich.artist.nationality, "아르헨티나");
    assert!(!argerich.awards.is_empty());
    assert!(argerich
        .awards
        .iter()
        .all(|a| a.evidence_url.is_some() && a.verified_at.is_some()));
    let grammy = argerich
        .awards
        .iter()
        .find(|a| a.award_name == "그래미상")
        .expect("그래미 줄");
    assert!(grammy.category_en.is_some());

    let json = serde_json::to_value(&argerich).expect("직렬화");
    assert_eq!(json["nationalities"], serde_json::json!(["AR", "CH"]));
    let award = json["awards"]
        .as_array()
        .and_then(|a| a.iter().find(|x| x["awardName"] == "그래미상"))
        .expect("그래미 줄 JSON");
    for key in ["evidenceUrl", "verifiedAt", "categoryEn"] {
        assert!(award[key].is_string(), "{key}: {award}");
    }
    println!("204 awards[그래미] = {award}");

    for (id, want) in [
        (186, vec!["KR"]),
        (244, vec!["KR"]),
        (206, vec!["RU", "IL", "GB"]),
    ] {
        let artist = ArtistRepository::find_by_id(&pool, id)
            .await
            .expect("상세")
            .expect("있음");
        assert_eq!(artist.nationalities, want, "{id}");
        println!(
            "{id} {} nationalities = {:?}",
            artist.name, artist.nationalities
        );
    }

    // International 이던 228 은 0012 로 Canada·["CA"]
    let liu = ArtistRepository::find_by_id(&pool, 228)
        .await
        .expect("상세")
        .expect("228 있음");
    assert_eq!(liu.nationality, "Canada");
    assert_eq!(liu.nationalities, ["CA"]);

    // 국적 칸이 옛 국가(소련)라 표에 줄이 없는 연주자는 빈 배열
    let oistrakh = ArtistRepository::find_by_id(&pool, 495)
        .await
        .expect("상세")
        .expect("495 있음");
    assert!(oistrakh.nationalities.is_empty());
    let json = serde_json::to_value(&oistrakh).expect("직렬화");
    assert_eq!(json["nationalities"], serde_json::json!([]));
    assert_eq!(json["nationality"], "소련");
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_award_nation.sh"]
async fn list_and_search_have_nationalities() {
    let pool = pool().await;

    let list = ArtistRepository::find_all(&pool, 0, 100)
        .await
        .expect("목록");
    assert_eq!(list.len(), 100);
    assert!(list.iter().filter(|a| !a.nationalities.is_empty()).count() > 90);
    assert!(list
        .iter()
        .all(|a| a.nationalities.iter().all(|c| c.len() == 2)));

    let found =
        ArtistRepository::search_artists_by_text(&pool, Some("아르헤리치"), None, None, 0, 5)
            .await
            .expect("검색");
    let argerich = found.iter().find(|a| a.id == 204).expect("검색에 204");
    assert_eq!(argerich.nationalities, ["AR", "CH"]);
}

async fn sources(pool: &db::DbPool, id: i32) -> Vec<String> {
    sqlx::query_scalar(
        "SELECT CAST(CONCAT(country_code, ':', display_order, ':', source) AS CHAR CHARACTER SET utf8mb4)
         FROM artist_nationalities WHERE artist_id = ? ORDER BY display_order, country_code",
    )
    .bind(id)
    .fetch_all(pool)
    .await
    .expect("국적 줄")
}

fn nationality_only(value: &str) -> UpdateArtist {
    UpdateArtist {
        name: None,
        english_name: None,
        category: None,
        tier: None,
        nationality: Some(value.to_string()),
        rating: None,
        image_url: None,
        cover_image_url: None,
        birth_year: None,
        bio: None,
        style: None,
        concert_count: None,
        album_count: None,
        top_award_id: None,
    }
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_award_nation.sh"]
async fn admin_create_and_update_follow_nationality_map() {
    let pool = pool().await;

    let id = ArtistRepository::create(
        &pool,
        CreateArtist {
            name: "국적 시험 연주자".to_string(),
            english_name: "Nationality Test".to_string(),
            category: "pianist".to_string(),
            tier: "Rising".to_string(),
            nationality: "캐나다".to_string(),
            rating: None,
            image_url: None,
            cover_image_url: None,
            birth_year: None,
            bio: None,
            style: None,
            concert_count: None,
            album_count: None,
            top_award_id: None,
        },
    )
    .await
    .expect("만들기");
    assert_eq!(sources(&pool, id).await, ["CA:0:admin"]);

    // 빗금 값은 앞 나라
    ArtistRepository::update(&pool, id, nationality_only("중국/미국"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["CN:0:admin"]);

    // 두 번째 국적으로 있던 나라를 대표로 바꾸면 같은 나라 줄은 하나만 남는다
    sqlx::query(
        "INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
         VALUES (?, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1')",
    )
    .bind(id)
    .execute(&pool)
    .await
    .expect("두 번째 국적");
    ArtistRepository::update(&pool, id, nationality_only("United States"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["US:0:admin"]);

    // 같은 나라의 다른 표기면 줄을 건드리지 않는다
    sqlx::query(
        "UPDATE artist_nationalities SET source = 'legacy_nationality' WHERE artist_id = ?",
    )
    .bind(id)
    .execute(&pool)
    .await
    .expect("source 되돌리기");
    ArtistRepository::update(&pool, id, nationality_only("미국"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["US:0:legacy_nationality"]);

    // 대응표에 없는 값은 칸만 바뀌고 표는 그대로
    ArtistRepository::update(&pool, id, nationality_only("소련"))
        .await
        .expect("고치기");
    let artist = ArtistRepository::find_by_id(&pool, id)
        .await
        .expect("상세")
        .expect("있음");
    assert_eq!(artist.nationality, "소련");
    assert_eq!(artist.nationalities, ["US"]);

    // nationality 를 안 보내면 표도 그대로
    let mut name_only = nationality_only("");
    name_only.nationality = None;
    name_only.name = Some("국적 시험 연주자 2".to_string());
    ArtistRepository::update(&pool, id, name_only)
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["US:0:legacy_nationality"]);

    ArtistRepository::delete(&pool, id).await.expect("지우기");
    assert!(sources(&pool, id).await.is_empty());
}
