use serde_json::json;
use std::fmt;

use super::model::{
    AdminAlbumLink, AdminAlbumLinkPage, AdminAlbumLinkRow, ApproveAlbumLink, LinkedAlbum,
    LinkedTrack, PieceAlbumLink, PieceAlbumLinkRow, RecordingTrackVideos,
    RecordingVideoPerformance, RecordingVideoRow,
};
use super::store::{self, apple_track_id_of, is_apple_id, HIDDEN_AVAILABILITY, LINK_STATUSES};
use crate::comparison::repository::PUBLIC_COMPARISON_CTE;
use crate::db::DbPool;

const DEFAULT_STOREFRONT: &str = "us";
pub const MAX_REVIEW_NOTE_CHARS: usize = 500;
pub const MAX_PAGE: u32 = 200;

#[derive(Debug)]
pub enum AlbumLinkError {
    NotFound,
    BadRequest(String),
    Database(sqlx::Error),
}

impl fmt::Display for AlbumLinkError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::NotFound => formatter.write_str("연결을 찾을 수 없음"),
            Self::BadRequest(message) => formatter.write_str(message),
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
        }
    }
}

impl From<sqlx::Error> for AlbumLinkError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

fn bad(message: impl Into<String>) -> AlbumLinkError {
    AlbumLinkError::BadRequest(message.into())
}

/// 앨범의 애플뮤직 링크. 동기화가 받은 주소가 없으면 id 로 만든다
pub fn album_url(apple_music_url: Option<&str>, apple_music_id: Option<&str>) -> Option<String> {
    apple_music_url
        .filter(|url| !url.is_empty())
        .map(str::to_string)
        .or_else(|| {
            apple_music_id
                .filter(|id| is_apple_id(id))
                .map(|id| format!("https://music.apple.com/{DEFAULT_STOREFRONT}/album/{id}"))
        })
}

/// 트랙 링크는 앨범 링크에 `i=<애플 트랙 id>` 를 붙인다
pub fn track_url(album_url: Option<&str>, apple_track_id: Option<&str>) -> Option<String> {
    let album_url = album_url?;
    let track = apple_track_id.filter(|id| is_apple_id(id))?;
    let separator = if album_url.contains('?') { '&' } else { '?' };
    Some(format!("{album_url}{separator}i={track}"))
}

/// 공개 비교 연주 → 그 연주의 YouTube 영상 → 공개 대표 연결 → 앨범·트랙.
/// 이어 붙인 원본이면 구간이 든 조각의 YouTube 영상으로 찾는다(비교 화면과 같은 규칙)
fn linked_ready_from() -> String {
    format!(
        "FROM ready_performance ready
         JOIN public_sector ON public_sector.sector_id = ready.sector_id
         JOIN performance_sources source ON source.id = ready.performance_source_id
         LEFT JOIN assembled_source_items item
           ON item.assembled_source_id = source.id
          AND item.provider = 'youtube'
          AND item.assembled_start_ms <= ready.start_ms
          AND ready.start_ms < item.assembled_end_ms
         JOIN performance_sources link_source
           ON link_source.provider = 'youtube'
          AND link_source.provider_video_id = COALESCE(item.provider_video_id, source.provider_video_id)
          AND link_source.availability_status NOT IN ({HIDDEN_AVAILABILITY})
         JOIN performance_source_album_links link
           ON link.performance_source_id = link_source.id
          AND link.link_status = 'PUBLISHED'
          AND link.is_primary = TRUE
          AND link.recording_id IS NOT NULL
         JOIN recordings recording ON recording.id = link.recording_id
         LEFT JOIN recording_tracks track
           ON track.id = link.track_id
          AND track.recording_id = link.recording_id"
    )
}

const VIDEO_ID: &str = "CAST(COALESCE(item.provider_video_id, source.provider_video_id)
                             AS CHAR CHARACTER SET utf8mb4)";

