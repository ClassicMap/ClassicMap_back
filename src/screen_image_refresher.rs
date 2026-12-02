//! 영화 속 클래식 포스터 경로 갱신.
//!
//! TMDB 이미지 API 에서 작품 포스터 파일 경로를 받아 `screen_titles.poster_path` 에 적는다.
//! 이미지 파일은 받지 않고 경로만 둔다(앱이 image.tmdb.org 에서 바로 그린다).
//! TMDB 약관상 받은 정보를 6개월 넘게 두지 않으므로 오래된 작품부터 다시 받는다(CronJob 으로 매달).
//! 이 값은 시드 데이터가 아니라 TMDB 응답을 잠깐 들고 있는 것이라 스냅샷을 남기지 않는다.
//! 화면은 포스터만 쓴다(2026-12-03 개편). 예전에 받던 대표 스틸·스틸 후보(`backdrop_path`·`still_paths`)는
//! 받지 않고 비운다. 관리자가 고른 큐 스틸(`screen_music_cues.still_path`)은 건드리지 않는다.

use serde::{Deserialize, Serialize};
use std::{fmt, time::Duration};

use crate::db::DbPool;

const TMDB_API: &str = "https://api.themoviedb.org/3";
/// 한국어 포스터를 먼저 고른다
const PREFERRED_LANGUAGE: &str = "ko";
/// 한국어·원어 다음으로 고를 언어
const FALLBACK_LANGUAGE: &str = "en";

/// TMDB v4 읽기 토큰. Authorization 헤더로만 보낸다.
/// v3 API 키는 주소 쿼리에 붙어 오류 문구·보고서에 섞일 수 있어 받지 않는다
#[derive(Clone)]
pub struct TmdbReadToken(pub String);

impl std::fmt::Debug for TmdbReadToken {
    fn fmt(&self, formatter: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        formatter.write_str("TmdbReadToken(***)")
    }
}

#[derive(Debug, Clone)]
pub struct ScreenImageRefreshOptions {
    pub dry_run: bool,
    /// 한 번에 새로 받을 작품 수 상한
    pub limit: Option<usize>,
    pub run_id: Option<String>,
    /// 이 날수보다 오래 전에 받은 작품만 다시 받는다. 0 이면 전부
    pub stale_days: u32,
}

#[derive(Debug, Clone, Deserialize)]
struct TmdbImage {
    file_path: String,
    iso_639_1: Option<String>,
    #[serde(default)]
    vote_average: f64,
    #[serde(default)]
    vote_count: u32,
}

#[derive(Debug, Clone, Default, Deserialize)]
struct TmdbImages {
    #[serde(default)]
    posters: Vec<TmdbImage>,
}

/// 작품 상세에서 원어만 읽는다
#[derive(Debug, Clone, Default, Deserialize)]
struct TmdbDetails {
    original_language: Option<String>,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct RefreshedTitle {
    pub slug: String,
    pub changed: bool,
    pub poster: bool,
    /// 고른 포스터의 언어(ko·원어·en). 글자 없는 포스터면 null
    #[serde(skip_serializing_if = "Option::is_none")]
    pub poster_language: Option<String>,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SkippedTitle {
    pub slug: String,
    pub reason: String,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ScreenImageRefreshReport {
    pub status: &'static str,
    pub dry_run: bool,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub run_id: Option<String>,
    pub considered: usize,
    pub planned_updates: usize,
    pub updated: usize,
    pub refreshed: Vec<RefreshedTitle>,
    pub skipped: Vec<SkippedTitle>,
}

#[derive(Debug)]
pub enum ScreenImageRefreshError {
    Database(sqlx::Error),
    Http(String),
}

impl ScreenImageRefreshError {
    pub const fn code(&self) -> &'static str {
        match self {
            Self::Database(_) => "DATABASE_ERROR",
            Self::Http(_) => "TMDB_CLIENT_ERROR",
        }
    }

    pub const fn exit_code(&self) -> i32 {
        3
    }
}

impl fmt::Display for ScreenImageRefreshError {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            Self::Database(error) => write!(formatter, "데이터베이스 오류: {error}"),
            Self::Http(message) => write!(formatter, "TMDB 요청 준비 오류: {message}"),
        }
    }
}

