use super::model::{
    AutoCollection, FavoriteArtistItem, FavoriteComposerItem, FavoriteConcertItem, FavoriteGroups,
    FavoritePerformanceItem, FavoritePieceItem, FavoriteRecordingItem, ProfileHeader,
    ProfileSummary, ProfileVisibility, PublicProfileResponse, RatedConcertListItem,
    UpdateProfileVisibility, UpdateUser, User, UserPublicProfile,
};
use super::repository::UserRepository;
use crate::db::DbPool;
use crate::logger::Logger;
use std::env;

pub struct UserService;

/// 원본이 바뀐 연주를 따라가는 최대 단계. 사슬이 끝없이 이어지지 않게 막는다
const MAX_SUPERSEDE_HOPS: usize = 4;

/// 담으려는 (작품, 원본) 쌍의 연주가 비교 화면에 없다. API 는 404 로 돌려준다
pub const FAVORITE_PERFORMANCE_NOT_FOUND: &str = "favorite performance not found";

impl UserService {
    fn get_user_role(email: &str) -> String {
        let admin_emails_str = env::var("ADMIN_EMAILS").unwrap_or_default();
        let admin_emails: Vec<&str> = admin_emails_str.split(',').map(|s| s.trim()).collect();

        let moderator_emails_str = env::var("MODERATOR_EMAILS").unwrap_or_default();
        let moderator_emails: Vec<&str> =
            moderator_emails_str.split(',').map(|s| s.trim()).collect();

        if admin_emails.contains(&email) {
            Logger::info("USER", &format!("Admin account detected: {}", email));
            "admin".to_string()
        } else if moderator_emails.contains(&email) {
            Logger::info("USER", &format!("Moderator account detected: {}", email));
            "moderator".to_string()
        } else {
            "user".to_string()
        }
    }

    /// 역할 높낮이. 이메일이 나중에 채워질 때 역할을 올리기만 하고 내리지는 않는다
    fn role_rank(role: &str) -> u8 {
        match role {
            "admin" => 2,
            "moderator" => 1,
            _ => 0,
        }
    }

    /// 로그인한 사용자의 행을 찾는다. 처음 온 사용자면 만들고, 토큰의 이메일이 바뀌었으면 고친다.
    /// 예전엔 Clerk 웹훅으로 만들었는데 웹훅이 오지 않아 새 가입자가 모든 /me 요청에서 401 을 받았다.
    /// 계정을 지우기 전에 발급된 토큰이면 행을 다시 만들지 않고 None 을 돌려준다
    pub async fn find_or_provision(
        pool: &DbPool,
        clerk_id: &str,
        token_email: Option<&str>,
        token_issued_at: i64,
    ) -> Result<Option<User>, sqlx::Error> {
        let email = token_email.map(str::trim).filter(|email| !email.is_empty());
        if let Some(user) = UserRepository::find_by_clerk_id(pool, clerk_id).await? {
            if let Some(email) = email.filter(|email| *email != user.email) {
                let listed = Self::get_user_role(email);
                let role = if Self::role_rank(&listed) > Self::role_rank(&user.role) {
                    listed
                } else {
                    user.role.clone()
                };
                UserRepository::update_email_and_role(pool, user.id, email, &role).await?;
                return Ok(Some(User {
                    email: email.to_string(),
                    role,
                    ..user
                }));
            }
            return Ok(Some(user));
        }
        if UserRepository::deleted_since(pool, clerk_id, token_issued_at).await? {
            return Ok(None);
        }
        let role = email
            .map(Self::get_user_role)
            .unwrap_or_else(|| "user".to_string());
        if UserRepository::create_if_absent(pool, clerk_id, email.unwrap_or(""), &role).await? {
            Logger::info(
                "USER",
                &format!("User provisioned on first sign-in: {}", clerk_id),
            );
        }
        UserRepository::find_by_clerk_id(pool, clerk_id).await
    }