fn linked_album(
    recording_id: i32,
    title: String,
    cover_url: Option<String>,
    year: String,
    label: Option<String>,
    apple_music_url: Option<String>,
) -> LinkedAlbum {
    LinkedAlbum {
        recording_id,
        title,
        cover_url,
        year,
        label,
        apple_music_url,
    }
}

pub fn piece_link_from_row(row: PieceAlbumLinkRow) -> PieceAlbumLink {
    let album_link = album_url(
        row.apple_music_url.as_deref(),
        row.apple_music_id.as_deref(),
    );
    let track = match (row.track_id, row.track_number, row.track_title) {
        (Some(track_id), Some(track_number), Some(title)) => Some(LinkedTrack {
            track_id,
            disc_number: row.disc_number.unwrap_or(1),
            track_number,
            title,
            duration_ms: row.duration_ms,
            apple_music_url: track_url(album_link.as_deref(), row.apple_track_id.as_deref()),
        }),
        _ => None,
    };
    PieceAlbumLink {
        performance_id: row.performance_id,
        video_id: row.video_id,
        album: linked_album(
            row.recording_id,
            row.title,
            row.cover_url,
            row.year,
            row.label,
            album_link,
        ),
        track,
    }
}

/// 트랙 순서대로 묶고 트랙 없는 연결은 맨 뒤 한 묶음으로
pub fn group_recording_videos(rows: Vec<RecordingVideoRow>) -> Vec<RecordingTrackVideos> {
    let mut groups: Vec<RecordingTrackVideos> = Vec::new();
    for row in rows {
        let performance = RecordingVideoPerformance {
            performance_id: row.performance_id,
            piece_id: row.piece_id,
            artist_id: row.artist_id,
            sector_id: row.sector_id,
            video_id: row.video_id,
            start_time: u32::try_from(row.video_start_ms / 1000).unwrap_or(u32::MAX),
            end_time: u32::try_from(row.video_end_ms.div_ceil(1000)).unwrap_or(u32::MAX),
        };
        match groups.last_mut() {
            Some(group) if group.track_id == row.track_id => group.performances.push(performance),
            _ => groups.push(RecordingTrackVideos {
                track_id: row.track_id,
                disc_number: row.disc_number,
                track_number: row.track_number,
                performances: vec![performance],
            }),
        }
    }
    groups
}

fn admin_from_row(row: AdminAlbumLinkRow) -> AdminAlbumLink {
    let album_link = album_url(
        row.apple_music_url.as_deref(),
        row.apple_music_id.as_deref(),
    );
    let album = match (row.recording_id, row.album_title, row.year) {
        (Some(recording_id), Some(title), Some(year)) => Some(linked_album(
            recording_id,
            title,
            row.cover_url,
            year,
            row.label,
            album_link.clone(),
        )),
        _ => None,
    };
    let track = match (row.track_id, row.track_number, row.track_title) {
        (Some(track_id), Some(track_number), Some(title)) => Some(LinkedTrack {
            track_id,
            disc_number: row.disc_number.unwrap_or(1),
            track_number,
            title,
            duration_ms: row.duration_ms,
            apple_music_url: track_url(album_link.as_deref(), row.apple_track_id.as_deref()),
        }),
        _ => None,
    };
    AdminAlbumLink {
        id: row.id,
        status: row.link_status,
        performance_source_id: row.performance_source_id,
        video_id: row.video_id,
        apple_album_id: row.apple_album_id,
        apple_track_id: row.apple_track_id,
        recording_id: row.recording_id,
        track_id: row.track_id,
        match_method: row.match_method,
        is_primary: row.is_primary,
        evidence: row.evidence.0,
        review_note: row.review_note,
        album,
        track,
    }
}

