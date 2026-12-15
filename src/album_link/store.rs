//! 적재기(`album_link_loader`)와 검수 API 가 같이 쓰는 트랜잭션 도우미.

use sqlx::{FromRow, MySql, Transaction};

use super::catalog::{CatalogAlbum, CatalogTrack};

pub const LINK_STATUSES: [&str; 5] = [
    "DISCOVERED",
    "REVIEW_REQUIRED",
    "APPROVED",
    "REJECTED",
    "PUBLISHED",
];
pub const MATCH_METHODS: [&str; 3] = ["topic_edition_track", "other_edition", "manual"];
/// 영상이 내려가면 연결은 두고 공개 응답에서만 뺀다
pub const HIDDEN_AVAILABILITY: &str = "'REMOVED', 'UNAVAILABLE'";

/// 애플 앨범·트랙 id 는 숫자만 온다
pub fn is_apple_id(value: &str) -> bool {
    !value.is_empty() && value.len() <= 32 && value.bytes().all(|byte| byte.is_ascii_digit())
}

/// `recording_tracks.track_key` 는 애플 트랙 id 앞에 `am:` 을 붙인다
pub fn track_key(apple_track_id: &str) -> String {
    format!("am:{apple_track_id}")
}

pub fn apple_track_id_of(track_key: &str) -> Option<&str> {
    track_key.strip_prefix("am:").filter(|id| is_apple_id(id))
}

#[derive(Debug, Clone, FromRow)]
pub struct StoredLink {
    pub id: u64,
    pub performance_source_id: u64,
    pub apple_album_id: String,
    pub apple_track_id: Option<String>,
    pub recording_id: Option<i32>,
    pub track_id: Option<u64>,
    pub link_status: String,
    pub match_method: String,
    pub evidence: sqlx::types::Json<serde_json::Value>,
    pub is_primary: bool,
    pub reviewed: i64,
}

impl StoredLink {
    /// 사람이 손댄 줄(거절했거나 검수한 줄)은 적재기가 바꾸지 않는다
    pub fn reviewed_by_human(&self) -> bool {
        self.reviewed != 0 || self.link_status == "REJECTED"
    }
}

const LINK_COLUMNS: &str = "id, performance_source_id,
    CAST(apple_album_id AS CHAR CHARACTER SET utf8mb4) AS apple_album_id,
    CAST(apple_track_id AS CHAR CHARACTER SET utf8mb4) AS apple_track_id,
    recording_id, track_id,
    CAST(link_status AS CHAR CHARACTER SET utf8mb4) AS link_status,
    CAST(match_method AS CHAR CHARACTER SET utf8mb4) AS match_method,
    evidence, is_primary, CAST(reviewed_at IS NOT NULL AS SIGNED) AS reviewed";

pub async fn link_by_key(
    transaction: &mut Transaction<'_, MySql>,
    source_id: u64,
    apple_album_id: &str,
) -> Result<Option<StoredLink>, sqlx::Error> {
    sqlx::query_as::<_, StoredLink>(&format!(
        "SELECT {LINK_COLUMNS} FROM performance_source_album_links
         WHERE performance_source_id = ? AND apple_album_id = ? FOR UPDATE"
    ))
    .bind(source_id)
    .bind(apple_album_id)
    .fetch_optional(&mut **transaction)
    .await
}

pub async fn link_by_id(
    transaction: &mut Transaction<'_, MySql>,
    id: u64,
) -> Result<Option<StoredLink>, sqlx::Error> {
    sqlx::query_as::<_, StoredLink>(&format!(
        "SELECT {LINK_COLUMNS} FROM performance_source_album_links WHERE id = ? FOR UPDATE"
    ))
    .bind(id)
    .fetch_optional(&mut **transaction)
    .await
}

