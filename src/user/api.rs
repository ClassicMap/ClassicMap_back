use super::model::{
    FavoriteArtistItem, FavoriteArtistRequest, FavoriteComposerItem, FavoriteComposerRequest,
    FavoriteConcertItem, FavoriteConcertRequest, FavoritePerformanceItem,
    FavoritePerformanceRequest, FavoritePieceItem, FavoritePieceRequest, FavoriteRecordingItem,
    FavoriteRecordingRequest, PublicProfileResponse, RatedConcertListItem, UpdateProfileVisibility,
    UpdateUser, User, UserPublicProfile,
};
use super::service::{UserService, FAVORITE_PERFORMANCE_NOT_FOUND};
use crate::auth::{AdminUser, AuthenticatedUser};
use crate::db::DbPool;
use crate::logger::Logger;
use rocket::http::Status;
use rocket::{serde::json::Json, State};

#[get("/users")]
pub async fn get_users(pool: &State<DbPool>, _admin: AdminUser) -> Result<Json<Vec<User>>, Status> {
    match UserService::get_all_users(pool).await {
        Ok(users) => Ok(Json(users)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get users: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[get("/users/<id>")]
pub async fn get_user(
    pool: &State<DbPool>,
    _admin: AdminUser,
    id: i32,
) -> Result<Json<Option<User>>, Status> {
    match UserService::get_user_by_id(pool, id).await {
        Ok(user) => Ok(Json(user)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get user {}: {}", id, e));
            Err(Status::InternalServerError)
        }
    }
}

/// 본인 행만 돌려준다(관리자는 누구든). 이메일·역할이 들어 있어 공개하지 않는다
#[get("/users/clerk/<clerk_id>")]
pub async fn get_user_by_clerk_id(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    clerk_id: &str,
) -> Result<Json<Option<User>>, Status> {
    if user.clerk_id == clerk_id {
        return Ok(Json(Some(user.user)));
    }
    if user.user.role != "admin" {
        return Err(Status::Forbidden);
    }
    match UserService::get_user_by_clerk_id(pool, clerk_id).await {
        Ok(user) => Ok(Json(user)),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to get user by clerk_id {}: {}", clerk_id, e),
            );
            Err(Status::InternalServerError)
        }
    }
}

#[get("/users/email/<email>")]
pub async fn get_user_by_email(
    pool: &State<DbPool>,
    _admin: AdminUser,
    email: &str,
) -> Result<Json<Option<User>>, Status> {
    match UserService::get_user_by_email(pool, email).await {
        Ok(user) => Ok(Json(user)),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to get user by email {}: {}", email, e),
            );
            Err(Status::InternalServerError)
        }
    }
}

#[put("/users/<id>", data = "<user>")]
pub async fn update_user(
    pool: &State<DbPool>,
    _admin: AdminUser,
    id: i32,
    user: Json<UpdateUser>,
) -> Result<Json<u64>, Status> {
    match UserService::update_user(pool, id, user.into_inner()).await {
        Ok(rows) => Ok(Json(rows)),
        Err(e) => {
            Logger::error("API", &format!("Failed to update user {}: {}", id, e));
            Err(Status::InternalServerError)
        }
    }
}

#[delete("/users/<id>")]
pub async fn delete_user(
    pool: &State<DbPool>,
    _admin: AdminUser,
    id: i32,
) -> Result<Json<u64>, Status> {
    match UserService::delete_user(pool, id).await {
        Ok(rows) => Ok(Json(rows)),
        Err(e) => {
            Logger::error("API", &format!("Failed to delete user {}: {}", id, e));
            Err(Status::InternalServerError)
        }
    }
}