const ADMIN_SELECT: &str = "SELECT link.id,
        CAST(link.link_status AS CHAR CHARACTER SET utf8mb4) AS link_status,
        link.performance_source_id,
        CAST(source.provider_video_id AS CHAR CHARACTER SET utf8mb4) AS video_id,
        CAST(link.apple_album_id AS CHAR CHARACTER SET utf8mb4) AS apple_album_id,
        CAST(link.apple_track_id AS CHAR CHARACTER SET utf8mb4) AS apple_track_id,
        link.recording_id, link.track_id,
        CAST(link.match_method AS CHAR CHARACTER SET utf8mb4) AS match_method,
        link.is_primary, link.evidence, link.review_note,
        recording.title AS album_title, recording.cover_url, recording.year, recording.label,
        recording.apple_music_id, recording.apple_music_url,
        track.disc_number, track.track_number, track.title AS track_title, track.duration_ms
     FROM performance_source_album_links link
     JOIN performance_sources source ON source.id = link.performance_source_id
     LEFT JOIN recordings recording ON recording.id = link.recording_id
     LEFT JOIN recording_tracks track
       ON track.id = link.track_id AND track.recording_id = link.recording_id";

pub struct AlbumLinkRepository;

impl AlbumLinkRepository {
    pub async fn find_piece_links(
        pool: &DbPool,
        piece_id: i32,
    ) -> Result<Vec<PieceAlbumLink>, AlbumLinkError> {
        let sql = format!(
            "{PUBLIC_COMPARISON_CTE}
             SELECT ready.id AS performance_id,
                    {VIDEO_ID} AS video_id,
                    recording.id AS recording_id, recording.title, recording.cover_url,
                    recording.year, recording.label, recording.apple_music_id,
                    recording.apple_music_url,
                    track.id AS track_id, track.disc_number, track.track_number,
                    track.title AS track_title, track.duration_ms,
                    CAST(link.apple_track_id AS CHAR CHARACTER SET utf8mb4) AS apple_track_id
             {}
             WHERE ready.piece_id = ?
             ORDER BY ready.sector_id, ready.id",
            linked_ready_from()
        );
        let rows = sqlx::query_as::<_, PieceAlbumLinkRow>(&sql)
            .bind(piece_id)
            .fetch_all(pool)
            .await?;
        Ok(rows.into_iter().map(piece_link_from_row).collect())
    }

    /// 같은 애플 앨범이 DB 에 여러 줄이면 어느 줄로 들어와도 같은 영상들이 보이게 함께 찾는다
    pub async fn find_recording_videos(
        pool: &DbPool,
        recording_id: i32,
    ) -> Result<Vec<RecordingTrackVideos>, AlbumLinkError> {
        let sql = format!(
            "{PUBLIC_COMPARISON_CTE}
             SELECT track.id AS track_id, track.disc_number, track.track_number,
                    ready.id AS performance_id, ready.piece_id,
                    (SELECT credit.artist_id FROM performance_credits credit
                     WHERE credit.performance_source_id = ready.performance_source_id
                       AND credit.is_primary = TRUE
                     ORDER BY credit.id LIMIT 1) AS artist_id,
                    ready.sector_id,
                    {VIDEO_ID} AS video_id,
                    CAST(CASE WHEN item.assembled_source_id IS NULL THEN ready.start_ms
                              ELSE ready.start_ms - item.assembled_start_ms + item.track_start_ms
                         END AS UNSIGNED) AS video_start_ms,
                    CAST(CASE WHEN item.assembled_source_id IS NULL THEN ready.end_ms
                              ELSE ready.end_ms - item.assembled_start_ms + item.track_start_ms
                         END AS UNSIGNED) AS video_end_ms
             {}
             WHERE recording.id IN (
                 SELECT same.id FROM recordings base
                 JOIN recordings same
                   ON same.id = base.id
                   OR (base.apple_music_id IS NOT NULL AND base.apple_music_id <> ''
                       AND same.apple_music_id = base.apple_music_id)
                 WHERE base.id = ?)
             ORDER BY track.id IS NULL, track.disc_number, track.track_number, track.id,
                      ready.piece_id, ready.sector_id, ready.id",
            linked_ready_from()
        );
        let rows = sqlx::query_as::<_, RecordingVideoRow>(&sql)
            .bind(recording_id)
            .fetch_all(pool)
            .await?;
        Ok(group_recording_videos(rows))
    }

