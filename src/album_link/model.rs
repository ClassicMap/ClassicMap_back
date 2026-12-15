use serde::{Deserialize, Serialize};
use serde_json::Value;
use sqlx::FromRow;

/// `GET /pieces/{pieceId}/album-links` 한 줄: 공개 비교 연주 하나가 실린 앨범·트랙
#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct PieceAlbumLink {
    pub performance_id: i32,
    pub video_id: String,
    pub album: LinkedAlbum,
    /// 트랙을 못 정한(전곡 등) 앨범 단위 연결이면 null
    pub track: Option<LinkedTrack>,
}

#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct LinkedAlbum {
    pub recording_id: i32,
    pub title: String,
    pub cover_url: Option<String>,
    pub year: String,
    pub label: Option<String>,
    pub apple_music_url: Option<String>,
}

#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct LinkedTrack {
    pub track_id: u64,
    pub disc_number: u16,
    pub track_number: u16,
    pub title: String,
    pub duration_ms: Option<u32>,
    pub apple_music_url: Option<String>,
}

/// `GET /recordings/{recordingId}/videos` 한 묶음: 트랙 하나에 걸린 공개 비교 연주.
/// 트랙 없이 앨범에만 걸린 영상은 trackId null 묶음으로 맨 뒤에 온다
#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct RecordingTrackVideos {
    pub track_id: Option<u64>,
    pub disc_number: Option<u16>,
    pub track_number: Option<u16>,
    pub performances: Vec<RecordingVideoPerformance>,
}

#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct RecordingVideoPerformance {
    pub performance_id: i32,
    pub piece_id: i32,
    pub artist_id: Option<i32>,
    pub sector_id: i32,
    pub video_id: String,
    /// YouTube 영상 안 초(시작은 내림, 끝은 올림)
    pub start_time: u32,
    pub end_time: u32,
}

#[derive(Debug, FromRow)]
pub struct PieceAlbumLinkRow {
    pub performance_id: i32,
    pub video_id: String,
    pub recording_id: i32,
    pub title: String,
    pub cover_url: Option<String>,
    pub year: String,
    pub label: Option<String>,
    pub apple_music_id: Option<String>,
    pub apple_music_url: Option<String>,
    pub track_id: Option<u64>,
    pub disc_number: Option<u16>,
    pub track_number: Option<u16>,
    pub track_title: Option<String>,
    pub duration_ms: Option<u32>,
    pub apple_track_id: Option<String>,
}

#[derive(Debug, FromRow)]
pub struct RecordingVideoRow {
    pub track_id: Option<u64>,
    pub disc_number: Option<u16>,
    pub track_number: Option<u16>,
    pub performance_id: i32,
    pub piece_id: i32,
    pub artist_id: Option<i32>,
    pub sector_id: i32,
    pub video_id: String,
    pub video_start_ms: u64,
    pub video_end_ms: u64,
}

/// 검수 목록 한 줄
#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct AdminAlbumLink {
    pub id: u64,
    pub status: String,
    pub performance_source_id: u64,
    pub video_id: String,
    pub apple_album_id: String,
    pub apple_track_id: Option<String>,
    pub recording_id: Option<i32>,
    pub track_id: Option<u64>,
    pub match_method: String,
    pub is_primary: bool,
    /// 설명란에서 읽은 앨범·℗·발매일·트랙명, 판정 이유, 다른 판 후보
    pub evidence: Value,
    pub review_note: Option<String>,
    pub album: Option<LinkedAlbum>,
    pub track: Option<LinkedTrack>,
}

#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct AdminAlbumLinkPage {
    pub items: Vec<AdminAlbumLink>,
    pub next_cursor: Option<u64>,
}

#[derive(Debug, FromRow)]
pub struct AdminAlbumLinkRow {
    pub id: u64,
    pub link_status: String,
    pub performance_source_id: u64,
    pub video_id: String,
    pub apple_album_id: String,
    pub apple_track_id: Option<String>,
    pub recording_id: Option<i32>,
    pub track_id: Option<u64>,
    pub match_method: String,
    pub is_primary: bool,
    pub evidence: sqlx::types::Json<Value>,
    pub review_note: Option<String>,
    pub album_title: Option<String>,
    pub cover_url: Option<String>,
    pub year: Option<String>,
    pub label: Option<String>,
    pub apple_music_id: Option<String>,
    pub apple_music_url: Option<String>,
    pub disc_number: Option<u16>,
    pub track_number: Option<u16>,
    pub track_title: Option<String>,
    pub duration_ms: Option<u32>,
}

/// 승인. 아무것도 주지 않으면 제안된 판·트랙 그대로.
/// 다른 판을 고를 때는 DB 의 `recordingId`(+`trackId`) 나, 아직 DB 에 없는 판이면 `appleAlbumId`(+`appleTrackId`)
#[derive(Debug, Clone, Default, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct ApproveAlbumLink {
    #[serde(default)]
    pub recording_id: Option<i32>,
    #[serde(default)]
    pub track_id: Option<u64>,
    #[serde(default)]
    pub apple_album_id: Option<String>,
    #[serde(default)]
    pub apple_track_id: Option<String>,
    #[serde(default)]
    pub note: Option<String>,
}

#[derive(Debug, Clone, Deserialize)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct RejectAlbumLink {
    pub reason: String,
}
