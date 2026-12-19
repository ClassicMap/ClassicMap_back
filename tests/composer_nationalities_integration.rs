//! 작곡가 국적 여러 개가 저장소(목록·상세·검색)에서 나가는지, 관리자 경로가 대표 국적 줄을 맞추는지,
//! 연주자 대표 국적 바로잡기(202612190016)가 연주자 응답에 그대로 나가는지 본다.
//! 운영 사본에 202612190013~202612190016 을 넣은 DB 가 필요하다: scripts/test_composer_nation.sh

use ClassicMap_back::{
    artist::repository::ArtistRepository,
    composer::model::{CreateComposer, UpdateComposer},
    composer::repository::ComposerRepository,
    composer::service::ComposerSort,
    db,
};

async fn pool() -> db::DbPool {
    db::connect_pool().await.expect("DB 연결")
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_composer_nation.sh"]
async fn composer_detail_has_nationalities() {
    let pool = pool().await;

    for (id, want) in [
        (81, vec!["RU", "US", "FR"]), // 스트라빈스키: 빗금 뒤 나라(US) 먼저, 그다음 나라 코드 순
        (51, vec!["RU", "US"]),       // 라흐마니노프
        (40, vec!["BE", "FR"]),       // 프랑크(P27 프랑스는 죽은 해에 끝남)
        (6, vec!["DE"]),              // 헨델: 그레이트브리튼 왕국은 옛 국가라 안 넣음
        (15, vec!["DE"]),             // 베토벤: 「독일 (본)」
        (83, vec!["RU"]),             // 쇼스타코비치: 「러시아 (소련)」
        (45, vec!["CZ"]),             // 드보르자크: 「체코 (보헤미아)」
        (90, vec!["KR", "DE"]),       // 윤이상
    ] {
        let composer = ComposerRepository::find_by_id(&pool, id)
            .await
            .expect("상세")
            .expect("있음");
        assert_eq!(composer.nationalities, want, "{id}");
        println!(
            "{id} {} {} nationalities = {:?}",
            composer.name, composer.nationality, composer.nationalities
        );
    }

    // 옛 국가(소련) 값이라 줄이 없는 작곡가는 빈 배열
    let zaderatsky = ComposerRepository::find_by_id(&pool, 143)
        .await
        .expect("상세")
        .expect("143 있음");
    assert_eq!(zaderatsky.nationality, "소련");
    let json = serde_json::to_value(&zaderatsky).expect("직렬화");
    assert_eq!(json["nationalities"], serde_json::json!([]));
    assert_eq!(json["nationality"], "소련");

    let stravinsky = ComposerRepository::find_by_id(&pool, 81)
        .await
        .expect("상세")
        .expect("81 있음");
    let json = serde_json::to_value(&stravinsky).expect("직렬화");
    assert_eq!(json["nationalities"], serde_json::json!(["RU", "US", "FR"]));
    assert_eq!(json["nationality"], "러시아/미국");
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_composer_nation.sh"]
async fn composer_list_and_search_have_nationalities() {
    let pool = pool().await;

    let list =
        ComposerRepository::search_composers(&pool, None, None, 0, 100, ComposerSort::BirthYear)
            .await
            .expect("목록");
    assert_eq!(list.len(), 100);
    assert!(list.iter().filter(|c| !c.nationalities.is_empty()).count() > 90);
    assert!(list
        .iter()
        .all(|c| c.nationalities.iter().all(|code| code.len() == 2)));

    let all = ComposerRepository::find_all(&pool, 0, 50)
        .await
        .expect("find_all");
    assert!(all.iter().any(|c| !c.nationalities.is_empty()));

    let found = ComposerRepository::search_composers(
        &pool,
        Some("스트라빈스키".to_string()),
        None,
        0,
        5,
        ComposerSort::BirthYear,
    )
    .await
    .expect("검색");
    let stravinsky = found.iter().find(|c| c.id == 81).expect("검색에 81");
    assert_eq!(stravinsky.nationalities, ["RU", "US", "FR"]);
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_composer_nation.sh"]
async fn artist_primary_fix_shows_in_artist_responses() {
    let pool = pool().await;
    for (id, value, want) in [
        (191, "South Korea", vec!["KR", "DE"]), // 대표 그대로, 둘째 더함
        (201, "United States", vec!["US"]),     // 대표 바꿈
        (270, "Germany", vec!["DE", "IE"]),     // 대표 바꿈
        (739, "Czechia", vec!["CZ", "US"]),     // 대표 그대로, 둘째 더함
        (567, "Ukraine", vec!["UA", "US"]),     // 근거가 갈려 그대로
        (862, "United States", vec!["US", "GB"]), // 지금 대표가 귀화 분류에 있어 그대로
        (306, "Israel", vec!["IL"]),            // 근거가 갈려 그대로
        (561, "Austria", vec!["AT"]),           // 근거가 갈려 그대로
    ] {
        let artist = ArtistRepository::find_by_id(&pool, id)
            .await
            .expect("상세")
            .expect("있음");
        assert_eq!(artist.nationality, value, "{id}");
        assert_eq!(artist.nationalities, want, "{id}");
    }
}

async fn sources(pool: &db::DbPool, id: i32) -> Vec<String> {
    sqlx::query_scalar(
        "SELECT CAST(CONCAT(country_code, ':', display_order, ':', source) AS CHAR CHARACTER SET utf8mb4)
         FROM composer_nationalities WHERE composer_id = ? ORDER BY display_order, country_code",
    )
    .bind(id)
    .fetch_all(pool)
    .await
    .expect("국적 줄")
}

fn nationality_only(value: &str) -> UpdateComposer {
    UpdateComposer {
        name: None,
        full_name: None,
        english_name: None,
        period: None,
        tier: None,
        birth_year: None,
        death_year: None,
        nationality: Some(value.to_string()),
        avatar_url: None,
        cover_image_url: None,
        bio: None,
        style: None,
        influence: None,
    }
}

#[tokio::test]
#[ignore = "운영 사본 MySQL 에서 실행: scripts/test_composer_nation.sh"]
async fn admin_create_and_update_follow_nationality_map() {
    let pool = pool().await;

    let id = ComposerRepository::create(
        &pool,
        CreateComposer {
            name: "국적 시험 작곡가".to_string(),
            full_name: "국적 시험 작곡가".to_string(),
            english_name: "Nationality Test Composer".to_string(),
            period: "근현대".to_string(),
            tier: None,
            birth_year: 1950,
            death_year: None,
            nationality: "덴마크 왕국".to_string(),
            avatar_url: None,
            cover_image_url: None,
            bio: None,
            style: None,
            influence: None,
        },
    )
    .await
    .expect("만들기");
    assert_eq!(sources(&pool, id).await, ["DK:0:admin"]);

    // 빗금 값은 앞 나라, 괄호 값은 괄호 앞 나라
    ComposerRepository::update(&pool, id, nationality_only("러시아/미국"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["RU:0:admin"]);
    ComposerRepository::update(&pool, id, nationality_only("독일 (본)"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["DE:0:admin"]);

    // 두 번째 국적으로 있던 나라를 대표로 바꾸면 같은 나라 줄은 하나만 남는다
    sqlx::query(
        "INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
         VALUES (?, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1')",
    )
    .bind(id)
    .execute(&pool)
    .await
    .expect("두 번째 국적");
    ComposerRepository::update(&pool, id, nationality_only("미국"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["US:0:admin"]);

    // 같은 나라의 다른 표기면 줄을 건드리지 않는다
    sqlx::query(
        "UPDATE composer_nationalities SET source = 'legacy_nationality' WHERE composer_id = ?",
    )
    .bind(id)
    .execute(&pool)
    .await
    .expect("source 되돌리기");
    ComposerRepository::update(&pool, id, nationality_only("United States"))
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["US:0:legacy_nationality"]);

    // 대응표에 없는 값(옛 국가)은 칸만 바뀌고 표는 그대로
    ComposerRepository::update(&pool, id, nationality_only("체코슬로바키아"))
        .await
        .expect("고치기");
    let composer = ComposerRepository::find_by_id(&pool, id)
        .await
        .expect("상세")
        .expect("있음");
    assert_eq!(composer.nationality, "체코슬로바키아");
    assert_eq!(composer.nationalities, ["US"]);

    // nationality 를 안 보내면 표도 그대로
    let mut name_only = nationality_only("");
    name_only.nationality = None;
    name_only.name = Some("국적 시험 작곡가 2".to_string());
    ComposerRepository::update(&pool, id, name_only)
        .await
        .expect("고치기");
    assert_eq!(sources(&pool, id).await, ["US:0:legacy_nationality"]);

    ComposerRepository::delete(&pool, id).await.expect("지우기");
    assert!(sources(&pool, id).await.is_empty());
}