    pub async fn find_admin_page(
        pool: &DbPool,
        status: &str,
        cursor: Option<u64>,
        limit: u32,
    ) -> Result<AdminAlbumLinkPage, AlbumLinkError> {
        if !LINK_STATUSES.contains(&status) {
            return Err(bad(format!(
                "status 는 {} 중 하나여야 함",
                LINK_STATUSES.join("·")
            )));
        }
        let limit = limit.clamp(1, MAX_PAGE);
        let mut rows = sqlx::query_as::<_, AdminAlbumLinkRow>(&format!(
            "{ADMIN_SELECT} WHERE link.link_status = ? AND link.id > ? ORDER BY link.id LIMIT ?"
        ))
        .bind(status)
        .bind(cursor.unwrap_or(0))
        .bind(limit + 1)
        .fetch_all(pool)
        .await?;
        let next_cursor = if rows.len() > limit as usize {
            rows.truncate(limit as usize);
            rows.last().map(|row| row.id)
        } else {
            None
        };
        Ok(AdminAlbumLinkPage {
            items: rows.into_iter().map(admin_from_row).collect(),
            next_cursor,
        })
    }

    pub async fn find_admin(pool: &DbPool, id: u64) -> Result<AdminAlbumLink, AlbumLinkError> {
        sqlx::query_as::<_, AdminAlbumLinkRow>(&format!("{ADMIN_SELECT} WHERE link.id = ?"))
            .bind(id)
            .fetch_optional(pool)
            .await?
            .map(admin_from_row)
            .ok_or(AlbumLinkError::NotFound)
    }

