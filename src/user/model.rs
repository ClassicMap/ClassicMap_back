use serde::{Deserialize, Serialize};
use sqlx::FromRow;

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct User {
    pub id: i32,
    pub clerk_id: String,
    pub email: String,
    pub role: String,
    pub is_first_visit: bool,
    pub favorite_era: Option<String>,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct UpdateUser {
    pub is_first_visit: Option<bool>,
    pub favorite_era: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ProfileHeader {
    pub user_id: i32,
    pub display_name: Option<String>,
    pub bio: Option<String>,
    pub avatar_url: Option<String>,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ProfileVisibility {
    pub summary_public: bool,
    pub ratings_public: bool,
    pub favorites_public: bool,
    pub collections_public: bool,
}

impl Default for ProfileVisibility {
    fn default() -> Self {
        Self {
            summary_public: true,
            ratings_public: false,
            favorites_public: false,
            collections_public: false,
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct UserPublicProfile {
    pub user_id: i32,
    pub display_name: Option<String>,
    pub bio: Option<String>,
    pub avatar_url: Option<String>,
    pub summary_public: bool,
    pub ratings_public: bool,
    pub favorites_public: bool,
    pub collections_public: bool,
}

impl UserPublicProfile {
    pub fn header(&self) -> ProfileHeader {
        ProfileHeader {
            user_id: self.user_id,
            display_name: self.display_name.clone(),
            bio: self.bio.clone(),
            avatar_url: self.avatar_url.clone(),
        }
    }

    pub fn visibility(&self) -> ProfileVisibility {
        ProfileVisibility {
            summary_public: self.summary_public,
            ratings_public: self.ratings_public,
            favorites_public: self.favorites_public,
            collections_public: self.collections_public,
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct UpdateProfileVisibility {
    pub display_name: Option<String>,
    pub bio: Option<String>,
    pub avatar_url: Option<String>,
    pub summary_public: Option<bool>,
    pub ratings_public: Option<bool>,
    pub favorites_public: Option<bool>,
    pub collections_public: Option<bool>,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct RatedConcertListItem {
    pub concert_id: i32,
    pub title: String,
    pub poster_url: Option<String>,
    pub start_date: String,
    pub facility_name: Option<String>,
    pub my_rating: f64,
    pub rated_at: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteConcertItem {
    pub concert_id: i32,
    pub title: String,
    pub poster_url: Option<String>,
    pub start_date: String,
    pub facility_name: Option<String>,
    pub created_at: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteArtistItem {
    pub artist_id: i32,
    pub name: String,
    pub english_name: String,
    #[serde(serialize_with = "crate::artist::category::serialize_category")]
    pub category: String,
    pub image_url: Option<String>,
    pub created_at: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteComposerItem {
    pub composer_id: i32,
    pub name: String,
    pub full_name: String,
    pub english_name: String,
    pub period: String,
    pub avatar_url: Option<String>,
    pub created_at: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct FavoritePieceItem {
    pub piece_id: i32,
    pub title: String,
    pub title_en: Option<String>,
    pub composer_id: i32,
    pub composer_name: String,
    #[sqlx(default)]
    pub composer_name_en: Option<String>,
    /// 레퍼토리 목록에서 작품 대신 작곡가 초상을 얼굴로 쓴다
    pub composer_avatar_url: Option<String>,
    pub created_at: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteRecordingItem {
    pub recording_id: i32,
    pub title: String,
    pub cover_url: Option<String>,
    pub release_date: Option<String>,
    pub label: Option<String>,
    pub artist_id: i32,
    pub artist_name: String,
    pub created_at: String,
}

/// 레퍼토리에 담은 「이 연주」. 정체는 (작품, 원본 영상) 쌍이다.
///
/// `available` 이 false 면 그 쌍의 연주가 비교 화면에서 내려갔다(퇴역·클립 없음·구간 비공개).
/// 이때 `performance_id`·`sector_id` 는 없고, 화면은 「내려간 연주」로 보이며 뺄 수 있게 둔다.
#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoritePerformanceItem {
    pub piece_id: i32,
    pub source_id: u64,
    pub piece_title: String,
    pub piece_title_en: Option<String>,
    pub composer_id: i32,
    pub composer_name: String,
    pub composer_name_en: Option<String>,
    /// 비교 화면 `primaryCredit` 과 같은 규칙: 주 연주자 중 첫째, 없으면 첫 크레딧
    pub artist_id: Option<i32>,
    pub artist_name: Option<String>,
    pub artist_name_en: Option<String>,
    pub artist_image_url: Option<String>,
    /// 누르면 열 구간과 그 구간의 이 연주. 공개 구간 중 순서가 가장 앞인 것
    pub performance_id: Option<i32>,
    pub sector_id: Option<i32>,
    pub available: bool,
    pub created_at: String,
}

#[derive(Debug, Clone, FromRow)]
pub struct FavoritePerformanceRow {
    pub piece_id: i32,
    pub source_id: u64,
    pub piece_title: String,
    pub piece_title_en: Option<String>,
    pub composer_id: i32,
    pub composer_name: String,
    pub composer_name_en: Option<String>,
    pub artist_id: Option<i32>,
    pub artist_name: Option<String>,
    pub artist_name_en: Option<String>,
    pub artist_image_url: Option<String>,
    pub performance_id: Option<i32>,
    pub sector_id: Option<i32>,
    pub created_at: String,
}

impl From<FavoritePerformanceRow> for FavoritePerformanceItem {
    fn from(row: FavoritePerformanceRow) -> Self {
        Self {
            available: row.performance_id.is_some(),
            piece_id: row.piece_id,
            source_id: row.source_id,
            piece_title: row.piece_title,
            piece_title_en: row.piece_title_en,
            composer_id: row.composer_id,
            composer_name: row.composer_name,
            composer_name_en: row.composer_name_en,
            artist_id: row.artist_id,
            artist_name: row.artist_name,
            artist_name_en: row.artist_name_en,
            artist_image_url: row.artist_image_url,
            performance_id: row.performance_id,
            sector_id: row.sector_id,
            created_at: row.created_at,
        }
    }
}

#[derive(Debug, Clone, Default, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteGroups {
    pub concerts: Vec<FavoriteConcertItem>,
    pub artists: Vec<FavoriteArtistItem>,
    pub composers: Vec<FavoriteComposerItem>,
    pub pieces: Vec<FavoritePieceItem>,
}

impl FavoriteGroups {
    pub fn total_count(&self) -> i64 {
        (self.concerts.len() + self.artists.len() + self.composers.len() + self.pieces.len()) as i64
    }
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct ProfileSummary {
    pub ratings_count: i64,
    pub average_rating: f64,
    pub favorites_count: i64,
    pub collections_count: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct AutoCollection {
    pub id: String,
    pub title: String,
    pub count: i64,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct PublicProfileResponse {
    pub user_id: i32,
    pub display_name: Option<String>,
    pub bio: Option<String>,
    pub avatar_url: Option<String>,
    pub visibility: ProfileVisibility,
    pub summary: Option<ProfileSummary>,
    pub ratings: Option<Vec<RatedConcertListItem>>,
    pub favorites: Option<FavoriteGroups>,
    pub collections: Option<Vec<AutoCollection>>,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteConcertRequest {
    pub concert_id: i32,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteArtistRequest {
    pub artist_id: i32,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteComposerRequest {
    pub composer_id: i32,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoritePieceRequest {
    pub piece_id: i32,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoriteRecordingRequest {
    pub recording_id: i32,
}

#[derive(Debug, Clone, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct FavoritePerformanceRequest {
    pub piece_id: i32,
    pub source_id: u64,
}
