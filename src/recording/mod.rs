pub mod album_sync;
pub mod api;
pub mod apple_music;
pub mod browse;
pub mod model;
pub mod repository;
pub mod service;

pub use api::*;

/// 목록에서 뺄 중복 음반(recording_duplicates, 202612190030)을 거르는 조건. `alias` 는 recordings 별칭.
/// /recordings/<id> 직접 조회에는 쓰지 않는다(옛 링크·즐겨찾기로 들어오는 길을 그대로 둔다).
pub fn not_duplicate(alias: &str) -> String {
    format!(
        "NOT EXISTS (SELECT 1 FROM recording_duplicates dup WHERE dup.recording_id = {alias}.id)"
    )
}