    /// 승인. 판·트랙이 DB 에 있으면 PUBLISHED(영상의 대표로), 없으면 APPROVED 로 두고 적재기가 앨범을 넣으면 공개한다.
    /// 다른 판을 고르면 그 판 줄을 승인하고 원래 줄은 REJECTED 로 남긴다
    pub async fn approve(
        pool: &DbPool,
        id: u64,
        request: &ApproveAlbumLink,
    ) -> Result<AdminAlbumLink, AlbumLinkError> {
        let note = clean_note(request.note.as_deref())?;
        let mut transaction = pool.begin().await?;
        let link = store::link_by_id(&mut transaction, id)
            .await?
            .ok_or(AlbumLinkError::NotFound)?;
        let source_id = link.performance_source_id;
        let artists = store::primary_artists(&mut transaction, source_id).await?;

        // 고른 판·트랙
        let (album, apple_track, mut recording, mut track) =
            if let Some(recording_id) = request.recording_id {
                let apple = sqlx::query_scalar::<_, Option<String>>(
                    "SELECT apple_music_id FROM recordings WHERE id = ?",
                )
                .bind(recording_id)
                .fetch_optional(&mut *transaction)
                .await?
                .ok_or_else(|| bad("recordingId 앨범이 없음"))?
                .filter(|apple| is_apple_id(apple))
                .ok_or_else(|| bad("recordingId 앨범에 애플뮤직 id 가 없음"))?;
                let (apple_track, track) = match request.track_id {
                    Some(track_id) => {
                        let key = sqlx::query_scalar::<_, String>(
                            "SELECT CAST(track_key AS CHAR CHARACTER SET utf8mb4)
                         FROM recording_tracks WHERE id = ? AND recording_id = ?",
                        )
                        .bind(track_id)
                        .bind(recording_id)
                        .fetch_optional(&mut *transaction)
                        .await?
                        .ok_or_else(|| bad("trackId 가 그 앨범의 트랙이 아님"))?;
                        let apple_track = apple_track_id_of(&key)
                            .ok_or_else(|| bad("애플뮤직 트랙이 아님"))?
                            .to_string();
                        (Some(apple_track), Some(track_id))
                    }
                    None => {
                        let apple_track = checked_track(request.apple_track_id.as_deref())?.or(
                            if apple == link.apple_album_id {
                                link.apple_track_id.clone()
                            } else {
                                None
                            },
                        );
                        (apple_track, None)
                    }
                };
                (apple, apple_track, Some(recording_id), track)
            } else if let Some(apple) = request.apple_album_id.as_deref() {
                if !is_apple_id(apple) {
                    return Err(bad("appleAlbumId 는 숫자여야 함"));
                }
                let apple_track = checked_track(request.apple_track_id.as_deref())?;
                (apple.to_string(), apple_track, None, None)
            } else {
                let apple_track = checked_track(request.apple_track_id.as_deref())?
                    .or(link.apple_track_id.clone());
                (link.apple_album_id.clone(), apple_track, None, None)
            };

        if recording.is_none() {
            let rows = store::recordings_of_album(&mut transaction, &album).await?;
            recording = match link
                .recording_id
                .filter(|current| album == link.apple_album_id && rows.contains(current))
            {
                Some(current) => Some(current),
                None => store::pick_recording(&mut transaction, &rows, &artists).await?,
            };
        }
        if track.is_none() {
            if let (Some(recording_id), Some(apple_track)) = (recording, apple_track.as_deref()) {
                track = store::track_id(&mut transaction, recording_id, apple_track).await?;
            }
        }
        let published = recording.is_some() && (apple_track.is_none() || track.is_some());
        let status = if published { "PUBLISHED" } else { "APPROVED" };

        // 다른 판을 고르면 그 판의 줄로 옮기고 원래 줄은 거절로 남긴다
        let target_id = if album == link.apple_album_id {
            link.id
        } else {
            sqlx::query(
                "UPDATE performance_source_album_links
                 SET link_status = 'REJECTED', is_primary = FALSE, review_note = ?,
                     reviewed_at = CURRENT_TIMESTAMP(6)
                 WHERE id = ?",
            )
            .bind(format!("검수에서 다른 판({album})을 골라 승인함"))
            .bind(link.id)
            .execute(&mut *transaction)
            .await?;
            match store::link_by_key(&mut transaction, source_id, &album).await? {
                Some(existing) => existing.id,
                None => sqlx::query(
                    "INSERT INTO performance_source_album_links
                         (performance_source_id, apple_album_id, link_status, match_method, evidence)
                     VALUES (?, ?, 'REVIEW_REQUIRED', 'manual', ?)",
                )
                .bind(source_id)
                .bind(&album)
                .bind(sqlx::types::Json(json!({
                    "chosenInReview": true,
                    "replacedLinkId": link.id,
                    "replacedAppleAlbumId": link.apple_album_id,
                })))
                .execute(&mut *transaction)
                .await?
                .last_insert_id(),
            }
        };

        if published {
            sqlx::query(
                "UPDATE performance_source_album_links SET is_primary = FALSE
                 WHERE performance_source_id = ? AND id <> ? AND is_primary = TRUE",
            )
            .bind(source_id)
            .bind(target_id)
            .execute(&mut *transaction)
            .await?;
            if let Some(recording_id) = recording {
                store::ensure_contributors(&mut transaction, recording_id, &artists).await?;
            }
        }
        sqlx::query(
            "UPDATE performance_source_album_links
             SET apple_track_id = ?, recording_id = ?, track_id = ?, link_status = ?,
                 is_primary = ?, review_note = ?, reviewed_at = CURRENT_TIMESTAMP(6)
             WHERE id = ?",
        )
        .bind(&apple_track)
        .bind(recording)
        .bind(track)
        .bind(status)
        .bind(published)
        .bind(&note)
        .bind(target_id)
        .execute(&mut *transaction)
        .await?;
        transaction.commit().await?;
        Self::find_admin(pool, target_id).await
    }

