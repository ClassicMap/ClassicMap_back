use super::category::serialize_category;
use chrono::NaiveDate;
use rust_decimal::Decimal;
use serde::{Deserialize, Serialize};
use sqlx::FromRow;

#[derive(Debug, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct Artist {
    pub id: i32,
    pub name: String,
    pub english_name: String,
    #[serde(serialize_with = "serialize_category")]
    pub category: String,
    pub tier: String,
    /// DB는 DECIMAL이지만 응답은 숫자로 낸다.
    #[serde(with = "rust_decimal::serde::float_option")]
    pub rating: Option<Decimal>,
    pub image_url: Option<String>,
    pub cover_image_url: Option<String>,
    pub birth_year: Option<String>,
    pub nationality: String,
    pub bio: Option<String>,
    pub style: Option<String>,
    /// 영어판 글(없으면 null, 화면은 한국어를 쓴다)
    #[sqlx(default)]
    pub bio_en: Option<String>,
    #[sqlx(default)]
    pub style_en: Option<String>,
    pub concert_count: i32,
    pub album_count: i32,
    pub top_award_id: Option<i32>,
    /// 국적 ISO 3166-1 alpha-2 코드(대표 국적 먼저). `artist_nationalities` 에서 따로 채운다.
    /// 줄이 없으면 빈 배열. 기존 `nationality` 는 호환용으로 그대로 낸다.
    #[sqlx(skip)]
    #[serde(default)]
    pub nationalities: Vec<String>,
}

#[derive(Debug, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ArtistAward {
    pub id: i32,
    pub artist_id: i32,
    pub year: String,
    pub award_name: String,
    #[sqlx(default)]
    pub award_name_en: Option<String>,
    pub award_type: Option<String>,
    pub organization: Option<String>,
    pub category: Option<String>,
    /// 부문의 원문 영어 표기. 근거가 없으면 null
    #[sqlx(default)]
    pub category_en: Option<String>,
    pub ranking: Option<String>,
    pub source: Option<String>,
    pub notes: Option<String>,
    pub display_order: i32,
    /// 수상을 확인한 문서(위키백과 고정 판 등)
    #[sqlx(default)]
    pub evidence_url: Option<String>,
    /// 그 근거로 확인한 날(YYYY-MM-DD)
    #[sqlx(default)]
    pub verified_at: Option<NaiveDate>,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ArtistWithAwards {
    #[serde(flatten)]
    pub artist: Artist,
    pub awards: Vec<ArtistAward>,
    /// 지금 사진(`image_url`)의 출처. 공개된 출처 기록이 있을 때만 낸다
    pub image_credit: Option<ImageCredit>,
    /// 화면 머리 배너용 가로 사진. 공개된 배너 기록이 있을 때만 낸다
    pub banner: Option<ArtistBanner>,
}

/// 아티스트 화면 머리 배너. 가로로 넓은 사진과 얼굴 초점, 출처
#[derive(Debug, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ArtistBanner {
    pub url: String,
    /// CSS object-position 값. 비면 가운데
    pub focal_point: Option<String>,
    pub credit_line: Option<String>,
    pub author: Option<String>,
    pub license: Option<String>,
    pub license_url: Option<String>,
    pub source_url: String,
}