/// 아직 앨범·트랙을 못 받아 공개를 기다리는 승인 줄
pub async fn approved_links(
    transaction: &mut Transaction<'_, MySql>,
) -> Result<Vec<StoredLink>, sqlx::Error> {
    sqlx::query_as::<_, StoredLink>(&format!(
        "SELECT {LINK_COLUMNS} FROM performance_source_album_links
         WHERE link_status = 'APPROVED' ORDER BY id FOR UPDATE"
    ))
    .fetch_all(&mut **transaction)
    .await
}

/// 영상의 주 연주자(크레딧 순서대로)
pub async fn primary_artists(
    transaction: &mut Transaction<'_, MySql>,
    source_id: u64,
) -> Result<Vec<i32>, sqlx::Error> {
    sqlx::query_scalar::<_, i32>(
        "SELECT credit.artist_id FROM performance_credits credit
         JOIN artists artist ON artist.id = credit.artist_id
         WHERE credit.performance_source_id = ? AND credit.is_primary = TRUE
         ORDER BY credit.id",
    )
    .bind(source_id)
    .fetch_all(&mut **transaction)
    .await
}

pub async fn artist_exists(
    transaction: &mut Transaction<'_, MySql>,
    artist_id: i32,
) -> Result<bool, sqlx::Error> {
    Ok(
        sqlx::query_scalar::<_, i64>("SELECT COUNT(*) FROM artists WHERE id = ?")
            .bind(artist_id)
            .fetch_one(&mut **transaction)
            .await?
            > 0,
    )
}

/// 같은 애플 앨범의 DB 줄. 연주자별로 동기화해서 2~3줄인 앨범이 있다
pub async fn recordings_of_album(
    transaction: &mut Transaction<'_, MySql>,
    apple_album_id: &str,
) -> Result<Vec<i32>, sqlx::Error> {
    sqlx::query_scalar::<_, i32>(
        "SELECT id FROM recordings WHERE apple_music_id = ? ORDER BY id FOR UPDATE",
    )
    .bind(apple_album_id)
    .fetch_all(&mut **transaction)
    .await
}

/// 같은 애플 앨범이 여러 줄이면 우리 연주자가 참여자로 든 줄, 없으면 가장 앞 줄.
/// 이름으로 줄을 합치지 않고 고르기만 한다
pub async fn pick_recording(
    transaction: &mut Transaction<'_, MySql>,
    rows: &[i32],
    artists: &[i32],
) -> Result<Option<i32>, sqlx::Error> {
    if rows.len() <= 1 {
        return Ok(rows.first().copied());
    }
    for recording_id in rows {
        for artist_id in artists {
            let found = sqlx::query_scalar::<_, i64>(
                "SELECT COUNT(*) FROM recording_contributors WHERE recording_id = ? AND artist_id = ?",
            )
            .bind(recording_id)
            .bind(artist_id)
            .fetch_one(&mut **transaction)
            .await?;
            if found > 0 {
                return Ok(Some(*recording_id));
            }
        }
    }
    Ok(rows.first().copied())
}

pub async fn track_id(
    transaction: &mut Transaction<'_, MySql>,
    recording_id: i32,
    apple_track_id: &str,
) -> Result<Option<u64>, sqlx::Error> {
    sqlx::query_scalar::<_, u64>(
        "SELECT id FROM recording_tracks WHERE recording_id = ? AND track_key = ?",
    )
    .bind(recording_id)
    .bind(track_key(apple_track_id))
    .fetch_optional(&mut **transaction)
    .await
}

