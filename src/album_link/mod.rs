//! 비교 영상(performance_sources) → 애플뮤직 앨범·트랙 연결.
//!
//! 연결 줄은 영상 단위이고 열쇠는 애플 앨범 id 다(`performance_source_album_links`).
//! - `catalog`: 애플뮤직에서 받은 앨범·트랙 스냅숏(JSONL + SHA-256 manifest)
//! - `store`: 적재기와 검수 API 가 같이 쓰는 트랜잭션 도우미(앨범 줄 고르기, 트랙 찾기, 참여자 채우기)

pub mod catalog;
pub mod store;