impl std::error::Error for ScreenImageRefreshError {}

impl From<sqlx::Error> for ScreenImageRefreshError {
    fn from(error: sqlx::Error) -> Self {
        Self::Database(error)
    }
}

/// 가장 표가 많은 것부터. 같으면 평점, 그다음 경로 순으로 정해 매번 같은 답을 낸다
fn ranked(images: &[TmdbImage]) -> Vec<&TmdbImage> {
    let mut sorted = images.iter().collect::<Vec<_>>();
    sorted.sort_by(|a, b| {
        b.vote_count
            .cmp(&a.vote_count)
            .then(b.vote_average.total_cmp(&a.vote_average))
            .then(a.file_path.cmp(&b.file_path))
    });
    sorted
}

fn language_is(image: &TmdbImage, language: Option<&str>) -> bool {
    image.iso_639_1.as_deref().filter(|code| !code.is_empty()) == language
}

/// 원어 코드. TMDB 는 모를 때 "xx" 를 준다
fn known_language(language: Option<&str>) -> Option<&str> {
    language
        .map(str::trim)
        .filter(|code| code.len() == 2 && *code != "xx")
}

/// 포스터를 고를 언어 순서: 한국어 → 원어 → 영어. 같은 언어가 겹치면 한 번만
fn poster_languages(original_language: Option<&str>) -> Vec<&str> {
    let mut languages = vec![PREFERRED_LANGUAGE];
    for language in [known_language(original_language), Some(FALLBACK_LANGUAGE)]
        .into_iter()
        .flatten()
    {
        if !languages.contains(&language) {
            languages.push(language);
        }
    }
    languages
}

/// 이미지 API 에 보낼 언어 목록. 글자 없는 포스터(null)도 받는다
fn image_language_query(original_language: Option<&str>) -> String {
    let mut languages = poster_languages(original_language);
    languages.push("null");
    languages.join(",")
}

/// 포스터는 한국어 → 원어 → 영어 → 글자 없는 것 → 아무거나. 언어마다 표가 많은 것부터
fn select_poster<'a>(
    posters: &'a [TmdbImage],
    original_language: Option<&str>,
) -> Option<&'a TmdbImage> {
    let posters = ranked(posters);
    poster_languages(original_language)
        .into_iter()
        .map(Some)
        .chain([None])
        .find_map(|language| {
            posters
                .iter()
                .find(|image| language_is(image, language))
                .copied()
        })
        .or_else(|| posters.first().copied())
}

#[derive(Debug, sqlx::FromRow)]
struct TitleTarget {
    id: i32,
    slug: String,
    namespace: String,
    external_id: String,
    poster_path: Option<String>,
    backdrop_path: Option<String>,
    still_paths: Option<String>,
}

/// 한 작품에서 고른 포스터
#[derive(Debug, Clone, PartialEq, Eq)]
struct PosterChoice {
    path: Option<String>,
    language: Option<String>,
}

struct TmdbClient {
    http: reqwest::Client,
    token: TmdbReadToken,
}

impl TmdbClient {
    fn new(token: TmdbReadToken) -> Result<Self, ScreenImageRefreshError> {
        let http = reqwest::Client::builder()
            .timeout(Duration::from_secs(20))
            .user_agent("ClassicMap/1.0 (screen image refresh)")
            .build()
            .map_err(|error| ScreenImageRefreshError::Http(error.to_string()))?;
        Ok(Self { http, token })
    }

    async fn get<T: serde::de::DeserializeOwned>(
        &self,
        path: &str,
        query: &[(&str, &str)],
    ) -> Result<T, String> {
        let url = format!("{TMDB_API}{path}");
        let response = self
            .http
            .get(&url)
            .query(query)
            .bearer_auth(&self.token.0)
            .send()
            .await
            .map_err(|error| error.without_url().to_string())?;
        let status = response.status();
        if !status.is_success() {
            return Err(format!("TMDB {status} ({path})"));
        }
        response
            .json::<T>()
            .await
            .map_err(|error| error.without_url().to_string())
    }
}