/// 연결이 공개될 때 연주자가 앨범 참여자에 없으면 더한다. 더한 줄 수
pub async fn ensure_contributors(
    transaction: &mut Transaction<'_, MySql>,
    recording_id: i32,
    artists: &[i32],
) -> Result<u64, sqlx::Error> {
    let mut added = 0;
    for artist_id in artists {
        let present = sqlx::query_scalar::<_, i64>(
            "SELECT COUNT(*) FROM recording_contributors
             WHERE recording_id = ? AND artist_id = ? AND track_id IS NULL",
        )
        .bind(recording_id)
        .bind(artist_id)
        .fetch_one(&mut **transaction)
        .await?;
        if present == 0 {
            added += sqlx::query(
                "INSERT IGNORE INTO recording_contributors
                     (recording_id, track_id, artist_id, role_code, is_primary, display_order)
                 VALUES (?, NULL, ?, 'primary_performer', FALSE, 0)",
            )
            .bind(recording_id)
            .bind(artist_id)
            .execute(&mut **transaction)
            .await?
            .rows_affected();
        }
    }
    Ok(added)
}

/// 같은 영상에 이미 공개된 다른 대표 줄
pub async fn other_primary(
    transaction: &mut Transaction<'_, MySql>,
    source_id: u64,
    except_link_id: Option<u64>,
) -> Result<Option<u64>, sqlx::Error> {
    sqlx::query_scalar::<_, u64>(
        "SELECT id FROM performance_source_album_links
         WHERE performance_source_id = ? AND link_status = 'PUBLISHED' AND is_primary = TRUE
           AND (? IS NULL OR id <> ?)
         FOR UPDATE",
    )
    .bind(source_id)
    .bind(except_link_id)
    .bind(except_link_id)
    .fetch_optional(&mut **transaction)
    .await
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct AlbumWrite {
    pub recording_inserted: bool,
    pub contributors_inserted: u64,
    pub platform_links_inserted: u64,
    pub tracks_inserted: u64,
    pub tracks_updated: u64,
}

/// 스냅숏의 앨범을 DB 에 넣는다. 같은 애플 앨범 id 줄이 이미 있으면 넣지 않는다(중복 줄을 더 만들지 않는다).
/// `artist_id` 는 `recordings.artist_id`(호환 칸)와 첫 참여자다
pub async fn insert_album(
    transaction: &mut Transaction<'_, MySql>,
    album: &CatalogAlbum,
    artist_id: i32,
    storefront: &str,
) -> Result<Option<(i32, AlbumWrite)>, sqlx::Error> {
    let Some(row) = album.row.as_ref() else {
        return Ok(None);
    };
    if !recordings_of_album(transaction, &row.apple_music_id)
        .await?
        .is_empty()
    {
        return Ok(None);
    }
    let inserted = sqlx::query(
        "INSERT INTO recordings (artist_id, title, year, release_date, label, cover_url, upc, apple_music_id,
         track_count, is_single, is_compilation, genre_names, copyright, editorial_notes,
         artwork_width, artwork_height, apple_music_url, origin, editor_locked)
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'seed', FALSE)",
    )
    .bind(artist_id)
    .bind(&row.title)
    .bind(&row.year)
    .bind(row.release_date)
    .bind(&row.label)
    .bind(&row.cover_url)
    .bind(&row.upc)
    .bind(&row.apple_music_id)
    .bind(row.track_count)
    .bind(row.is_single)
    .bind(row.is_compilation)
    .bind(&row.genre_names)
    .bind(&row.copyright)
    .bind(&row.editorial_notes)
    .bind(row.artwork_width)
    .bind(row.artwork_height)
    .bind(&row.apple_music_url)
    .execute(&mut **transaction)
    .await?;
    let recording_id = i32::try_from(inserted.last_insert_id())
        .map_err(|_| sqlx::Error::Protocol("recordings.id 가 INT 를 넘음".to_string()))?;
    let mut write = AlbumWrite {
        recording_inserted: true,
        ..AlbumWrite::default()
    };
    write.contributors_inserted += sqlx::query(
        "INSERT IGNORE INTO recording_contributors
             (recording_id, track_id, artist_id, role_code, is_primary, display_order)
         VALUES (?, NULL, ?, 'primary_performer', TRUE, 0)",
    )
    .bind(recording_id)
    .bind(artist_id)
    .execute(&mut **transaction)
    .await?
    .rows_affected();
    if let Some(url) = &row.apple_music_url {
        write.platform_links_inserted += sqlx::query(
            "INSERT IGNORE INTO platform_links (recording_id, platform, storefront, platform_id, url, verified_at)
             VALUES (?, 'apple_music', ?, ?, ?, NOW(6))",
        )
        .bind(recording_id)
        .bind(storefront)
        .bind(&row.apple_music_id)
        .bind(url)
        .execute(&mut **transaction)
        .await?
        .rows_affected();
    }
    Ok(Some((recording_id, write)))
}