    pub async fn reject(
        pool: &DbPool,
        id: u64,
        reason: &str,
    ) -> Result<AdminAlbumLink, AlbumLinkError> {
        let reason = clean_note(Some(reason))?.ok_or_else(|| bad("reason 이 비어 있음"))?;
        let mut transaction = pool.begin().await?;
        store::link_by_id(&mut transaction, id)
            .await?
            .ok_or(AlbumLinkError::NotFound)?;
        sqlx::query(
            "UPDATE performance_source_album_links
             SET link_status = 'REJECTED', is_primary = FALSE, review_note = ?,
                 reviewed_at = CURRENT_TIMESTAMP(6)
             WHERE id = ?",
        )
        .bind(&reason)
        .bind(id)
        .execute(&mut *transaction)
        .await?;
        transaction.commit().await?;
        Self::find_admin(pool, id).await
    }
}

fn checked_track(value: Option<&str>) -> Result<Option<String>, AlbumLinkError> {
    match value {
        None => Ok(None),
        Some(id) if is_apple_id(id) => Ok(Some(id.to_string())),
        Some(_) => Err(bad("appleTrackId 는 숫자여야 함")),
    }
}

fn clean_note(value: Option<&str>) -> Result<Option<String>, AlbumLinkError> {
    let Some(value) = value.map(str::trim).filter(|value| !value.is_empty()) else {
        return Ok(None);
    };
    if value.chars().count() > MAX_REVIEW_NOTE_CHARS {
        return Err(bad(format!("메모는 {MAX_REVIEW_NOTE_CHARS}자 이하여야 함")));
    }
    Ok(Some(value.to_string()))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn apple_music_links_are_built_from_ids() {
        assert_eq!(
            album_url(None, Some("575858658")).as_deref(),
            Some("https://music.apple.com/us/album/575858658")
        );
        assert_eq!(
            album_url(Some("https://music.apple.com/us/album/x/1"), Some("2")).as_deref(),
            Some("https://music.apple.com/us/album/x/1")
        );
        assert_eq!(album_url(None, Some("abc")), None);
        assert_eq!(
            track_url(Some("https://music.apple.com/us/album/x/1"), Some("11")).as_deref(),
            Some("https://music.apple.com/us/album/x/1?i=11")
        );
        assert_eq!(
            track_url(
                Some("https://music.apple.com/us/album/x/1?l=en"),
                Some("11")
            )
            .as_deref(),
            Some("https://music.apple.com/us/album/x/1?l=en&i=11")
        );
        assert_eq!(track_url(Some("u"), None), None);
    }

    fn video_row(track: Option<u64>, performance: i32, start: u64, end: u64) -> RecordingVideoRow {
        RecordingVideoRow {
            track_id: track,
            disc_number: track.map(|_| 1),
            track_number: track.map(|id| id as u16),
            performance_id: performance,
            piece_id: 1,
            artist_id: Some(9),
            sector_id: 3,
            video_id: "v".to_string(),
            video_start_ms: start,
            video_end_ms: end,
        }
    }

    #[test]
    fn videos_group_by_track_with_album_level_last() {
        let groups = group_recording_videos(vec![
            video_row(Some(1), 10, 0, 576_001),
            video_row(Some(1), 11, 1_500, 30_000),
            video_row(Some(2), 12, 0, 1_000),
            video_row(None, 13, 0, 1_000),
        ]);
        assert_eq!(groups.len(), 3);
        assert_eq!(groups[0].performances.len(), 2);
        assert_eq!(groups[0].performances[0].end_time, 577);
        assert_eq!(groups[0].performances[1].start_time, 1);
        assert_eq!(groups[2].track_id, None);
    }

    #[test]
    fn notes_are_trimmed_and_bounded() {
        assert_eq!(clean_note(Some("  ")).unwrap(), None);
        assert_eq!(clean_note(Some(" ok ")).unwrap().as_deref(), Some("ok"));
        assert!(clean_note(Some(&"가".repeat(501))).is_err());
        assert!(checked_track(Some("x1")).is_err());
    }
}
