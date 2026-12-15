use rocket::{http::Status, serde::json::Json, State};

use super::model::{
    AdminAlbumLink, AdminAlbumLinkPage, ApproveAlbumLink, PieceAlbumLink, RecordingTrackVideos,
    RejectAlbumLink,
};
use super::repository::{AlbumLinkError, AlbumLinkRepository};
use crate::auth::ModeratorUser;
use crate::db::DbPool;
use crate::logger::Logger;

const DEFAULT_ADMIN_PAGE: u32 = 50;

fn status_of(error: AlbumLinkError, context: &str) -> (Status, String) {
    match error {
        AlbumLinkError::NotFound => (Status::NotFound, error.to_string()),
        AlbumLinkError::BadRequest(message) => (Status::BadRequest, message),
        AlbumLinkError::Database(_) => {
            Logger::error("API", &format!("{context}: {error}"));
            (Status::InternalServerError, "internal error".to_string())
        }
    }
}

/// 곡 화면: 그 곡의 공개 비교 연주가 어느 앨범·트랙인지. 연결이 없는 연주는 나오지 않는다
#[get("/pieces/<piece_id>/album-links")]
pub async fn get_piece_album_links(
    pool: &State<DbPool>,
    piece_id: i32,
) -> Result<Json<Vec<PieceAlbumLink>>, Status> {
    AlbumLinkRepository::find_piece_links(pool, piece_id)
        .await
        .map(Json)
        .map_err(|error| status_of(error, &format!("piece {piece_id} album links")).0)
}

/// 앨범 화면: 이 앨범 트랙에 걸린 공개 비교 연주
#[get("/recordings/<recording_id>/videos")]
pub async fn get_recording_videos(
    pool: &State<DbPool>,
    recording_id: i32,
) -> Result<Json<Vec<RecordingTrackVideos>>, Status> {
    AlbumLinkRepository::find_recording_videos(pool, recording_id)
        .await
        .map(Json)
        .map_err(|error| status_of(error, &format!("recording {recording_id} videos")).0)
}

/// 검수 목록. 기본은 검수 대기(REVIEW_REQUIRED), id 순서로 cursor 다음부터
#[get("/admin/album-links?<status>&<cursor>&<limit>")]
pub async fn get_admin_album_links(
    pool: &State<DbPool>,
    status: Option<String>,
    cursor: Option<u64>,
    limit: Option<u32>,
    _moderator: ModeratorUser,
) -> Result<Json<AdminAlbumLinkPage>, (Status, String)> {
    AlbumLinkRepository::find_admin_page(
        pool,
        status.as_deref().unwrap_or("REVIEW_REQUIRED"),
        cursor,
        limit.unwrap_or(DEFAULT_ADMIN_PAGE),
    )
    .await
    .map(Json)
    .map_err(|error| status_of(error, "admin album links"))
}

#[post("/admin/album-links/<id>/approve", data = "<request>")]
pub async fn approve_album_link(
    pool: &State<DbPool>,
    id: u64,
    request: Json<ApproveAlbumLink>,
    _moderator: ModeratorUser,
) -> Result<Json<AdminAlbumLink>, (Status, String)> {
    AlbumLinkRepository::approve(pool, id, &request)
        .await
        .map(Json)
        .map_err(|error| status_of(error, &format!("approve album link {id}")))
}

#[post("/admin/album-links/<id>/reject", data = "<request>")]
pub async fn reject_album_link(
    pool: &State<DbPool>,
    id: u64,
    request: Json<RejectAlbumLink>,
    _moderator: ModeratorUser,
) -> Result<Json<AdminAlbumLink>, (Status, String)> {
    AlbumLinkRepository::reject(pool, id, &request.reason)
        .await
        .map(Json)
        .map_err(|error| status_of(error, &format!("reject album link {id}")))
}