#[derive(Debug, FromRow)]
struct StoredTrack {
    disc_number: u16,
    track_number: u16,
    title: String,
    duration_ms: Option<u32>,
    isrc: Option<String>,
    editor_locked: bool,
}

/// 스냅숏의 트랙을 앨범 줄에 넣는다. 같은 track_key 가 있으면 달라진 칸만 고치고,
/// 편집자가 잠근 줄은 두며, 바뀐 것이 없으면 쓰지 않는다(두 번째 적재의 변경 수 0)
pub async fn upsert_tracks(
    transaction: &mut Transaction<'_, MySql>,
    recording_id: i32,
    tracks: &[CatalogTrack],
) -> Result<(u64, u64), sqlx::Error> {
    let (mut inserted, mut updated) = (0, 0);
    for track in tracks {
        let key = track_key(&track.apple_track_id);
        let stored = sqlx::query_as::<_, StoredTrack>(
            "SELECT disc_number, track_number, title, duration_ms,
                    CAST(isrc AS CHAR CHARACTER SET utf8mb4) AS isrc, editor_locked
             FROM recording_tracks WHERE recording_id = ? AND track_key = ? FOR UPDATE",
        )
        .bind(recording_id)
        .bind(&key)
        .fetch_optional(&mut **transaction)
        .await?;
        match stored {
            Some(stored) if stored.editor_locked => {}
            Some(stored)
                if stored.disc_number == track.disc_number
                    && stored.track_number == track.track_number
                    && stored.title == track.title
                    && stored.duration_ms == track.duration_ms
                    && stored.isrc == track.isrc => {}
            Some(_) => {
                sqlx::query(
                    "UPDATE recording_tracks
                     SET disc_number = ?, track_number = ?, title = ?, duration_ms = ?, isrc = ?
                     WHERE recording_id = ? AND track_key = ?",
                )
                .bind(track.disc_number)
                .bind(track.track_number)
                .bind(&track.title)
                .bind(track.duration_ms)
                .bind(&track.isrc)
                .bind(recording_id)
                .bind(&key)
                .execute(&mut **transaction)
                .await?;
                updated += 1;
            }
            None => {
                sqlx::query(
                    "INSERT INTO recording_tracks
                         (recording_id, track_key, disc_number, track_number, title, duration_ms, isrc, origin)
                     VALUES (?, ?, ?, ?, ?, ?, ?, 'seed')",
                )
                .bind(recording_id)
                .bind(&key)
                .bind(track.disc_number)
                .bind(track.track_number)
                .bind(&track.title)
                .bind(track.duration_ms)
                .bind(&track.isrc)
                .execute(&mut **transaction)
                .await?;
                inserted += 1;
            }
        }
    }
    Ok((inserted, updated))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn apple_ids_are_digits_only() {
        assert!(is_apple_id("1452366107"));
        assert!(!is_apple_id(""));
        assert!(!is_apple_id("12a"));
        assert!(!is_apple_id(&"1".repeat(33)));
    }

    #[test]
    fn track_key_round_trips() {
        assert_eq!(track_key("15"), "am:15");
        assert_eq!(apple_track_id_of("am:15"), Some("15"));
        assert_eq!(apple_track_id_of("sp:15"), None);
        assert_eq!(apple_track_id_of("am:x"), None);
    }
}
