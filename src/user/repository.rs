use super::model::{
    FavoriteArtistItem, FavoriteComposerItem, FavoriteConcertItem, FavoriteGroups,
    FavoritePerformanceItem, FavoritePerformanceRow, FavoritePieceItem, FavoriteRecordingItem,
    RatedConcertListItem, UpdateProfileVisibility, UpdateUser, User, UserPublicProfile,
};
use crate::comparison::repository::PUBLIC_COMPARISON_CTE;
use crate::db::DbPool;
use sqlx::Error;

pub struct UserRepository;

impl UserRepository {
    pub async fn find_all(pool: &DbPool) -> Result<Vec<User>, Error> {
        sqlx::query_as::<_, User>("SELECT * FROM users")
            .fetch_all(pool)
            .await
    }

    /// Clerk 대조용 (users.id, clerk_id). 이메일 등 다른 칸은 읽지 않는다
    pub async fn find_clerk_ids(pool: &DbPool) -> Result<Vec<(i32, String)>, Error> {
        sqlx::query_as::<_, (i32, String)>("SELECT id, clerk_id FROM users ORDER BY id")
            .fetch_all(pool)
            .await
    }

    pub async fn find_by_id(pool: &DbPool, id: i32) -> Result<Option<User>, Error> {
        sqlx::query_as::<_, User>("SELECT * FROM users WHERE id = ?")
            .bind(id)
            .fetch_optional(pool)
            .await
    }

    pub async fn find_by_clerk_id(pool: &DbPool, clerk_id: &str) -> Result<Option<User>, Error> {
        sqlx::query_as::<_, User>("SELECT * FROM users WHERE clerk_id = ?")
            .bind(clerk_id)
            .fetch_optional(pool)
            .await
    }

    pub async fn find_by_email(pool: &DbPool, email: &str) -> Result<Option<User>, Error> {
        sqlx::query_as::<_, User>("SELECT * FROM users WHERE email = ?")
            .bind(email)
            .fetch_optional(pool)
            .await
    }

    /// 처음 로그인한 사용자를 만든다. 같은 계정의 요청이 동시에 와도 한 행만 남는다.
    /// 이 요청이 행을 만들었으면 true
    pub async fn create_if_absent(
        pool: &DbPool,
        clerk_id: &str,
        email: &str,
        role: &str,
    ) -> Result<bool, Error> {
        let result = sqlx::query(
            "INSERT INTO users (clerk_id, email, role) VALUES (?, ?, ?)
             ON DUPLICATE KEY UPDATE id = id",
        )
        .bind(clerk_id)
        .bind(email)
        .bind(role)
        .execute(pool)
        .await?;
        Ok(result.rows_affected() == 1)
    }

    pub async fn update_email_and_role(
        pool: &DbPool,
        id: i32,
        email: &str,
        role: &str,
    ) -> Result<u64, Error> {
        let result = sqlx::query("UPDATE users SET email = ?, role = ? WHERE id = ?")
            .bind(email)
            .bind(role)
            .bind(id)
            .execute(pool)
            .await?;
        Ok(result.rows_affected())
    }

    /// 지운 계정을 남긴다. 하루 지난 기록은 함께 지운다
    pub async fn record_deletion(pool: &DbPool, clerk_id: &str) -> Result<(), Error> {
        sqlx::query("DELETE FROM deleted_accounts WHERE deleted_at < NOW() - INTERVAL 1 DAY")
            .execute(pool)
            .await?;
        sqlx::query(
            "INSERT INTO deleted_accounts (clerk_id) VALUES (?)
             ON DUPLICATE KEY UPDATE deleted_at = CURRENT_TIMESTAMP",
        )
        .bind(clerk_id)
        .execute(pool)
        .await?;
        Ok(())
    }