pub struct ScreenImageRefresher;

impl ScreenImageRefresher {
    pub async fn refresh(
        pool: &DbPool,
        token: TmdbReadToken,
        options: &ScreenImageRefreshOptions,
    ) -> Result<ScreenImageRefreshReport, ScreenImageRefreshError> {
        let client = TmdbClient::new(token)?;
        let targets = sqlx::query_as::<_, TitleTarget>(
            "SELECT t.id, CAST(t.slug AS CHAR CHARACTER SET utf8mb4) AS slug,
                    CAST(identifier.namespace AS CHAR CHARACTER SET utf8mb4) AS namespace,
                    CAST(identifier.external_id AS CHAR CHARACTER SET utf8mb4) AS external_id,
                    t.poster_path, t.backdrop_path,
                    CAST(t.still_paths AS CHAR CHARACTER SET utf8mb4) AS still_paths
             FROM screen_titles t
             JOIN screen_title_identifiers identifier
               ON identifier.screen_title_id = t.id
              AND identifier.namespace IN ('tmdb_movie', 'tmdb_tv')
             WHERE ? = 0
                OR t.images_fetched_at IS NULL
                OR t.images_fetched_at < NOW(6) - INTERVAL ? DAY
             ORDER BY t.images_fetched_at IS NOT NULL, t.images_fetched_at ASC, t.id ASC",
        )
        .bind(options.stale_days)
        .bind(options.stale_days)
        .fetch_all(pool)
        .await?;
        let missing = sqlx::query_scalar::<_, String>(
            "SELECT CAST(t.slug AS CHAR CHARACTER SET utf8mb4) FROM screen_titles t
             WHERE NOT EXISTS (
                 SELECT 1 FROM screen_title_identifiers identifier
                 WHERE identifier.screen_title_id = t.id
                   AND identifier.namespace IN ('tmdb_movie', 'tmdb_tv'))
             ORDER BY t.slug",
        )
        .fetch_all(pool)
        .await?;

        let targets = match options.limit {
            Some(limit) => targets.into_iter().take(limit).collect::<Vec<_>>(),
            None => targets,
        };
        let mut skipped = missing
            .into_iter()
            .map(|slug| SkippedTitle {
                slug,
                reason: "NO_TMDB_ID".to_string(),
            })
            .collect::<Vec<_>>();
        let mut refreshed = Vec::new();
        let mut planned_updates = 0;
        let mut updated = 0;

        for target in &targets {
            let choice = match Self::fetch(&client, target).await {
                Ok(choice) => choice,
                Err(reason) => {
                    skipped.push(SkippedTitle {
                        slug: target.slug.clone(),
                        reason,
                    });
                    continue;
                }
            };
            // 예전에 받아 둔 대표 스틸·스틸 후보가 남아 있으면 이번에 비운다
            let changed = target.poster_path != choice.path
                || target.backdrop_path.is_some()
                || target.still_paths.is_some();
            if changed {
                planned_updates += 1;
            }
            if !options.dry_run {
                // 바뀌지 않아도 받은 시각은 새로 적는다(6개월 기준은 받은 때부터 센다)
                sqlx::query(
                    "UPDATE screen_titles
                     SET poster_path = ?, backdrop_path = NULL, still_paths = NULL,
                         images_fetched_at = NOW(6)
                     WHERE id = ?",
                )
                .bind(&choice.path)
                .bind(target.id)
                .execute(pool)
                .await?;
                if changed {
                    updated += 1;
                }
            }
            refreshed.push(RefreshedTitle {
                slug: target.slug.clone(),
                changed,
                poster: choice.path.is_some(),
                poster_language: choice.language,
            });
            // TMDB 요청 한도에 한참 못 미치게 천천히 돈다
            tokio::time::sleep(Duration::from_millis(250)).await;
        }

        Ok(ScreenImageRefreshReport {
            status: if refreshed.len() == targets.len() {
                "succeeded"
            } else {
                "partial"
            },
            dry_run: options.dry_run,
            run_id: options.run_id.clone(),
            considered: targets.len(),
            planned_updates,
            updated,
            refreshed,
            skipped,
        })
    }