    /// 계정 삭제. 지운 기록을 먼저 남겨, 아직 살아 있는 토큰의 요청이 행을 다시 만들지 않게 한다
    pub async fn delete_account(pool: &DbPool, user_id: i32, clerk_id: &str) -> Result<(), String> {
        UserRepository::record_deletion(pool, clerk_id)
            .await
            .map_err(|e| e.to_string())?;
        UserRepository::delete(pool, user_id)
            .await
            .map(|_| ())
            .map_err(|e| e.to_string())
    }

    pub async fn get_all_users(pool: &DbPool) -> Result<Vec<User>, String> {
        UserRepository::find_all(pool)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_user_by_id(pool: &DbPool, id: i32) -> Result<Option<User>, String> {
        UserRepository::find_by_id(pool, id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_user_by_clerk_id(
        pool: &DbPool,
        clerk_id: &str,
    ) -> Result<Option<User>, String> {
        UserRepository::find_by_clerk_id(pool, clerk_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_user_by_email(pool: &DbPool, email: &str) -> Result<Option<User>, String> {
        UserRepository::find_by_email(pool, email)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn update_user(pool: &DbPool, id: i32, user: UpdateUser) -> Result<u64, String> {
        // 비즈니스 로직: 존재하는 유저인지 확인
        if UserRepository::find_by_id(pool, id)
            .await
            .map_err(|e| e.to_string())?
            .is_none()
        {
            return Err("User not found".to_string());
        }

        UserRepository::update(pool, id, user)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn delete_user(pool: &DbPool, id: i32) -> Result<u64, String> {
        UserRepository::delete(pool, id)
            .await
            .map_err(|e| e.to_string())
    }

    fn validate_positive_id(id: i32, label: &str) -> Result<(), String> {
        if id <= 0 {
            return Err(format!("{} must be positive", label));
        }

        Ok(())
    }

    pub async fn get_my_ratings(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<RatedConcertListItem>, String> {
        UserRepository::find_ratings(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_favorite_concerts(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteConcertItem>, String> {
        UserRepository::find_favorite_concerts(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn add_favorite_concert(
        pool: &DbPool,
        user_id: i32,
        concert_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(concert_id, "concert_id")?;
        UserRepository::add_favorite_concert(pool, user_id, concert_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn delete_favorite_concert(
        pool: &DbPool,
        user_id: i32,
        concert_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(concert_id, "concert_id")?;
        UserRepository::delete_favorite_concert(pool, user_id, concert_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_favorite_artists(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteArtistItem>, String> {
        UserRepository::find_favorite_artists(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn add_favorite_artist(
        pool: &DbPool,
        user_id: i32,
        artist_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(artist_id, "artist_id")?;
        UserRepository::add_favorite_artist(pool, user_id, artist_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn delete_favorite_artist(
        pool: &DbPool,
        user_id: i32,
        artist_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(artist_id, "artist_id")?;
        UserRepository::delete_favorite_artist(pool, user_id, artist_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_favorite_composers(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteComposerItem>, String> {
        UserRepository::find_favorite_composers(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn add_favorite_composer(
        pool: &DbPool,
        user_id: i32,
        composer_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(composer_id, "composer_id")?;
        UserRepository::add_favorite_composer(pool, user_id, composer_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn delete_favorite_composer(
        pool: &DbPool,
        user_id: i32,
        composer_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(composer_id, "composer_id")?;
        UserRepository::delete_favorite_composer(pool, user_id, composer_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_favorite_pieces(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoritePieceItem>, String> {
        UserRepository::find_favorite_pieces(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn add_favorite_piece(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(piece_id, "piece_id")?;
        UserRepository::add_favorite_piece(pool, user_id, piece_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn delete_favorite_piece(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(piece_id, "piece_id")?;
        UserRepository::delete_favorite_piece(pool, user_id, piece_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_favorite_recordings(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteRecordingItem>, String> {
        UserRepository::find_favorite_recordings(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn add_favorite_recording(
        pool: &DbPool,
        user_id: i32,
        recording_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(recording_id, "recording_id")?;
        UserRepository::add_favorite_recording(pool, user_id, recording_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn delete_favorite_recording(
        pool: &DbPool,
        user_id: i32,
        recording_id: i32,
    ) -> Result<u64, String> {
        Self::validate_positive_id(recording_id, "recording_id")?;
        UserRepository::delete_favorite_recording(pool, user_id, recording_id)
            .await
            .map_err(|e| e.to_string())
    }

    /// 담은 연주. 그 (작품, 원본)에 공개 연주가 없으면 원본이 바뀐 연주(`superseded_by`, 없으면 `source_replaced`)를 주 연주자가
    /// 같을 때만 따라가 새 원본으로 보여 준다(저장된 행은 고치지 않는다). 옛 원본과 새 원본을 둘 다 담았으면
    /// 하나로 합친다(더 최근에 담은 쪽의 시각)
    pub async fn get_favorite_performances(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoritePerformanceItem>, String> {
        let stored = UserRepository::find_favorite_performances(pool, user_id)
            .await
            .map_err(|e| e.to_string())?;
        let mut items: Vec<FavoritePerformanceItem> = Vec::with_capacity(stored.len());
        for item in stored {
            let shown = if item.available {
                item
            } else {
                match Self::follow_superseded(pool, &item).await? {
                    Some(next) => next,
                    None => item,
                }
            };
            // 목록은 최근에 담은 순이라 먼저 온 것을 남긴다
            if !items
                .iter()
                .any(|kept| kept.piece_id == shown.piece_id && kept.source_id == shown.source_id)
            {
                items.push(shown);
            }
        }
        Ok(items)
    }

    /// 내려간 연주를 이어받은 새 원본의 공개 연주. 없으면 None
    async fn follow_superseded(
        pool: &DbPool,
        item: &FavoritePerformanceItem,
    ) -> Result<Option<FavoritePerformanceItem>, String> {
        let Some(source_id) =
            Self::resolve_superseded_source(pool, item.piece_id, item.source_id).await?
        else {
            return Ok(None);
        };
        let found = UserRepository::find_performance_as_favorite(pool, item.piece_id, source_id)
            .await
            .map_err(|e| e.to_string())?;
        Ok(found
            .filter(|next| next.available)
            .map(|next| FavoritePerformanceItem {
                created_at: item.created_at.clone(),
                ..next
            }))
    }

    /// 한 단계 다음 원본. 후임 연주(`superseded_by`)가 있으면 그것을, 없이 `source_replaced` 로 내려갔으면
    /// 같은 구간에 올라 있는 같은 주 연주자의 원본이 하나뿐일 때 그것을 본다(여럿이면 어느 것인지 몰라 멈춘다)
    async fn next_source(
        pool: &DbPool,
        piece_id: i32,
        source_id: u64,
    ) -> Result<Option<u64>, String> {
        if let Some(next) = UserRepository::find_superseding_source(pool, piece_id, source_id)
            .await
            .map_err(|e| e.to_string())?
        {
            return Ok(Some(next));
        }
        let candidates =
            UserRepository::find_replacing_source_candidates(pool, piece_id, source_id)
                .await
                .map_err(|e| e.to_string())?;
        Ok(match candidates.as_slice() {
            [only] => Some(*only),
            _ => None,
        })
    }

    /// 공개 연주가 없는 원본에서 `next_source` 사슬을 최대 `MAX_SUPERSEDE_HOPS` 단계 따라가
    /// 처음 만나는 공개 원본을 돌려준다. 고리가 있거나 끊기면 None
    async fn resolve_superseded_source(
        pool: &DbPool,
        piece_id: i32,
        source_id: u64,
    ) -> Result<Option<u64>, String> {
        let mut seen = vec![source_id];
        let mut current = source_id;
        for _ in 0..MAX_SUPERSEDE_HOPS {
            let Some(next) = Self::next_source(pool, piece_id, current).await? else {
                return Ok(None);
            };
            if seen.contains(&next) {
                return Ok(None);
            }
            if UserRepository::is_public_performance(pool, piece_id, next)
                .await
                .map_err(|e| e.to_string())?
            {
                return Ok(Some(next));
            }
            seen.push(next);
            current = next;
        }
        Ok(None)
    }

    /// 비교 화면에 올라 있는 (작품, 원본) 쌍만 담는다. 없으면 `FAVORITE_PERFORMANCE_NOT_FOUND`
    pub async fn add_favorite_performance(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
        source_id: u64,
    ) -> Result<u64, String> {
        Self::validate_positive_id(piece_id, "piece_id")?;
        Self::validate_positive_source_id(source_id)?;
        let exists = UserRepository::is_public_performance(pool, piece_id, source_id)
            .await
            .map_err(|e| e.to_string())?;
        if !exists {
            return Err(FAVORITE_PERFORMANCE_NOT_FOUND.to_string());
        }
        UserRepository::add_favorite_performance(pool, user_id, piece_id, source_id)
            .await
            .map_err(|e| e.to_string())
    }

    /// 내려간 연주도 뺄 수 있게 공개 여부를 보지 않는다
    pub async fn delete_favorite_performance(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
        source_id: u64,
    ) -> Result<u64, String> {
        Self::validate_positive_id(piece_id, "piece_id")?;
        Self::validate_positive_source_id(source_id)?;
        let mut removed =
            UserRepository::delete_favorite_performance(pool, user_id, piece_id, source_id)
                .await
                .map_err(|e| e.to_string())?;
        // 목록에는 옛 원본으로 담은 것도 새 원본으로 보인다. 그 새 원본을 빼면 옛 원본 행도 함께 뺀다
        let others = UserRepository::find_favorite_performance_sources(pool, user_id, piece_id)
            .await
            .map_err(|e| e.to_string())?;
        for older in others {
            // 옛 원본이 아직 다른 구간에 올라 있으면 목록에 따로 보이는 줄이라 남긴다
            if older == source_id
                || UserRepository::is_public_performance(pool, piece_id, older)
                    .await
                    .map_err(|e| e.to_string())?
            {
                continue;
            }
            if Self::resolve_superseded_source(pool, piece_id, older).await? == Some(source_id) {
                removed +=
                    UserRepository::delete_favorite_performance(pool, user_id, piece_id, older)
                        .await
                        .map_err(|e| e.to_string())?;
            }
        }
        Ok(removed)
    }

    fn validate_positive_source_id(source_id: u64) -> Result<(), String> {
        if source_id == 0 {
            return Err("source_id must be positive".to_string());
        }
        Ok(())
    }

    pub async fn get_profile_visibility(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<UserPublicProfile, String> {
        UserRepository::ensure_public_profile(pool, user_id)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn update_profile_visibility(
        pool: &DbPool,
        user_id: i32,
        profile: UpdateProfileVisibility,
    ) -> Result<UserPublicProfile, String> {
        UserRepository::update_public_profile(pool, user_id, profile)
            .await
            .map_err(|e| e.to_string())
    }

    pub async fn get_public_profile(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Option<PublicProfileResponse>, String> {
        if UserRepository::find_by_id(pool, user_id)
            .await
            .map_err(|e| e.to_string())?
            .is_none()
        {
            return Ok(None);
        }

        let profile = UserRepository::ensure_public_profile(pool, user_id)
            .await
            .map_err(|e| e.to_string())?;
        let ratings = UserRepository::find_ratings(pool, user_id)
            .await
            .map_err(|e| e.to_string())?;
        let favorites = UserRepository::find_favorites(pool, user_id)
            .await
            .map_err(|e| e.to_string())?;
        let collections = Self::build_auto_collections(&ratings, &favorites);
        let summary = Self::build_profile_summary(&ratings, &favorites, &collections);

        Ok(Some(Self::build_public_profile_response(
            profile.header(),
            profile.visibility(),
            summary,
            ratings,
            favorites,
            collections,
        )))
    }

    pub fn build_auto_collections(
        ratings: &[RatedConcertListItem],
        favorites: &FavoriteGroups,
    ) -> Vec<AutoCollection> {
        vec![
            AutoCollection {
                id: "five-star-concerts".to_string(),
                title: "별점 5점 공연".to_string(),
                count: ratings
                    .iter()
                    .filter(|rating| (rating.my_rating - 5.0).abs() < f64::EPSILON)
                    .count() as i64,
            },
            AutoCollection {
                id: "recent-ratings".to_string(),
                title: "최근 평가".to_string(),
                count: ratings.len() as i64,
            },
            AutoCollection {
                id: "wanted-concerts".to_string(),
                title: "보고싶은 공연".to_string(),
                count: favorites.concerts.len() as i64,
            },
            AutoCollection {
                id: "favorite-artists".to_string(),
                title: "좋아하는 아티스트".to_string(),
                count: favorites.artists.len() as i64,
            },
        ]
    }

    pub fn build_profile_summary(
        ratings: &[RatedConcertListItem],
        favorites: &FavoriteGroups,
        collections: &[AutoCollection],
    ) -> ProfileSummary {
        let ratings_count = ratings.len() as i64;
        let average_rating = if ratings.is_empty() {
            0.0
        } else {
            let sum: f64 = ratings.iter().map(|rating| rating.my_rating).sum();
            (sum / ratings.len() as f64 * 10.0).round() / 10.0
        };
        let collections_count = collections
            .iter()
            .filter(|collection| collection.count > 0)
            .count() as i64;

        ProfileSummary {
            ratings_count,
            average_rating,
            favorites_count: favorites.total_count(),
            collections_count,
        }
    }

    pub fn build_public_profile_response(
        header: ProfileHeader,
        visibility: ProfileVisibility,
        summary: ProfileSummary,
        ratings: Vec<RatedConcertListItem>,
        favorites: FavoriteGroups,
        collections: Vec<AutoCollection>,
    ) -> PublicProfileResponse {
        PublicProfileResponse {
            user_id: header.user_id,
            display_name: header.display_name,
            bio: header.bio,
            avatar_url: header.avatar_url,
            summary: visibility.summary_public.then_some(summary),
            ratings: visibility.ratings_public.then_some(ratings),
            favorites: visibility.favorites_public.then_some(favorites),
            collections: visibility.collections_public.then_some(collections),
            visibility,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::UserService;
    use crate::user::model::{
        AutoCollection, FavoriteGroups, ProfileHeader, ProfileSummary, ProfileVisibility,
        PublicProfileResponse, RatedConcertListItem,
    };

    fn sample_public_profile() -> PublicProfileResponse {
        UserService::build_public_profile_response(
            ProfileHeader {
                user_id: 7,
                display_name: Some("테스트 유저".to_string()),
                bio: Some("공연 기록 중".to_string()),
                avatar_url: None,
            },
            ProfileVisibility::default(),
            ProfileSummary {
                ratings_count: 2,
                average_rating: 4.25,
                favorites_count: 3,
                collections_count: 1,
            },
            vec![RatedConcertListItem {
                concert_id: 11,
                title: "브람스 리사이틀".to_string(),
                poster_url: None,
                start_date: "2026-06-13".to_string(),
                facility_name: Some("예술의전당".to_string()),
                my_rating: 5.0,
                rated_at: "2026-06-13 09:30:00".to_string(),
            }],
            FavoriteGroups::default(),
            vec![AutoCollection {
                id: "five-star".to_string(),
                title: "별점 5점 공연".to_string(),
                count: 1,
            }],
        )
    }

    #[test]
    fn default_public_profile_only_exposes_summary() {
        let response = sample_public_profile();

        assert_eq!(response.user_id, 7);
        assert!(response.summary.is_some());
        assert!(response.ratings.is_none());
        assert!(response.favorites.is_none());
        assert!(response.collections.is_none());
    }
}