/// 사진 출처. 위키미디어 사진은 작가와 라이선스를, 보도용 사진은 출처 이름을 밝힌다
#[derive(Debug, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ImageCredit {
    pub credit_line: Option<String>,
    pub author: Option<String>,
    pub license: Option<String>,
    pub license_url: Option<String>,
    pub source_url: String,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct CreateArtist {
    pub name: String,
    pub english_name: String,
    pub category: String,
    pub tier: String,
    pub nationality: String,
    pub rating: Option<Decimal>,
    pub image_url: Option<String>,
    pub cover_image_url: Option<String>,
    pub birth_year: Option<String>,
    pub bio: Option<String>,
    pub style: Option<String>,
    pub concert_count: Option<i32>,
    pub album_count: Option<i32>,
    pub top_award_id: Option<i32>,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct UpdateArtist {
    pub name: Option<String>,
    pub english_name: Option<String>,
    pub category: Option<String>,
    pub tier: Option<String>,
    pub nationality: Option<String>,
    pub rating: Option<Decimal>,
    pub image_url: Option<String>,
    pub cover_image_url: Option<String>,
    pub birth_year: Option<String>,
    pub bio: Option<String>,
    pub style: Option<String>,
    pub concert_count: Option<i32>,
    pub album_count: Option<i32>,
    pub top_award_id: Option<i32>,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct CreateArtistAward {
    pub year: String,
    pub award_name: String,
    pub award_type: Option<String>,
    pub organization: Option<String>,
    pub category: Option<String>,
    pub ranking: Option<String>,
    pub source: Option<String>,
    pub notes: Option<String>,
    pub display_order: Option<i32>,
}

#[cfg(test)]
mod tests {
    use super::{Artist, ArtistAward};
    use chrono::NaiveDate;
    use rust_decimal::Decimal;
    use std::str::FromStr;

    fn artist(category: &str, rating: Option<Decimal>) -> Artist {
        Artist {
            id: 1,
            name: "임윤찬".to_string(),
            english_name: "Yunchan Lim".to_string(),
            category: category.to_string(),
            tier: "S".to_string(),
            rating,
            image_url: None,
            cover_image_url: None,
            birth_year: None,
            nationality: "대한민국".to_string(),
            bio: None,
            style: None,
            bio_en: None,
            style_en: None,
            concert_count: 0,
            album_count: 0,
            top_award_id: None,
            nationalities: Vec::new(),
        }
    }

    #[test]
    fn response_has_nationality_codes_next_to_legacy_nationality() {
        let mut value = artist("피아노", None);
        let empty = serde_json::to_value(&value).expect("아티스트 직렬화");
        assert_eq!(empty["nationalities"], serde_json::json!([]));
        assert_eq!(empty["nationality"], "대한민국");

        value.nationalities = vec!["KR".to_string(), "JP".to_string()];
        let filled = serde_json::to_value(&value).expect("아티스트 직렬화");
        assert_eq!(filled["nationalities"], serde_json::json!(["KR", "JP"]));
    }

    #[test]
    fn award_response_has_evidence_and_english_category() {
        let award = ArtistAward {
            id: 41,
            artist_id: 204,
            year: "2005".to_string(),
            award_name: "그래미상".to_string(),
            award_name_en: Some("Grammy Award".to_string()),
            award_type: Some("Industry Award".to_string()),
            organization: None,
            category: Some("최우수 실내악 퍼포먼스".to_string()),
            category_en: Some("Best Chamber Music Performance".to_string()),
            ranking: Some("Winner".to_string()),
            source: None,
            notes: None,
            display_order: 260,
            evidence_url: Some("https://en.wikipedia.org/w/index.php?oldid=1".to_string()),
            verified_at: NaiveDate::from_ymd_opt(2026, 12, 17),
        };
        let value = serde_json::to_value(&award).expect("수상 직렬화");
        assert_eq!(value["categoryEn"], "Best Chamber Music Performance");
        assert_eq!(
            value["evidenceUrl"],
            "https://en.wikipedia.org/w/index.php?oldid=1"
        );
        assert_eq!(value["verifiedAt"], "2026-12-17");

        let bare = ArtistAward {
            category_en: None,
            evidence_url: None,
            verified_at: None,
            ..award
        };
        let value = serde_json::to_value(&bare).expect("수상 직렬화");
        assert!(value["categoryEn"].is_null());
        assert!(value["evidenceUrl"].is_null());
        assert!(value["verifiedAt"].is_null());
    }

    #[test]
    fn response_uses_category_code_and_numeric_rating() {
        let value = serde_json::to_value(artist("피아노", Decimal::from_str("4.5").ok()))
            .expect("아티스트 직렬화");
        assert_eq!(value["category"], "pianist");
        assert_eq!(value["rating"], 4.5);

        let value = serde_json::to_value(artist("테오르보", None)).expect("아티스트 직렬화");
        assert_eq!(value["category"], "other");
        assert!(value["rating"].is_null());
    }
}