    /// 작품 상세에서 원어를 읽고, 한국어·원어·영어·글자 없는 포스터를 받아 하나 고른다.
    /// 언어를 지정하지 않으면 TMDB 가 일부 언어만 주므로 원어를 꼭 넣어 묻는다
    async fn fetch(client: &TmdbClient, target: &TitleTarget) -> Result<PosterChoice, String> {
        let id = target
            .external_id
            .parse::<u64>()
            .map_err(|_| format!("TMDB id 가 숫자가 아님: {}", target.external_id))?;
        let base = if target.namespace == "tmdb_tv" {
            format!("/tv/{id}")
        } else {
            format!("/movie/{id}")
        };
        let details = client.get::<TmdbDetails>(&base, &[]).await?;
        let original_language = details.original_language.as_deref();
        let languages = image_language_query(original_language);
        let images = client
            .get::<TmdbImages>(
                &format!("{base}/images"),
                &[("include_image_language", languages.as_str())],
            )
            .await?;
        let poster = select_poster(&images.posters, original_language);
        Ok(PosterChoice {
            path: poster.map(|image| image.file_path.clone()),
            language: poster.and_then(|image| {
                image
                    .iso_639_1
                    .clone()
                    .filter(|language| !language.is_empty())
            }),
        })
    }
}

#[cfg(test)]
mod tests {
    use super::{image_language_query, poster_languages, select_poster, TmdbImage};

    fn image(path: &str, language: Option<&str>, votes: u32) -> TmdbImage {
        TmdbImage {
            file_path: path.to_string(),
            iso_639_1: language.map(str::to_string),
            vote_average: 5.0,
            vote_count: votes,
        }
    }

    fn chosen(posters: &[TmdbImage], original: Option<&str>) -> Option<String> {
        select_poster(posters, original).map(|image| image.file_path.clone())
    }

    #[test]
    fn languages_are_korean_then_original_then_english() {
        assert_eq!(poster_languages(Some("ja")), vec!["ko", "ja", "en"]);
        assert_eq!(poster_languages(Some("ko")), vec!["ko", "en"]);
        assert_eq!(poster_languages(Some("en")), vec!["ko", "en"]);
        assert_eq!(poster_languages(Some("xx")), vec!["ko", "en"]);
        assert_eq!(poster_languages(None), vec!["ko", "en"]);
        assert_eq!(image_language_query(Some("fr")), "ko,fr,en,null");
    }

    #[test]
    fn korean_poster_is_preferred_even_with_fewer_votes() {
        let posters = [
            image("/en.jpg", Some("en"), 50),
            image("/ja.jpg", Some("ja"), 30),
            image("/ko-low.jpg", Some("ko"), 1),
            image("/ko.jpg", Some("ko"), 3),
        ];
        assert_eq!(chosen(&posters, Some("ja")).as_deref(), Some("/ko.jpg"));
    }

    #[test]
    fn original_language_comes_before_english() {
        let posters = [
            image("/en.jpg", Some("en"), 50),
            image("/ja.jpg", Some("ja"), 2),
            image("/plain.jpg", None, 90),
        ];
        assert_eq!(chosen(&posters, Some("ja")).as_deref(), Some("/ja.jpg"));
        assert_eq!(chosen(&posters, Some("fr")).as_deref(), Some("/en.jpg"));
    }

    #[test]
    fn textless_then_any_poster_is_the_last_resort() {
        let posters = [
            image("/de.jpg", Some("de"), 9),
            image("/plain.jpg", None, 1),
        ];
        assert_eq!(chosen(&posters, Some("ja")).as_deref(), Some("/plain.jpg"));
        let posters = [image("/de.jpg", Some("de"), 9)];
        assert_eq!(chosen(&posters, Some("ja")).as_deref(), Some("/de.jpg"));
        assert_eq!(chosen(&[], Some("ja")), None);
    }
}