fn mutation_status(result: Result<u64, String>, action: &str) -> Result<Status, Status> {
    match result {
        Ok(_) => Ok(Status::Ok),
        Err(e) => {
            Logger::error("API", &format!("Failed to {}: {}", action, e));
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

/// 계정 삭제. 앱이 Clerk 계정을 지우기 전에 부른다.
/// users 를 참조하는 표(평가·담기·공개 프로필·취향·들은 기록)는 모두 CASCADE 로 함께 지워진다
#[delete("/me")]
pub async fn delete_me(pool: &State<DbPool>, user: AuthenticatedUser) -> Result<Status, Status> {
    match UserService::delete_account(pool, user.user.id, &user.clerk_id).await {
        Ok(()) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to delete account {}: {}", user.user.id, e),
            );
            Err(Status::InternalServerError)
        }
    }
}

#[get("/me/ratings")]
pub async fn get_my_ratings(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<RatedConcertListItem>>, Status> {
    match UserService::get_my_ratings(pool, user.user.id).await {
        Ok(ratings) => Ok(Json(ratings)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get my ratings: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[get("/me/favorites/concerts")]
pub async fn get_my_favorite_concerts(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<FavoriteConcertItem>>, Status> {
    match UserService::get_favorite_concerts(pool, user.user.id).await {
        Ok(favorites) => Ok(Json(favorites)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get favorite concerts: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[post("/me/favorites/concerts", data = "<favorite>")]
pub async fn add_my_favorite_concert(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    favorite: Json<FavoriteConcertRequest>,
) -> Result<Status, Status> {
    mutation_status(
        UserService::add_favorite_concert(pool, user.user.id, favorite.concert_id).await,
        "add favorite concert",
    )
}

#[delete("/me/favorites/concerts/<concert_id>")]
pub async fn delete_my_favorite_concert(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    concert_id: i32,
) -> Result<Status, Status> {
    match UserService::delete_favorite_concert(pool, user.user.id, concert_id).await {
        Ok(_) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error("API", &format!("Failed to delete favorite concert: {}", e));
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

#[get("/me/favorites/artists")]
pub async fn get_my_favorite_artists(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<FavoriteArtistItem>>, Status> {
    match UserService::get_favorite_artists(pool, user.user.id).await {
        Ok(favorites) => Ok(Json(favorites)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get favorite artists: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[post("/me/favorites/artists", data = "<favorite>")]
pub async fn add_my_favorite_artist(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    favorite: Json<FavoriteArtistRequest>,
) -> Result<Status, Status> {
    mutation_status(
        UserService::add_favorite_artist(pool, user.user.id, favorite.artist_id).await,
        "add favorite artist",
    )
}

#[delete("/me/favorites/artists/<artist_id>")]
pub async fn delete_my_favorite_artist(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    artist_id: i32,
) -> Result<Status, Status> {
    match UserService::delete_favorite_artist(pool, user.user.id, artist_id).await {
        Ok(_) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error("API", &format!("Failed to delete favorite artist: {}", e));
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

#[get("/me/favorites/composers")]
pub async fn get_my_favorite_composers(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<FavoriteComposerItem>>, Status> {
    match UserService::get_favorite_composers(pool, user.user.id).await {
        Ok(favorites) => Ok(Json(favorites)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get favorite composers: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[post("/me/favorites/composers", data = "<favorite>")]
pub async fn add_my_favorite_composer(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    favorite: Json<FavoriteComposerRequest>,
) -> Result<Status, Status> {
    mutation_status(
        UserService::add_favorite_composer(pool, user.user.id, favorite.composer_id).await,
        "add favorite composer",
    )
}

#[delete("/me/favorites/composers/<composer_id>")]
pub async fn delete_my_favorite_composer(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    composer_id: i32,
) -> Result<Status, Status> {
    match UserService::delete_favorite_composer(pool, user.user.id, composer_id).await {
        Ok(_) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error("API", &format!("Failed to delete favorite composer: {}", e));
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

#[get("/me/favorites/pieces")]
pub async fn get_my_favorite_pieces(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<FavoritePieceItem>>, Status> {
    match UserService::get_favorite_pieces(pool, user.user.id).await {
        Ok(favorites) => Ok(Json(favorites)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get favorite pieces: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[post("/me/favorites/pieces", data = "<favorite>")]
pub async fn add_my_favorite_piece(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    favorite: Json<FavoritePieceRequest>,
) -> Result<Status, Status> {
    mutation_status(
        UserService::add_favorite_piece(pool, user.user.id, favorite.piece_id).await,
        "add favorite piece",
    )
}

#[delete("/me/favorites/pieces/<piece_id>")]
pub async fn delete_my_favorite_piece(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    piece_id: i32,
) -> Result<Status, Status> {
    match UserService::delete_favorite_piece(pool, user.user.id, piece_id).await {
        Ok(_) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error("API", &format!("Failed to delete favorite piece: {}", e));
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

#[get("/me/favorites/recordings")]
pub async fn get_my_favorite_recordings(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<FavoriteRecordingItem>>, Status> {
    match UserService::get_favorite_recordings(pool, user.user.id).await {
        Ok(favorites) => Ok(Json(favorites)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get favorite recordings: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[post("/me/favorites/recordings", data = "<favorite>")]
pub async fn add_my_favorite_recording(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    favorite: Json<FavoriteRecordingRequest>,
) -> Result<Status, Status> {
    mutation_status(
        UserService::add_favorite_recording(pool, user.user.id, favorite.recording_id).await,
        "add favorite recording",
    )
}

#[delete("/me/favorites/recordings/<recording_id>")]
pub async fn delete_my_favorite_recording(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    recording_id: i32,
) -> Result<Status, Status> {
    match UserService::delete_favorite_recording(pool, user.user.id, recording_id).await {
        Ok(_) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to delete favorite recording: {}", e),
            );
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

#[get("/me/favorites/performances")]
pub async fn get_my_favorite_performances(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<Vec<FavoritePerformanceItem>>, Status> {
    match UserService::get_favorite_performances(pool, user.user.id).await {
        Ok(favorites) => Ok(Json(favorites)),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to get favorite performances: {}", e),
            );
            Err(Status::InternalServerError)
        }
    }
}

/// 비교 화면에 올라 있지 않은 (작품, 원본) 쌍이면 404
#[post("/me/favorites/performances", data = "<favorite>")]
pub async fn add_my_favorite_performance(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    favorite: Json<FavoritePerformanceRequest>,
) -> Result<Status, Status> {
    let result = UserService::add_favorite_performance(
        pool,
        user.user.id,
        favorite.piece_id,
        favorite.source_id,
    )
    .await;
    if matches!(&result, Err(e) if e == FAVORITE_PERFORMANCE_NOT_FOUND) {
        return Err(Status::NotFound);
    }
    mutation_status(result, "add favorite performance")
}

#[delete("/me/favorites/performances/<piece_id>/<source_id>")]
pub async fn delete_my_favorite_performance(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    piece_id: i32,
    source_id: u64,
) -> Result<Status, Status> {
    match UserService::delete_favorite_performance(pool, user.user.id, piece_id, source_id).await {
        Ok(_) => Ok(Status::NoContent),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to delete favorite performance: {}", e),
            );
            if e.contains("must be positive") {
                Err(Status::BadRequest)
            } else {
                Err(Status::InternalServerError)
            }
        }
    }
}

#[get("/me/profile-visibility")]
pub async fn get_my_profile_visibility(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
) -> Result<Json<UserPublicProfile>, Status> {
    match UserService::get_profile_visibility(pool, user.user.id).await {
        Ok(profile) => Ok(Json(profile)),
        Err(e) => {
            Logger::error("API", &format!("Failed to get profile visibility: {}", e));
            Err(Status::InternalServerError)
        }
    }
}

#[put("/me/profile-visibility", data = "<profile>")]
pub async fn update_my_profile_visibility(
    pool: &State<DbPool>,
    user: AuthenticatedUser,
    profile: Json<UpdateProfileVisibility>,
) -> Result<Json<UserPublicProfile>, Status> {
    match UserService::update_profile_visibility(pool, user.user.id, profile.into_inner()).await {
        Ok(updated) => Ok(Json(updated)),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to update profile visibility: {}", e),
            );
            Err(Status::InternalServerError)
        }
    }
}

// /users/clerk/<id> · /users/email/<id> 와 경로 모양이 겹친다.
// 리터럴 세그먼트를 가진 쪽을 먼저 시도하도록 순위를 뒤로 둔다.
#[get("/users/<id>/public-profile", rank = 2)]
pub async fn get_public_profile(
    pool: &State<DbPool>,
    id: i32,
) -> Result<Json<Option<PublicProfileResponse>>, Status> {
    match UserService::get_public_profile(pool, id).await {
        Ok(profile) => Ok(Json(profile)),
        Err(e) => {
            Logger::error(
                "API",
                &format!("Failed to get public profile {}: {}", id, e),
            );
            Err(Status::InternalServerError)
        }
    }
}
