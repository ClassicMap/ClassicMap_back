//! 애플뮤직 앨범·트랙 스냅숏.
//!
//! 받는 쪽(`fetch_album_link_catalog`, 애플뮤직 키가 있는 곳에서 돈다)이 앨범마다 응답 JSON 을
//! 그대로 한 줄씩 쓰고 SHA-256 manifest 를 남긴다. 적재기는 manifest 로 파일이 바뀌지 않았는지
//! 확인한 뒤 이 파일만 읽는다. 그래서 적재기·테스트는 애플뮤직 키 없이 돈다.

use serde::{Deserialize, Serialize};
use serde_json::Value;
use sha2::{Digest, Sha256};
use std::collections::HashMap;

use super::store::is_apple_id;
use crate::recording::album_sync::{album_row, NewAlbumRow};
use crate::recording::apple_music::{Album, AppleMusicClient, Track};

pub const MAX_TRACK_TITLE_CHARS: usize = 500;

/// 스냅숏 한 줄 = 앨범 하나
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct CatalogLine {
    pub apple_album_id: String,
    pub storefront: String,
    pub fetched_at: String,
    /// 애플뮤직이 404 를 준 앨범은 false 로 남겨 다시 받지 않게 한다
    pub found: bool,
    #[serde(default)]
    pub album: Option<Value>,
    #[serde(default)]
    pub tracks: Vec<Value>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CatalogTrack {
    pub apple_track_id: String,
    pub disc_number: u16,
    pub track_number: u16,
    pub title: String,
    pub duration_ms: Option<u32>,
    pub isrc: Option<String>,
}

#[derive(Debug)]
pub struct CatalogAlbum {
    /// 제목·발매일이 없는 앨범은 None (넣지 않는다)
    pub row: Option<NewAlbumRow>,
    pub tracks: Vec<CatalogTrack>,
}

#[derive(Debug)]
pub struct Catalog {
    pub storefront: String,
    pub albums: HashMap<String, CatalogAlbum>,
}

impl Catalog {
    pub fn empty() -> Self {
        Self {
            storefront: "us".to_string(),
            albums: HashMap::new(),
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
#[serde(rename_all = "camelCase", deny_unknown_fields)]
pub struct CatalogManifest {
    pub file: String,
    pub sha256: String,
    pub album_count: usize,
    pub found_count: usize,
    pub storefront: String,
    #[serde(default)]
    pub run_id: Option<String>,
    pub created_at: String,
}

pub fn sha256_hex(bytes: &[u8]) -> String {
    Sha256::digest(bytes)
        .iter()
        .map(|byte| format!("{byte:02x}"))
        .collect()
}

pub fn catalog_track(value: &Value) -> Option<CatalogTrack> {
    let track: Track = serde_json::from_value(value.clone()).ok()?;
    if !is_apple_id(&track.id) {
        return None;
    }
    let attributes = track.attributes?;
    let title: String = attributes
        .name
        .trim()
        .chars()
        .take(MAX_TRACK_TITLE_CHARS)
        .collect();
    if title.is_empty() {
        return None;
    }
    Some(CatalogTrack {
        apple_track_id: track.id,
        disc_number: attributes.disc_number.unwrap_or(1).max(1),
        track_number: attributes.track_number.filter(|number| *number > 0)?,
        title,
        duration_ms: attributes.duration_in_millis,
        isrc: attributes.isrc.filter(|isrc| {
            isrc.len() == 12 && isrc.bytes().all(|byte| byte.is_ascii_alphanumeric())
        }),
    })
}

/// 스냅숏을 읽는다. 오류는 (메시지, 줄 번호)
pub fn parse_catalog(text: &str) -> Result<Catalog, (String, usize)> {
    let mut catalog = Catalog::empty();
    let mut storefront: Option<String> = None;
    for (index, line) in text.lines().enumerate() {
        let line_number = index + 1;
        if line.trim().is_empty() {
            continue;
        }
        let parsed: CatalogLine = serde_json::from_str(line)
            .map_err(|error| (format!("스냅숏 줄을 읽을 수 없음: {error}"), line_number))?;
        if !is_apple_id(&parsed.apple_album_id) {
            return Err(("appleAlbumId 는 숫자여야 함".to_string(), line_number));
        }
        match &storefront {
            None => storefront = Some(parsed.storefront.clone()),
            Some(seen) if *seen != parsed.storefront => {
                return Err(("스냅숏 안에 스토어프런트가 섞임".to_string(), line_number));
            }
            Some(_) => {}
        }
        let row = match (&parsed.found, &parsed.album) {
            (true, Some(value)) => {
                let album: Album = serde_json::from_value(value.clone())
                    .map_err(|error| (format!("앨범을 읽을 수 없음: {error}"), line_number))?;
                if album.id != parsed.apple_album_id {
                    return Err(("앨범 id 가 줄 열쇠와 다름".to_string(), line_number));
                }
                album_row(&album)
            }
            _ => None,
        };
        let tracks = parsed.tracks.iter().filter_map(catalog_track).collect();
        if catalog
            .albums
            .insert(parsed.apple_album_id.clone(), CatalogAlbum { row, tracks })
            .is_some()
        {
            return Err(("같은 앨범이 두 번 나옴".to_string(), line_number));
        }
    }
    if let Some(storefront) = storefront {
        catalog.storefront = storefront;
    }
    Ok(catalog)
}

/// manifest 가 이 스냅숏 바이트를 가리키는지 본다
pub fn verify_manifest(catalog_bytes: &[u8], manifest_text: &str) -> Result<(), String> {
    let manifest: CatalogManifest = serde_json::from_str(manifest_text)
        .map_err(|error| format!("manifest 를 읽을 수 없음: {error}"))?;
    let actual = sha256_hex(catalog_bytes);
    if manifest.sha256 != actual {
        return Err(format!(
            "스냅숏 SHA-256 이 manifest 와 다름(manifest {}, 파일 {actual})",
            manifest.sha256
        ));
    }
    Ok(())
}

/// 애플뮤직에서 앨범 하나를 받아 스냅숏 줄로
pub async fn fetch_line(
    client: &AppleMusicClient,
    apple_album_id: &str,
    fetched_at: &str,
) -> Result<CatalogLine, String> {
    let raw = client.album_with_tracks_raw(apple_album_id).await?;
    Ok(match raw {
        Some(raw) => CatalogLine {
            apple_album_id: apple_album_id.to_string(),
            storefront: client.storefront().to_string(),
            fetched_at: fetched_at.to_string(),
            found: true,
            album: Some(raw.album),
            tracks: raw.tracks,
        },
        None => CatalogLine {
            apple_album_id: apple_album_id.to_string(),
            storefront: client.storefront().to_string(),
            fetched_at: fetched_at.to_string(),
            found: false,
            album: None,
            tracks: Vec::new(),
        },
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use serde_json::json;

    pub fn album_line(id: &str) -> String {
        json!({
            "appleAlbumId": id,
            "storefront": "us",
            "fetchedAt": "2026-12-15T00:00:00Z",
            "found": true,
            "album": {"id": id, "type": "albums", "attributes": {
                "name": "Chopin: Ballades", "releaseDate": "1999-03-01", "recordLabel": "RCA",
                "trackCount": 2, "artwork": {"url": "https://x/{w}x{h}bb.jpg", "width": 600, "height": 600},
                "url": format!("https://music.apple.com/us/album/x/{id}")}},
            "tracks": [
                {"id": "11", "type": "songs", "attributes": {"name": "Ballade No. 1", "trackNumber": 1,
                 "discNumber": 1, "durationInMillis": 589000, "isrc": "USRC19900001"}},
                {"id": "12", "type": "songs", "attributes": {"name": "Ballade No. 2", "trackNumber": 2,
                 "durationInMillis": 455000, "isrc": "bad"}},
                {"id": "x", "type": "songs", "attributes": {"name": "no id", "trackNumber": 3}}
            ]
        })
        .to_string()
    }

    #[test]
    fn catalog_lines_become_rows_and_tracks() {
        let catalog = parse_catalog(&album_line("100")).expect("스냅숏");
        let album = &catalog.albums["100"];
        let row = album.row.as_ref().expect("앨범 줄");
        assert_eq!(row.title, "Chopin: Ballades");
        assert_eq!(row.year, "1999");
        assert_eq!(album.tracks.len(), 2);
        assert_eq!(album.tracks[0].isrc.as_deref(), Some("USRC19900001"));
        assert_eq!(album.tracks[1].isrc, None);
        assert_eq!(album.tracks[1].disc_number, 1);
    }

    #[test]
    fn duplicate_mismatched_or_mixed_lines_are_rejected() {
        let line = album_line("100");
        assert!(parse_catalog(&format!("{line}\n{line}")).is_err());
        assert!(parse_catalog(&line.replacen("\"id\":\"100\"", "\"id\":\"101\"", 1)).is_err());
        let other = album_line("200").replace("\"us\"", "\"kr\"");
        assert!(parse_catalog(&format!("{line}\n{other}")).is_err());
        let missing = json!({"appleAlbumId": "300", "storefront": "us",
            "fetchedAt": "2026-12-15T00:00:00Z", "found": false})
        .to_string();
        let catalog = parse_catalog(&missing).expect("못 찾은 앨범");
        assert!(catalog.albums["300"].row.is_none());
    }

    #[test]
    fn manifest_must_match_bytes() {
        let bytes = album_line("100").into_bytes();
        let manifest = CatalogManifest {
            file: "catalog.jsonl".to_string(),
            sha256: sha256_hex(&bytes),
            album_count: 1,
            found_count: 1,
            storefront: "us".to_string(),
            run_id: None,
            created_at: "2026-12-15T00:00:00Z".to_string(),
        };
        let text = serde_json::to_string(&manifest).unwrap();
        assert!(verify_manifest(&bytes, &text).is_ok());
        assert!(verify_manifest(b"changed", &text).is_err());
    }
}