    /// 이 계정을 지운 시각이 토큰 발급 시각(초) 이후인지
    pub async fn deleted_since(
        pool: &DbPool,
        clerk_id: &str,
        issued_at: i64,
    ) -> Result<bool, Error> {
        let found: Option<i64> = sqlx::query_scalar(
            "SELECT 1 FROM deleted_accounts WHERE clerk_id = ? AND deleted_at >= FROM_UNIXTIME(?)",
        )
        .bind(clerk_id)
        .bind(issued_at)
        .fetch_optional(pool)
        .await?;
        Ok(found.is_some())
    }

    pub async fn update(pool: &DbPool, id: i32, user: UpdateUser) -> Result<u64, Error> {
        let result = sqlx::query(
            "UPDATE users SET is_first_visit = COALESCE(?, is_first_visit), favorite_era = COALESCE(?, favorite_era) WHERE id = ?",
        )
        .bind(user.is_first_visit)
        .bind(&user.favorite_era)
        .bind(id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete(pool: &DbPool, id: i32) -> Result<u64, Error> {
        let result = sqlx::query("DELETE FROM users WHERE id = ?")
            .bind(id)
            .execute(pool)
            .await?;

        Ok(result.rows_affected())
    }

    pub async fn find_ratings(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<RatedConcertListItem>, Error> {
        sqlx::query_as::<_, RatedConcertListItem>(
            "SELECT
                c.id AS concert_id,
                c.title,
                c.poster_url,
                DATE_FORMAT(c.start_date, '%Y-%m-%d') AS start_date,
                c.facility_name,
                CAST(r.rating AS DOUBLE) AS my_rating,
                DATE_FORMAT(r.updated_at, '%Y-%m-%d %H:%i:%s') AS rated_at
             FROM user_concert_ratings r
             JOIN concerts c ON c.id = r.concert_id
             WHERE r.user_id = ?
             ORDER BY r.updated_at DESC, r.id DESC",
        )
        .bind(user_id)
        .fetch_all(pool)
        .await
    }

    pub async fn find_favorite_concerts(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteConcertItem>, Error> {
        sqlx::query_as::<_, FavoriteConcertItem>(
            "SELECT
                c.id AS concert_id,
                c.title,
                c.poster_url,
                DATE_FORMAT(c.start_date, '%Y-%m-%d') AS start_date,
                c.facility_name,
                DATE_FORMAT(f.created_at, '%Y-%m-%d %H:%i:%s') AS created_at
             FROM user_favorite_concerts f
             JOIN concerts c ON c.id = f.concert_id
             WHERE f.user_id = ?
             ORDER BY f.created_at DESC, f.id DESC",
        )
        .bind(user_id)
        .fetch_all(pool)
        .await
    }

    pub async fn add_favorite_concert(
        pool: &DbPool,
        user_id: i32,
        concert_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "INSERT INTO user_favorite_concerts (user_id, concert_id)
             VALUES (?, ?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .bind(concert_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_favorite_concert(
        pool: &DbPool,
        user_id: i32,
        concert_id: i32,
    ) -> Result<u64, Error> {
        let result =
            sqlx::query("DELETE FROM user_favorite_concerts WHERE user_id = ? AND concert_id = ?")
                .bind(user_id)
                .bind(concert_id)
                .execute(pool)
                .await?;

        Ok(result.rows_affected())
    }

    pub async fn find_favorite_artists(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteArtistItem>, Error> {
        sqlx::query_as::<_, FavoriteArtistItem>(
            "SELECT
                a.id AS artist_id,
                a.name,
                a.english_name,
                a.category,
                a.image_url,
                DATE_FORMAT(f.created_at, '%Y-%m-%d %H:%i:%s') AS created_at
             FROM user_favorite_artists f
             JOIN artists a ON a.id = f.artist_id
             WHERE f.user_id = ?
             ORDER BY f.created_at DESC, f.id DESC",
        )
        .bind(user_id)
        .fetch_all(pool)
        .await
    }

    pub async fn add_favorite_artist(
        pool: &DbPool,
        user_id: i32,
        artist_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "INSERT INTO user_favorite_artists (user_id, artist_id)
             VALUES (?, ?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .bind(artist_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_favorite_artist(
        pool: &DbPool,
        user_id: i32,
        artist_id: i32,
    ) -> Result<u64, Error> {
        let result =
            sqlx::query("DELETE FROM user_favorite_artists WHERE user_id = ? AND artist_id = ?")
                .bind(user_id)
                .bind(artist_id)
                .execute(pool)
                .await?;

        Ok(result.rows_affected())
    }

    pub async fn find_favorite_composers(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteComposerItem>, Error> {
        sqlx::query_as::<_, FavoriteComposerItem>(
            "SELECT
                c.id AS composer_id,
                c.name,
                c.full_name,
                c.english_name,
                c.period,
                c.avatar_url,
                DATE_FORMAT(f.created_at, '%Y-%m-%d %H:%i:%s') AS created_at
             FROM user_favorite_composers f
             JOIN composers c ON c.id = f.composer_id
             WHERE f.user_id = ?
             ORDER BY f.created_at DESC, f.id DESC",
        )
        .bind(user_id)
        .fetch_all(pool)
        .await
    }

    pub async fn add_favorite_composer(
        pool: &DbPool,
        user_id: i32,
        composer_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "INSERT INTO user_favorite_composers (user_id, composer_id)
             VALUES (?, ?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .bind(composer_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_favorite_composer(
        pool: &DbPool,
        user_id: i32,
        composer_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "DELETE FROM user_favorite_composers WHERE user_id = ? AND composer_id = ?",
        )
        .bind(user_id)
        .bind(composer_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn find_favorite_pieces(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoritePieceItem>, Error> {
        sqlx::query_as::<_, FavoritePieceItem>(
            "SELECT
                p.id AS piece_id,
                p.title,
                p.title_en,
                p.composer_id,
                c.name AS composer_name,
                c.english_name AS composer_name_en,
                c.avatar_url AS composer_avatar_url,
                DATE_FORMAT(f.created_at, '%Y-%m-%d %H:%i:%s') AS created_at
             FROM user_favorite_pieces f
             JOIN pieces p ON p.id = f.piece_id
             JOIN composers c ON c.id = p.composer_id
             WHERE f.user_id = ?
             ORDER BY f.created_at DESC, f.id DESC",
        )
        .bind(user_id)
        .fetch_all(pool)
        .await
    }

    pub async fn add_favorite_piece(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "INSERT INTO user_favorite_pieces (user_id, piece_id)
             VALUES (?, ?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .bind(piece_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_favorite_piece(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
    ) -> Result<u64, Error> {
        let result =
            sqlx::query("DELETE FROM user_favorite_pieces WHERE user_id = ? AND piece_id = ?")
                .bind(user_id)
                .bind(piece_id)
                .execute(pool)
                .await?;

        Ok(result.rows_affected())
    }

    /// 앨범 레퍼토리. 레퍼토리 묶음(find_favorites)과 공개 프로필 개수에는 넣지 않는다.
    pub async fn find_favorite_recordings(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoriteRecordingItem>, Error> {
        sqlx::query_as::<_, FavoriteRecordingItem>(
            "SELECT
                r.id AS recording_id,
                r.title,
                r.cover_url,
                DATE_FORMAT(r.release_date, '%Y-%m-%d') AS release_date,
                r.label,
                a.id AS artist_id,
                a.name AS artist_name,
                DATE_FORMAT(f.created_at, '%Y-%m-%d %H:%i:%s') AS created_at
             FROM user_favorite_recordings f
             JOIN recordings r ON r.id = f.recording_id
             JOIN artists a ON a.id = r.artist_id
             WHERE f.user_id = ?
             ORDER BY f.created_at DESC, f.id DESC",
        )
        .bind(user_id)
        .fetch_all(pool)
        .await
    }

    pub async fn add_favorite_recording(
        pool: &DbPool,
        user_id: i32,
        recording_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "INSERT INTO user_favorite_recordings (user_id, recording_id)
             VALUES (?, ?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .bind(recording_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_favorite_recording(
        pool: &DbPool,
        user_id: i32,
        recording_id: i32,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "DELETE FROM user_favorite_recordings WHERE user_id = ? AND recording_id = ?",
        )
        .bind(user_id)
        .bind(recording_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    /// 담은 연주(저장된 쌍 그대로). 레퍼토리 묶음(find_favorites)과 공개 프로필 개수에는 넣지 않는다(앨범과 같다).
    /// 공개 여부와 열 구간은 비교 화면과 같은 기준(`PUBLIC_COMPARISON_CTE`)으로 본다.
    /// 원본이 바뀐 연주를 따라가는 것은 서비스(`UserService::get_favorite_performances`)가 한다
    pub async fn find_favorite_performances(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Vec<FavoritePerformanceItem>, Error> {
        let sql = favorite_performance_sql(
            "user_favorite_performances f",
            "f.user_id = ? ORDER BY f.created_at DESC, f.id DESC",
        );
        let rows = sqlx::query_as::<_, FavoritePerformanceRow>(&sql)
            .bind(user_id)
            .fetch_all(pool)
            .await?;
        Ok(rows
            .into_iter()
            .map(FavoritePerformanceItem::from)
            .collect())
    }

    /// 저장되지 않은 (작품, 원본) 쌍 하나를 담은 연주 모양으로 읽는다. 담은 시각은 부르는 쪽이 채운다
    pub async fn find_performance_as_favorite(
        pool: &DbPool,
        piece_id: i32,
        source_id: u64,
    ) -> Result<Option<FavoritePerformanceItem>, Error> {
        let sql = favorite_performance_sql(
            "(SELECT ? AS piece_id, ? AS performance_source_id, CURRENT_TIMESTAMP AS created_at) f",
            "TRUE",
        );
        let row = sqlx::query_as::<_, FavoritePerformanceRow>(&sql)
            .bind(piece_id)
            .bind(source_id)
            .fetch_optional(pool)
            .await?;
        Ok(row.map(FavoritePerformanceItem::from))
    }

    /// 이 작품에서 이 원본의 연주를 이어받은 새 원본(`superseded_by_performance_id`).
    /// 주 연주자가 같은 새 원본만 본다(같은 녹음을 다른 업로드로 바꾼 경우). 연주자가 바뀐 교체는 따라가지 않는다
    pub async fn find_superseding_source(
        pool: &DbPool,
        piece_id: i32,
        source_id: u64,
    ) -> Result<Option<u64>, Error> {
        sqlx::query_scalar::<_, u64>(
            "SELECT newer.performance_source_id
             FROM performances older
             JOIN performances newer ON newer.id = older.superseded_by_performance_id
             WHERE older.piece_id = ?
               AND older.performance_source_id = ?
               AND older.publish_status = 'RETIRED'
               AND newer.piece_id = older.piece_id
               AND newer.performance_source_id IS NOT NULL
               AND newer.performance_source_id <> older.performance_source_id
               AND (
                   SELECT credit.artist_id FROM performance_credits credit
                   WHERE credit.performance_source_id = newer.performance_source_id
                   ORDER BY credit.is_primary DESC, credit.display_order, credit.id
                   LIMIT 1
               ) = (
                   SELECT credit.artist_id FROM performance_credits credit
                   WHERE credit.performance_source_id = older.performance_source_id
                   ORDER BY credit.is_primary DESC, credit.display_order, credit.id
                   LIMIT 1
               )
             GROUP BY newer.performance_source_id
             ORDER BY COUNT(*) DESC, MIN(newer.id)
             LIMIT 1",
        )
        .bind(piece_id)
        .bind(source_id)
        .fetch_optional(pool)
        .await
    }

    /// 후임 연주 없이 `source_replaced` 로 내려간 연주의 새 원본 후보. 내려간 구간에 지금 올라 있는
    /// 다른 원본 중 주 연주자가 같은 것이다. 부르는 쪽은 후보가 하나일 때만 따라간다
    pub async fn find_replacing_source_candidates(
        pool: &DbPool,
        piece_id: i32,
        source_id: u64,
    ) -> Result<Vec<u64>, Error> {
        sqlx::query_scalar::<_, u64>(
            "SELECT DISTINCT newer.performance_source_id
             FROM performances older
             JOIN performances newer
               ON newer.piece_id = older.piece_id
              AND newer.sector_id = older.sector_id
              AND newer.publish_status = 'PUBLISHED'
             WHERE older.piece_id = ?
               AND older.performance_source_id = ?
               AND older.publish_status = 'RETIRED'
               AND older.retire_reason = 'source_replaced'
               AND older.superseded_by_performance_id IS NULL
               AND newer.performance_source_id IS NOT NULL
               AND newer.performance_source_id <> older.performance_source_id
               AND (
                   SELECT credit.artist_id FROM performance_credits credit
                   WHERE credit.performance_source_id = newer.performance_source_id
                   ORDER BY credit.is_primary DESC, credit.display_order, credit.id
                   LIMIT 1
               ) = (
                   SELECT credit.artist_id FROM performance_credits credit
                   WHERE credit.performance_source_id = older.performance_source_id
                   ORDER BY credit.is_primary DESC, credit.display_order, credit.id
                   LIMIT 1
               )
             ORDER BY newer.performance_source_id",
        )
        .bind(piece_id)
        .bind(source_id)
        .fetch_all(pool)
        .await
    }

    /// 한 사용자가 한 작품에 담은 원본들
    pub async fn find_favorite_performance_sources(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
    ) -> Result<Vec<u64>, Error> {
        sqlx::query_scalar::<_, u64>(
            "SELECT performance_source_id FROM user_favorite_performances
             WHERE user_id = ? AND piece_id = ?",
        )
        .bind(user_id)
        .bind(piece_id)
        .fetch_all(pool)
        .await
    }

    /// 이 작품에 이 원본의 연주가 비교 화면에 올라 있는가. 담기 전에 쌍을 확인한다
    pub async fn is_public_performance(
        pool: &DbPool,
        piece_id: i32,
        source_id: u64,
    ) -> Result<bool, Error> {
        let sql = format!(
            "{PUBLIC_COMPARISON_CTE}
             SELECT COUNT(*)
             FROM ready_performance ready
             JOIN public_sector ON public_sector.sector_id = ready.sector_id
             WHERE ready.piece_id = ? AND ready.performance_source_id = ?"
        );
        let count: i64 = sqlx::query_scalar(&sql)
            .bind(piece_id)
            .bind(source_id)
            .fetch_one(pool)
            .await?;
        Ok(count > 0)
    }

    pub async fn add_favorite_performance(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
        source_id: u64,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "INSERT INTO user_favorite_performances (user_id, piece_id, performance_source_id)
             VALUES (?, ?, ?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .bind(piece_id)
        .bind(source_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_favorite_performance(
        pool: &DbPool,
        user_id: i32,
        piece_id: i32,
        source_id: u64,
    ) -> Result<u64, Error> {
        let result = sqlx::query(
            "DELETE FROM user_favorite_performances
             WHERE user_id = ? AND piece_id = ? AND performance_source_id = ?",
        )
        .bind(user_id)
        .bind(piece_id)
        .bind(source_id)
        .execute(pool)
        .await?;

        Ok(result.rows_affected())
    }

    pub async fn find_favorites(pool: &DbPool, user_id: i32) -> Result<FavoriteGroups, Error> {
        Ok(FavoriteGroups {
            concerts: Self::find_favorite_concerts(pool, user_id).await?,
            artists: Self::find_favorite_artists(pool, user_id).await?,
            composers: Self::find_favorite_composers(pool, user_id).await?,
            pieces: Self::find_favorite_pieces(pool, user_id).await?,
        })
    }

    pub async fn ensure_public_profile(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<UserPublicProfile, Error> {
        sqlx::query(
            "INSERT INTO user_public_profiles (user_id)
             VALUES (?)
             ON DUPLICATE KEY UPDATE user_id = user_id",
        )
        .bind(user_id)
        .execute(pool)
        .await?;

        Self::find_public_profile(pool, user_id)
            .await?
            .ok_or(Error::RowNotFound)
    }

    pub async fn find_public_profile(
        pool: &DbPool,
        user_id: i32,
    ) -> Result<Option<UserPublicProfile>, Error> {
        sqlx::query_as::<_, UserPublicProfile>(
            "SELECT
                user_id,
                display_name,
                bio,
                avatar_url,
                summary_public,
                ratings_public,
                favorites_public,
                collections_public
             FROM user_public_profiles
             WHERE user_id = ?",
        )
        .bind(user_id)
        .fetch_optional(pool)
        .await
    }

    pub async fn update_public_profile(
        pool: &DbPool,
        user_id: i32,
        profile: UpdateProfileVisibility,
    ) -> Result<UserPublicProfile, Error> {
        Self::ensure_public_profile(pool, user_id).await?;

        sqlx::query(
            "UPDATE user_public_profiles
             SET display_name = COALESCE(?, display_name),
                 bio = COALESCE(?, bio),
                 avatar_url = COALESCE(?, avatar_url),
                 summary_public = COALESCE(?, summary_public),
                 ratings_public = COALESCE(?, ratings_public),
                 favorites_public = COALESCE(?, favorites_public),
                 collections_public = COALESCE(?, collections_public),
                 updated_at = CURRENT_TIMESTAMP
             WHERE user_id = ?",
        )
        .bind(profile.display_name)
        .bind(profile.bio)
        .bind(profile.avatar_url)
        .bind(profile.summary_public)
        .bind(profile.ratings_public)
        .bind(profile.favorites_public)
        .bind(profile.collections_public)
        .bind(user_id)
        .execute(pool)
        .await?;

        Self::ensure_public_profile(pool, user_id).await
    }
}

/// 담은 연주 한 줄을 만드는 SQL. `favorites` 는 piece_id·performance_source_id·created_at 을 가진 `f`,
/// `condition` 은 WHERE 뒤(정렬 포함)다.
fn favorite_performance_sql(favorites: &str, condition: &str) -> String {
    format!(
        "{PUBLIC_COMPARISON_CTE}
         SELECT
            f.piece_id,
            f.performance_source_id AS source_id,
            piece.title AS piece_title,
            piece.title_en AS piece_title_en,
            composer.id AS composer_id,
            composer.name AS composer_name,
            composer.english_name AS composer_name_en,
            lead_credit.artist_id,
            lead_credit.artist_name,
            lead_credit.artist_name_en,
            lead_credit.image_url AS artist_image_url,
            shown.id AS performance_id,
            shown.sector_id,
            DATE_FORMAT(f.created_at, '%Y-%m-%d %H:%i:%s') AS created_at
         FROM {favorites}
         JOIN pieces piece ON piece.id = f.piece_id
         JOIN composers composer ON composer.id = piece.composer_id
         LEFT JOIN LATERAL (
            SELECT credit.artist_id,
                   artist.name AS artist_name,
                   artist.english_name AS artist_name_en,
                   artist.image_url
            FROM performance_credits credit
            JOIN artists artist ON artist.id = credit.artist_id
            WHERE credit.performance_source_id = f.performance_source_id
            ORDER BY credit.is_primary DESC, credit.display_order, credit.id
            LIMIT 1
         ) lead_credit ON TRUE
         LEFT JOIN LATERAL (
            SELECT ready.id, ready.sector_id
            FROM ready_performance ready
            JOIN public_sector ON public_sector.sector_id = ready.sector_id
            JOIN performance_sectors sector ON sector.id = ready.sector_id
            WHERE ready.piece_id = f.piece_id
              AND ready.performance_source_id = f.performance_source_id
            ORDER BY sector.display_order IS NULL, sector.display_order,
                     public_sector.first_start_ms, sector.id, ready.id
            LIMIT 1
         ) shown ON TRUE
         WHERE {condition}"
    )
}
