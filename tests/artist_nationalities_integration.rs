//! 연주자 국적 여러 개·수상 근거·부문 영어가 저장소(목록·상세·검색)에서 나가는지 본다.
//! 운영 사본에 202612190007~202612190011 을 넣은 DB 가 필요하다: scripts/test_award_nation.sh

use ClassicMap_back::{artist::repository::ArtistRepository, db};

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
