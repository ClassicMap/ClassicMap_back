use serde::{Deserialize, Serialize};
use sqlx::FromRow;
use std::{collections::HashMap, fmt, str::FromStr};

use crate::notation::Tonality;
use crate::screen::model::ScreenRecordingUse;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "SCREAMING_SNAKE_CASE")]
pub enum EditorialStatus {
    Discovered,
    IdentifiersMatched,
    FactsVerified,
    EditorReviewed,
    Published,
    ReviewRequired,
}

impl EditorialStatus {
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Discovered => "DISCOVERED",
            Self::IdentifiersMatched => "IDENTIFIERS_MATCHED",
            Self::FactsVerified => "FACTS_VERIFIED",
            Self::EditorReviewed => "EDITOR_REVIEWED",
            Self::Published => "PUBLISHED",
            Self::ReviewRequired => "REVIEW_REQUIRED",
        }
    }
}

impl fmt::Display for EditorialStatus {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        formatter.write_str(self.as_str())
    }
}

impl FromStr for EditorialStatus {
    type Err = String;

    fn from_str(value: &str) -> Result<Self, Self::Err> {
        match value {
            "DISCOVERED" => Ok(Self::Discovered),
            "IDENTIFIERS_MATCHED" => Ok(Self::IdentifiersMatched),
            "FACTS_VERIFIED" => Ok(Self::FactsVerified),
            "EDITOR_REVIEWED" => Ok(Self::EditorReviewed),
            "PUBLISHED" => Ok(Self::Published),
            "REVIEW_REQUIRED" => Ok(Self::ReviewRequired),
            _ => Err(format!("지원하지 않는 editorial status: {value}")),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "SCREAMING_SNAKE_CASE")]
pub enum ClipStatus {
    Pending,
    Queued,
    Generating,
    Ready,
    Published,
    Failed,
    Retired,
}

impl ClipStatus {
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Pending => "PENDING",
            Self::Queued => "QUEUED",
            Self::Generating => "GENERATING",
            Self::Ready => "READY",
            Self::Published => "PUBLISHED",
            Self::Failed => "FAILED",
            Self::Retired => "RETIRED",
        }
    }

    pub const fn can_be_published(self) -> bool {
        matches!(self, Self::Ready | Self::Published)
    }
}

impl fmt::Display for ClipStatus {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        formatter.write_str(self.as_str())
    }
}

impl FromStr for ClipStatus {
    type Err = String;

    fn from_str(value: &str) -> Result<Self, Self::Err> {
        match value {
            "PENDING" => Ok(Self::Pending),
            "QUEUED" => Ok(Self::Queued),
            "GENERATING" => Ok(Self::Generating),
            "READY" => Ok(Self::Ready),
            "PUBLISHED" => Ok(Self::Published),
            "FAILED" => Ok(Self::Failed),
            "RETIRED" => Ok(Self::Retired),
            _ => Err(format!("지원하지 않는 clip status: {value}")),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "SCREAMING_SNAKE_CASE")]
pub enum PerformancePublishStatus {
    Draft,
    Ready,
    Published,
    Retired,
}

impl PerformancePublishStatus {
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Draft => "DRAFT",
            Self::Ready => "READY",
            Self::Published => "PUBLISHED",
            Self::Retired => "RETIRED",
        }
    }
}

impl fmt::Display for PerformancePublishStatus {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        formatter.write_str(self.as_str())
    }
}

impl FromStr for PerformancePublishStatus {
    type Err = String;

    fn from_str(value: &str) -> Result<Self, Self::Err> {
        match value {
            "DRAFT" => Ok(Self::Draft),
            "READY" => Ok(Self::Ready),
            "PUBLISHED" => Ok(Self::Published),
            "RETIRED" => Ok(Self::Retired),
            _ => Err(format!("지원하지 않는 performance publish status: {value}")),
        }
    }
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonCredit {
    pub artist_id: i32,
    pub artist_name: String,
    /// 영어판에서 쓸 이름(영어 이름이 없으면 null)
    pub artist_name_en: Option<String>,
    /// 연주자 사진. 카탈로그 미리보기(작품당 4명)에 없는 연주자도 얼굴을 보여 주려고 싣는다
    pub image_url: Option<String>,
    pub role: String,
    pub is_primary: bool,
    pub display_order: i32,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonPerformance {
    pub id: i32,
    pub source_id: u64,
    pub sector_id: i32,
    pub piece_id: i32,
    pub piece_title: String,
    pub piece_title_en: Option<String>,
    pub composer_id: i32,
    pub composer_name: String,
    pub composer_name_en: Option<String>,
    pub sector_name: String,
    pub sector_name_en: Option<String>,
    pub start_ms: u32,
    pub end_ms: u32,
    pub clip_status: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub clip_url: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub video_id: Option<String>,
    /// `videoId` 영상 안에서 구간이 시작하는 시각. YouTube 원본은 `startMs` 와 같고, 이어 붙인
    /// 원본은 구간이 든 트랙 안 시각이다. YouTube 링크·YouTube 모드 재생은 이 값을 쓴다
    #[serde(skip_serializing_if = "Option::is_none")]
    pub video_start_ms: Option<u32>,
    /// `videoId` 영상 안에서 구간이 끝나는 시각
    #[serde(skip_serializing_if = "Option::is_none")]
    pub video_end_ms: Option<u32>,
    pub credits: Vec<ComparisonCredit>,
    /// 확정된 연주 노트. 없으면 null
    pub note: Option<PerformanceListeningNote>,
    /// 지금 클립의 음량 곡선. 없거나 다른 파일을 잰 것이면 null
    pub loudness: Option<LoudnessProfile>,
    /// 같은 구간 기준 연주에 맞춘 정렬 지도. 없거나 덜 맞으면 null(화면은 비율로 맞춘다)
    pub alignment: Option<ClipAlignment>,
    /// 원본 파일로 작품 전체를 틀 수 있으면 그 파일과 범위. 아직 없으면 null(클립으로 튼다)
    pub media: Option<PerformanceMedia>,
    /// 이 녹음이 그대로 쓰인 영화·드라마. 구간 연주 목록에서만 채우고, 다른 목록에는 빠진다
    #[serde(skip_serializing_if = "Option::is_none")]
    pub screen_uses: Option<Vec<ScreenRecordingUse>>,
}

/// 원본 파일 재생 정보. 시각은 모두 원본 좌표이고, 파일 안 시각 = 원본 시각 - `source_start_ms` 다.
/// 반쯤 채운 모양은 내보내지 않는다. 조건이 하나라도 빠지면 연주의 `media` 가 null 이다
#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct PerformanceMedia {
    /// 인코딩 프로필(예: `v2-fs720`)
    pub profile: String,
    /// 원본 시각 순서대로. 지금은 원본 전체를 담은 파일 하나다
    pub files: Vec<MediaFileRef>,
    /// 하이라이트 띠. 연주의 `startMs`·`endMs` 와 같다
    pub highlight: MediaRange,
    /// 이 원본에서 이어 들을 수 있는 작품 범위(WORK)
    pub work: MediaRange,
    /// 띠가 든 최상위 악장. 악장 줄이 없으면(단악장 등) null
    pub part: Option<MediaPart>,
    /// 이 원본의 최상위 악장 범위. 시작 순
    pub parts: Vec<MediaPart>,
    /// 원본 파일 전체의 음량 곡선. 아직 안 쟀거나, 잰 파일이 지금 파일과 다르거나,
    /// 파일이 둘 이상이면(파일마다 따로 0dB 를 잡아 이어 붙일 수 없다) null
    pub loudness: Option<MediaLoudness>,
}

/// 원본 파일 음량 곡선. `curve_rel_db[i]` 는 원본 시각 `start_ms + i * step_ms` 가 가운데인
/// 창의 세기이고, 파일 전체(작품 앞뒤 박수·무음 포함)에서 가장 센 곳이 0dB 다
#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaLoudness {
    pub step_ms: u16,
    /// `curve_rel_db[0]` 의 원본 좌표(ms). 파일의 `source_start_ms` 와 같다
    pub start_ms: u32,
    pub curve_rel_db: Vec<f64>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaFileRef {
    pub url: String,
    pub source_start_ms: u32,
    pub source_end_ms: u32,
    pub size_bytes: u64,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaRange {
    pub start_ms: u32,
    pub end_ms: u32,
}

impl MediaRange {
    pub fn contains(self, start_ms: u32, end_ms: u32) -> bool {
        self.start_ms <= start_ms && end_ms <= self.end_ms
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct MediaPart {
    pub part_id: u64,
    /// 작품의 최상위 악장 중 몇 번째인지(1부터, `sequence_number` 순). 화면이 「4악장」 표기를 만든다
    pub ordinal: Option<u64>,
    /// 악장 번호(`piece_parts.movement_number`) 그대로. 없으면 null
    pub number: Option<String>,
    pub label: Option<String>,
    pub label_en: Option<String>,
    pub start_ms: u32,
    pub end_ms: u32,
    /// 앞 악장에서 쉼 없이 들어온다. 화면은 경계를 「대략」으로 그린다
    pub attacca_in: bool,
    /// high | medium | low
    pub confidence: String,
}

/// 원본 좌표의 들을 곳. 띠 밖이어도 원본 파일로 들을 수 있으면 나간다
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct FileMoment {
    pub at_ms: u32,
    pub label: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct FeaturedPairFileMoment {
    pub performance_id: i32,
    pub at_ms: u32,
    pub label: String,
}

/// 구간이 걸린 최상위 악장. 화면이 구간을 악장별로 묶는 데 쓴다
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct SectorPart {
    pub part_id: u64,
    /// 작품의 최상위 악장 중 몇 번째인지(1부터)
    pub ordinal: Option<u64>,
    pub number: Option<String>,
    pub label: Option<String>,
    pub label_en: Option<String>,
    /// 구간에 적힌 악장 그 자체의 id. 하위 파트(레퀴엠 Lacrimosa 처럼 Sequenz 아래)에 걸린 구간이면 그 하위 파트,
    /// 최상위 악장에 걸렸거나 하위 파트가 숨김이면 `part_id` 와 같다. 오선 머리의 조성·박자는 이 id 로 찾는다
    pub notation_part_id: u64,
}

/// 정렬 지도. 기준 연주의 `step_ms` 마다 이 연주의 같은 지점(클립 안 ms)이다.
/// 두 연주가 같은 기준을 가리키면 기준을 거쳐 서로의 같은 지점을 찾는다
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ClipAlignment {
    pub reference_performance_id: i32,
    pub step_ms: u16,
    pub positions_ms: Vec<u32>,
}

/// 음량 곡선. 가장 센 곳을 0dB 로 둔 상대값이라 녹음끼리 세기를 견줄 수 없다
#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct LoudnessProfile {
    pub step_ms: u16,
    pub curve_rel_db: Vec<f64>,
    /// 처음 5초 평균
    pub start_rel_db: f64,
    /// 가장 센 곳의 클립 안 시점과 진행률
    pub peak_ms: u32,
    pub peak_ratio: f64,
    /// 곡선 폭(90분위 - 10분위). 2 미만이면 평평해 근거로 쓰지 않는다
    pub range_db: f64,
}

/// 들을 곳. `offset_ms` 는 클립 처음부터 잰 시점이다
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ListeningMoment {
    pub offset_ms: u32,
    pub label: String,
}

/// 연주 노트: 이 연주를 부르는 제목, 두세 문장, 들을 곳, 사실 태그
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct PerformanceListeningNote {
    pub headline: String,
    pub body: String,
    /// 영어판 제목·본문·사실 태그(없으면 null)
    pub headline_en: Option<String>,
    pub body_en: Option<String>,
    pub facts_en: Option<Vec<String>>,
    pub moments: Vec<ListeningMoment>,
    pub facts: Vec<String>,
    /// 원본 좌표의 들을 곳. 띠 안의 것과, `media` 가 있으면 작품 범위 안의 것까지
    pub file_moments: Vec<FileMoment>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct FeaturedPairMoment {
    pub performance_id: i32,
    pub offset_ms: u32,
    pub label: String,
}

/// 구간의 추천 비교 한 쌍. 두 연주 모두 이 구간의 공개 연주일 때만 나간다
#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct FeaturedPair {
    pub performance_ids: [i32; 2],
    pub title: String,
    pub note: String,
    /// 영어판 제목·설명(없으면 null)
    pub title_en: Option<String>,
    pub note_en: Option<String>,
    pub moments: Vec<FeaturedPairMoment>,
    /// 원본 좌표의 들을 곳. 규칙은 연주 노트의 `fileMoments` 와 같다
    pub file_moments: Vec<FeaturedPairFileMoment>,
}

/// DB 에 적힌 들을 곳. `at_ms` 는 원본 영상 시각이다
#[derive(Debug, Clone, Deserialize)]
#[serde(rename_all = "camelCase")]
pub(crate) struct StoredMoment {
    pub at_ms: u32,
    pub label: String,
    #[serde(default)]
    pub performance_id: Option<i32>,
}

/// 원본 좌표 들을 곳 중 들을 수 있는 범위 안의 것만 남긴다. 클립(띠) 안이면 늘 남기고,
/// 원본 파일이 있으면 작품 범위(WORK) 안의 것도 남긴다
pub(crate) fn playable_at(at_ms: u32, band: MediaRange, work: Option<MediaRange>) -> bool {
    band.contains(at_ms, at_ms) || work.is_some_and(|work| work.contains(at_ms, at_ms))
}

pub(crate) fn note_file_moments(
    stored: &[StoredMoment],
    band: MediaRange,
    work: Option<MediaRange>,
) -> Vec<FileMoment> {
    stored
        .iter()
        .filter(|moment| playable_at(moment.at_ms, band, work))
        .map(|moment| FileMoment {
            at_ms: moment.at_ms,
            label: moment.label.clone(),
        })
        .collect()
}

/// 추천 비교의 원본 좌표 들을 곳. 두 연주가 아닌 것은 버린다
pub(crate) fn pair_file_moments(
    stored: &[StoredMoment],
    bounds: [(i32, MediaRange, Option<MediaRange>); 2],
) -> Vec<FeaturedPairFileMoment> {
    stored
        .iter()
        .filter_map(|moment| {
            let performance_id = moment.performance_id?;
            let (_, band, work) = bounds.iter().find(|(id, _, _)| *id == performance_id)?;
            playable_at(moment.at_ms, *band, *work).then(|| FeaturedPairFileMoment {
                performance_id,
                at_ms: moment.at_ms,
                label: moment.label.clone(),
            })
        })
        .collect()
}

/// 원본 영상 시각을 클립 처음부터의 오프셋으로 바꾼다. 클립 밖이면 버린다
/// (클립을 다시 자르면 들을 곳이 구간을 벗어날 수 있다)
pub(crate) fn clip_offset(at_ms: u32, start_ms: u32, end_ms: u32) -> Option<u32> {
    (start_ms..=end_ms)
        .contains(&at_ms)
        .then(|| at_ms - start_ms)
}

/// JSON 배열 열을 읽는다. 비었으면 빈 목록, 모양이 틀리면 `Err`
pub(crate) fn parse_json_list<T: serde::de::DeserializeOwned>(
    raw: Option<&str>,
) -> Result<Vec<T>, serde_json::Error> {
    match raw {
        Some(text) if !text.trim().is_empty() => serde_json::from_str(text),
        _ => Ok(Vec::new()),
    }
}

/// 연주 노트의 들을 곳을 그 연주의 클립 기준으로 바꾼다
pub(crate) fn note_moments(
    stored: Vec<StoredMoment>,
    start_ms: u32,
    end_ms: u32,
) -> Vec<ListeningMoment> {
    stored
        .into_iter()
        .filter_map(|moment| {
            clip_offset(moment.at_ms, start_ms, end_ms).map(|offset_ms| ListeningMoment {
                offset_ms,
                label: moment.label,
            })
        })
        .collect()
}

/// 추천 비교의 들을 곳을 각 연주의 클립 기준으로 바꾼다. 두 연주가 아닌 것은 버린다
pub(crate) fn pair_moments(
    stored: Vec<StoredMoment>,
    bounds: [(i32, u32, u32); 2],
) -> Vec<FeaturedPairMoment> {
    stored
        .into_iter()
        .filter_map(|moment| {
            let performance_id = moment.performance_id?;
            let (_, start_ms, end_ms) = bounds.iter().find(|(id, _, _)| *id == performance_id)?;
            clip_offset(moment.at_ms, *start_ms, *end_ms).map(|offset_ms| FeaturedPairMoment {
                performance_id,
                offset_ms,
                label: moment.label,
            })
        })
        .collect()
}

/// 곡 비교 화면에 공개되는 섹터. 두 카운트는 같은 공개 연주 집합에서 센다.
#[derive(Debug, Clone, Serialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonSector {
    pub id: i32,
    pub piece_id: i32,
    pub sector_name: String,
    pub sector_name_en: Option<String>,
    /// 구간의 갈래. `WHOLE_WORK` · `MOVEMENT` · `EXCERPT` 는 같은 대목의 다른 해석을
    /// 견주는 구간이고, `ARRANGEMENTS` 는 편성이 서로 다른 편곡을 나란히 듣는 구간이다.
    /// 뒤엣것은 정렬 비용 임계를 적용하지 않으므로 화면이 갈래를 표시해야 한다.
    pub sector_type: Option<String>,
    pub description: Option<String>,
    #[sqlx(default)]
    pub description_en: Option<String>,
    pub display_order: Option<i32>,
    pub measure_start: Option<String>,
    pub measure_end: Option<String>,
    pub ready_performance_count: i64,
    pub primary_artist_count: i64,
    /// 확정된 추천 비교. 없으면 null
    #[sqlx(skip)]
    pub featured_pair: Option<FeaturedPair>,
    /// 구간이 걸린 최상위 악장. 악장이 없는 구간이면 null
    #[sqlx(skip)]
    pub part: Option<SectorPart>,
    /// 구간에 적힌 악장(하위 파트일 수 있음). `part` 를 만드는 데만 쓴다
    #[serde(skip)]
    #[sqlx(default)]
    pub piece_part_id: Option<u64>,
}

/// 작품 장르 키. `pieces.genre` 의 CHECK 제약과 같은 목록이다
pub const PIECE_GENRES: [&str; 8] = [
    "symphony",
    "concerto",
    "piano",
    "chamber",
    "orchestral",
    "stage",
    "vocal",
    "screen",
];

pub fn is_piece_genre(value: &str) -> bool {
    PIECE_GENRES.contains(&value)
}

/// 장르 타일에 얹을 대표 초상 수. 화면은 앞 장르가 쓴 작곡가를 건너뛰고 고른다
pub const GENRE_SUMMARY_PORTRAITS: usize = 3;

/// `/comparison-genres` 한 줄: 장르마다 공개 비교 작품 수와 대표 작곡가 초상.
/// 홈·둘러보기 장르 타일이 비교 카탈로그 전체를 받지 않고 이것만 받는다.
#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonGenreSummary {
    pub genre: String,
    pub piece_count: i64,
    /// 연주자 많은 작품의 작곡가부터, 작곡가는 겹치지 않게 최대 `GENRE_SUMMARY_PORTRAITS`명
    pub portraits: Vec<ComparisonGenrePortrait>,
}

#[derive(Debug, Clone, Serialize, PartialEq)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonGenrePortrait {
    pub composer_id: i32,
    pub avatar_url: String,
}

/// 장르가 있는 공개 비교 작품 한 줄 (요약 계산용). 연주자 많은 순으로 온다
#[derive(Debug, Clone, FromRow)]
pub struct ComparisonGenrePieceRow {
    pub genre: String,
    pub piece_id: i32,
    pub composer_id: i32,
    pub composer_avatar_url: Option<String>,
    pub performer_count: i64,
}

/// 작품 줄을 장르 순서(`PIECE_GENRES`)대로 묶는다. 작품이 없는 장르는 빠진다.
/// 줄은 연주자 많은 순으로 들어온다고 보고, 그 순서대로 초상을 고른다.
pub fn summarize_genres(rows: &[ComparisonGenrePieceRow]) -> Vec<ComparisonGenreSummary> {
    PIECE_GENRES
        .iter()
        .filter_map(|genre| {
            let in_genre: Vec<&ComparisonGenrePieceRow> =
                rows.iter().filter(|row| row.genre == *genre).collect();
            if in_genre.is_empty() {
                return None;
            }
            let mut portraits: Vec<ComparisonGenrePortrait> = Vec::new();
            for row in &in_genre {
                if portraits.len() >= GENRE_SUMMARY_PORTRAITS {
                    break;
                }
                let Some(url) = row
                    .composer_avatar_url
                    .as_deref()
                    .filter(|url| !url.is_empty())
                else {
                    continue;
                };
                if portraits
                    .iter()
                    .any(|portrait| portrait.composer_id == row.composer_id)
                {
                    continue;
                }
                portraits.push(ComparisonGenrePortrait {
                    composer_id: row.composer_id,
                    avatar_url: url.to_string(),
                });
            }
            Some(ComparisonGenreSummary {
                genre: (*genre).to_string(),
                piece_count: in_genre.len() as i64,
                portraits,
            })
        })
        .collect()
}

/// 비교 카탈로그의 작품 한 줄. 공개 섹터가 하나 이상 있는 작품만 나온다.
#[derive(Debug, Clone, Serialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonPiece {
    pub piece_id: i32,
    pub piece_title: String,
    #[sqlx(default)]
    pub piece_title_en: Option<String>,
    pub opus_number: Option<String>,
    pub composer_id: i32,
    pub composer_name: String,
    #[sqlx(default)]
    pub composer_name_en: Option<String>,
    pub composer_avatar_url: Option<String>,
    /// 장르 키(`PIECE_GENRES` 중 하나). 아직 분류하지 않은 작품은 null
    pub genre: Option<String>,
    /// 공개 섹터 수
    pub sector_count: i64,
    /// 공개 섹터들에 등장하는 서로 다른 primary artist 수
    pub performer_count: i64,
    /// 카드 그림으로 쓸 대표 연주 영상(YouTube id). 대부분 음반 표지를 띄운 공식 음원 영상이라
    /// 썸네일 가운데를 자르면 앨범 아트가 된다. 첫 공개 구간의 첫 연주를 쓴다
    #[sqlx(skip)]
    pub cover_video_id: Option<String>,
    #[sqlx(skip)]
    pub performers: Vec<ComparisonPiecePerformer>,
    /// 오선지 머리에 그릴 작품 조성. 출처가 있는 것만 있고 없으면 null 이다
    #[sqlx(skip)]
    pub tonality: Option<Tonality>,
    #[sqlx(default)]
    #[serde(skip)]
    pub tonality_tonic: Option<String>,
    #[sqlx(default)]
    #[serde(skip)]
    pub tonality_mode: Option<String>,
}

/// 카탈로그 카드에 얼굴로 보여 줄 연주자. 작품마다 최대 4명.
#[derive(Debug, Clone, Serialize, FromRow)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonPiecePerformer {
    #[serde(skip)]
    pub piece_id: i32,
    pub artist_id: i32,
    pub artist_name: String,
    #[sqlx(default)]
    pub artist_name_en: Option<String>,
    pub image_url: Option<String>,
}

#[derive(Debug, Clone, Serialize)]
#[serde(rename_all = "camelCase")]
pub struct ComparisonPerformancePage {
    pub items: Vec<ComparisonPerformance>,
    pub next_cursor: Option<String>,
}

#[derive(Debug, FromRow)]
pub(crate) struct ComparisonPerformanceRow {
    pub id: i32,
    pub source_id: u64,
    pub sector_id: i32,
    pub piece_id: i32,
    pub piece_title: String,
    #[sqlx(default)]
    pub piece_title_en: Option<String>,
    pub composer_id: i32,
    pub composer_name: String,
    #[sqlx(default)]
    pub composer_name_en: Option<String>,
    pub sector_name: String,
    #[sqlx(default)]
    pub sector_name_en: Option<String>,
    pub start_ms: u32,
    pub end_ms: u32,
    pub clip_status: String,
    pub clip_url: Option<String>,
    pub video_id: Option<String>,
    #[sqlx(default)]
    pub video_start_ms: Option<u64>,
    #[sqlx(default)]
    pub video_end_ms: Option<u64>,
}

#[derive(Debug, FromRow)]
pub(crate) struct ListeningNoteRow {
    pub performance_id: i32,
    pub headline: String,
    pub note: String,
    #[sqlx(default)]
    pub headline_en: Option<String>,
    #[sqlx(default)]
    pub note_en: Option<String>,
    pub moments: Option<String>,
    pub facts: Option<String>,
    #[sqlx(default)]
    pub facts_en: Option<String>,
}

#[derive(Debug, FromRow)]
pub(crate) struct LoudnessProfileRow {
    pub performance_id: i32,
    pub step_ms: u16,
    pub curve_rel_db: String,
    pub start_rel_db: f64,
    pub peak_ms: u32,
    pub peak_ratio: f64,
    pub range_db: f64,
}

#[derive(Debug, FromRow)]
pub(crate) struct ClipAlignmentRow {
    pub performance_id: i32,
    pub reference_performance_id: i32,
    pub step_ms: u16,
    pub positions_ms: String,
}

/// 지금 공개된 원본 파일 한 줄
#[derive(Debug, Clone, FromRow)]
pub(crate) struct MediaFileRow {
    pub id: u64,
    pub performance_source_id: u64,
    pub public_url: String,
    pub encoding_profile_version: String,
    pub source_start_ms: u32,
    /// 잰 파일 길이. 파일이 실제로 덮는 끝은 `source_start_ms + duration_ms` 다
    pub duration_ms: u32,
    pub file_size: u64,
}

impl MediaFileRow {
    /// 파일이 실제로 덮는 원본 끝. 적재기들이 원본 구간을 받는 기준과 같다
    /// (`source_end_ms` 는 적은 값이라 잰 길이와 2초까지 어긋날 수 있다)
    pub fn covered_end_ms(&self) -> u32 {
        self.source_start_ms.saturating_add(self.duration_ms)
    }
}

/// 공개된 원본 구간 한 줄. `piece_part_id` 가 없으면 WORK
#[derive(Debug, Clone, FromRow)]
pub(crate) struct SourceSegmentRow {
    pub performance_source_id: u64,
    pub piece_id: i32,
    pub piece_part_id: Option<u64>,
    pub start_ms: u32,
    pub end_ms: u32,
    pub attacca_in: bool,
    pub confidence: String,
}

/// 작품의 악장 한 줄. 하위 파트는 `parent_part_id` 로 최상위를 찾는다
#[derive(Debug, Clone, FromRow)]
pub(crate) struct PiecePartRow {
    pub id: u64,
    pub parent_part_id: Option<u64>,
    /// 작품 화면에 보이는 악장인가(`piece::repository` 의 VISIBLE_PART 와 같은 규칙)
    pub visible: bool,
    /// 보이는 최상위 악장이면 그 중 몇 번째인지(1부터), 아니면 None
    pub ordinal: Option<u64>,
    pub movement_number: Option<String>,
    pub name_ko: Option<String>,
    pub name_en: Option<String>,
}

/// 구간 악장 칸. 묶음은 보이는 최상위 악장으로, 조성·박자는 구간에 적힌 악장(보이면)으로 잡는다
pub(crate) fn sector_part(parts: &HashMap<u64, PiecePartRow>, part_id: u64) -> Option<SectorPart> {
    let top = visible_top_level_part(parts, part_id)?;
    let notation_part_id = parts
        .get(&part_id)
        .filter(|part| part.visible)
        .map_or(top.id, |part| part.id);
    Some(SectorPart {
        part_id: top.id,
        ordinal: top.ordinal,
        number: top.movement_number.clone(),
        label: top.name_ko.clone(),
        label_en: top.name_en.clone(),
        notation_part_id,
    })
}

/// 최상위 악장을 찾아 보이는 것일 때만 돌려준다. 하위 파트는 보이지 않아도 따라 올라간다
pub(crate) fn visible_top_level_part(
    parts: &HashMap<u64, PiecePartRow>,
    part_id: u64,
) -> Option<&PiecePartRow> {
    top_level_part(parts, part_id)
        .and_then(|top| parts.get(&top))
        .filter(|part| part.visible)
}

/// 원본 파일 정보를 만들 연주 한 줄
#[derive(Debug, Clone, Copy)]
pub(crate) struct MediaTarget {
    pub performance_id: i32,
    pub source_id: u64,
    pub piece_id: i32,
    pub sector_id: i32,
    pub band: MediaRange,
}

/// 하위 파트면 `parent_part_id` 를 따라 최상위 악장을 찾는다. 고리나 끊긴 줄이면 None
pub(crate) fn top_level_part(parts: &HashMap<u64, PiecePartRow>, part_id: u64) -> Option<u64> {
    let mut current = part_id;
    for _ in 0..16 {
        let part = parts.get(&current)?;
        match part.parent_part_id {
            None => return Some(current),
            Some(parent) => current = parent,
        }
    }
    None
}

/// 지금 파일을 잰 음량 곡선 한 줄(해시가 지금 파일과 같은 것만)
#[derive(Debug, FromRow)]
pub(crate) struct MediaLoudnessRow {
    pub media_file_id: u64,
    pub step_ms: u16,
    pub curve_rel_db: String,
}

/// 공개된 파일·구간으로 연주의 `media` 를 만든다. 아래가 모두 맞을 때만 Some 이다
/// - 지금 공개된 파일이 있고 프로필이 하나이며, 파일들이 이어져 WORK 를 덮는다
/// - 그 원본·작품의 WORK 줄이 공개됐고 띠가 WORK 안이다
///
/// `curves` 는 파일 id 별 음량 곡선(점 간격, 곡선)이다. 파일이 하나일 때만 붙는다
pub(crate) fn build_media(
    target: MediaTarget,
    sector_part_id: Option<u64>,
    files: &[MediaFileRow],
    segments: &[SourceSegmentRow],
    parts: &HashMap<u64, PiecePartRow>,
    curves: &HashMap<u64, (u16, Vec<f64>)>,
) -> Option<PerformanceMedia> {
    let first = files.first()?;
    if files
        .iter()
        .any(|file| file.encoding_profile_version != first.encoding_profile_version)
    {
        return None;
    }
    let work = segments
        .iter()
        .find(|segment| segment.piece_part_id.is_none())
        .map(|segment| MediaRange {
            start_ms: segment.start_ms,
            end_ms: segment.end_ms,
        })?;
    if !work.contains(target.band.start_ms, target.band.end_ms) || !covers(files, work) {
        return None;
    }

    let mut media_parts = segments
        .iter()
        .filter_map(|segment| {
            // 보이는 최상위 악장 줄만 낸다
            let part = parts
                .get(&segment.piece_part_id?)
                .filter(|part| part.visible && part.parent_part_id.is_none())?;
            Some(MediaPart {
                part_id: part.id,
                ordinal: part.ordinal,
                number: part.movement_number.clone(),
                label: part.name_ko.clone(),
                label_en: part.name_en.clone(),
                start_ms: segment.start_ms,
                end_ms: segment.end_ms,
                attacca_in: segment.attacca_in,
                confidence: segment.confidence.clone(),
            })
        })
        .collect::<Vec<_>>();
    media_parts.sort_by_key(|part| (part.start_ms, part.part_id));

    // 구간에 악장이 적혀 있으면 그 악장(하위 파트면 최상위) 줄만 쓴다. 그 줄이 아직 공개
    // 전이면 null 이다(구간 part 와 어긋나지 않게). 악장이 없는 구간이면 띠를 담는 악장 줄을 쓴다
    let part = match sector_part_id {
        Some(part_id) => visible_top_level_part(parts, part_id)
            .and_then(|top| media_parts.iter().find(|part| part.part_id == top.id)),
        None => media_parts.iter().find(|part| {
            MediaRange {
                start_ms: part.start_ms,
                end_ms: part.end_ms,
            }
            .contains(target.band.start_ms, target.band.end_ms)
        }),
    }
    .cloned();

    Some(PerformanceMedia {
        profile: first.encoding_profile_version.clone(),
        files: files
            .iter()
            .map(|file| MediaFileRef {
                url: file.public_url.clone(),
                source_start_ms: file.source_start_ms,
                source_end_ms: file.covered_end_ms(),
                size_bytes: file.file_size,
            })
            .collect(),
        highlight: target.band,
        work,
        part,
        parts: media_parts,
        loudness: media_loudness(files, curves),
    })
}

/// 파일이 하나이고 그 파일을 잰 곡선이 있으면 원본 좌표로 옮긴 곡선
fn media_loudness(
    files: &[MediaFileRow],
    curves: &HashMap<u64, (u16, Vec<f64>)>,
) -> Option<MediaLoudness> {
    let [file] = files else {
        return None;
    };
    let (step_ms, curve) = curves.get(&file.id)?;
    Some(MediaLoudness {
        step_ms: *step_ms,
        start_ms: file.source_start_ms,
        curve_rel_db: curve.clone(),
    })
}

/// 시작 순 파일들이 틈 없이 `range` 를 덮는가
fn covers(files: &[MediaFileRow], range: MediaRange) -> bool {
    let mut reached = range.start_ms;
    for file in files {
        if file.source_start_ms > reached {
            return false;
        }
        reached = reached.max(file.covered_end_ms());
        if reached >= range.end_ms {
            return true;
        }
    }
    false
}

#[derive(Debug, FromRow)]
pub(crate) struct FeaturedPairRow {
    pub sector_id: i32,
    pub performance_a_id: i32,
    pub performance_b_id: i32,
    pub title: String,
    pub note: String,
    #[sqlx(default)]
    pub title_en: Option<String>,
    #[sqlx(default)]
    pub note_en: Option<String>,
    pub moments: Option<String>,
    pub a_start_ms: u32,
    pub a_end_ms: u32,
    pub b_start_ms: u32,
    pub b_end_ms: u32,
    pub a_source_id: u64,
    pub b_source_id: u64,
}

#[derive(Debug, FromRow)]
pub(crate) struct ComparisonCreditRow {
    pub source_id: u64,
    pub artist_id: i32,
    pub artist_name: String,
    #[sqlx(default)]
    pub artist_name_en: Option<String>,
    pub image_url: Option<String>,
    pub role: String,
    pub is_primary: bool,
    pub display_order: i32,
}

impl From<ComparisonCreditRow> for ComparisonCredit {
    fn from(row: ComparisonCreditRow) -> Self {
        Self {
            artist_id: row.artist_id,
            artist_name: row.artist_name,
            artist_name_en: row.artist_name_en,
            image_url: row.image_url,
            role: row.role,
            is_primary: row.is_primary,
            display_order: row.display_order,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::{
        build_media, note_file_moments, pair_file_moments, sector_part, top_level_part,
        ComparisonPerformance, FeaturedPairFileMoment, FileMoment, MediaFileRow, MediaRange,
        MediaTarget, PiecePartRow, SourceSegmentRow,
    };
    use super::{
        clip_offset, is_piece_genre, note_moments, pair_moments, parse_json_list, ClipStatus,
        ComparisonSector, EditorialStatus, FeaturedPairMoment, ListeningMoment,
        PerformancePublishStatus, StoredMoment, PIECE_GENRES,
    };
    use super::{summarize_genres, ComparisonGenrePieceRow};
    use serde_json::json;
    use std::{collections::HashMap, str::FromStr};

    const BAND: MediaRange = MediaRange {
        start_ms: 1_367_000,
        end_ms: 1_431_000,
    };

    fn target() -> MediaTarget {
        MediaTarget {
            performance_id: 96,
            source_id: 31,
            piece_id: 75,
            sector_id: 40,
            band: BAND,
        }
    }

    fn file(start_ms: u32, end_ms: u32, profile: &str) -> MediaFileRow {
        MediaFileRow {
            id: u64::from(start_ms) + 1,
            performance_source_id: 31,
            public_url: format!("https://example.test/media/{start_ms}.mp4"),
            encoding_profile_version: profile.to_string(),
            source_start_ms: start_ms,
            duration_ms: end_ms - start_ms,
            file_size: 276_824_064,
        }
    }

    fn segment(part: Option<u64>, start_ms: u32, end_ms: u32) -> SourceSegmentRow {
        SourceSegmentRow {
            performance_source_id: 31,
            piece_id: 75,
            piece_part_id: part,
            start_ms,
            end_ms,
            attacca_in: part == Some(4321),
            confidence: "high".to_string(),
        }
    }

    fn parts() -> HashMap<u64, PiecePartRow> {
        [
            (4318, None, Some(1), Some("I"), Some("1악장")),
            (4321, None, Some(4), Some("IV"), Some("4악장")),
            (9001, Some(4321), None, None, Some("4악장 코다")),
        ]
        .into_iter()
        .map(|(id, parent, ordinal, number, label)| {
            (
                id,
                PiecePartRow {
                    id,
                    parent_part_id: parent,
                    visible: true,
                    ordinal,
                    movement_number: number.map(str::to_string),
                    name_ko: label.map(str::to_string),
                    name_en: None,
                },
            )
        })
        .collect()
    }

    fn no_curves() -> HashMap<u64, (u16, Vec<f64>)> {
        HashMap::new()
    }

    fn movement_segments() -> Vec<SourceSegmentRow> {
        vec![
            segment(Some(4321), 1_336_000, 1_886_000),
            segment(None, 4_000, 1_886_000),
            segment(Some(4318), 4_000, 470_000),
        ]
    }

    #[test]
    fn media_is_built_only_when_file_and_work_cover_the_band() {
        let files = [file(0, 1_899_000, "v2-fs720")];
        let media = build_media(
            target(),
            Some(9001),
            &files,
            &movement_segments(),
            &parts(),
            &no_curves(),
        )
        .expect("파일과 WORK 가 있으면 media");
        assert_eq!(media.profile, "v2-fs720");
        assert_eq!(media.highlight, BAND);
        assert_eq!(
            media.work,
            MediaRange {
                start_ms: 4_000,
                end_ms: 1_886_000
            }
        );
        assert_eq!(
            media
                .parts
                .iter()
                .map(|part| part.part_id)
                .collect::<Vec<_>>(),
            vec![4318, 4321],
            "악장은 시작 순"
        );
        let part = media.part.expect("하위 파트 구간은 최상위 악장으로");
        assert_eq!(part.part_id, 4321);
        assert_eq!(part.number.as_deref(), Some("IV"));
        assert_eq!(part.ordinal, Some(4));
        assert!(part.attacca_in);

        // 구간에 악장이 없으면 띠를 담는 악장 줄을 쓴다
        let by_band = build_media(
            target(),
            None,
            &files,
            &movement_segments(),
            &parts(),
            &no_curves(),
        )
        .expect("media");
        assert_eq!(by_band.part.map(|part| part.part_id), Some(4321));
        // 구간 악장의 줄이 공개 전이면 다른 악장으로 대신하지 않는다
        let unpublished = build_media(
            target(),
            Some(4318),
            &files,
            &movement_segments()[..2],
            &parts(),
            &no_curves(),
        )
        .expect("media");
        assert!(unpublished.part.is_none());

        // 파일 끝은 잰 길이로 본다. 적은 끝(source_end_ms)과 달라도 적재기와 같은 기준이다
        let mut measured = file(0, 1_884_000, "v2-fs720");
        measured.duration_ms = 1_886_500;
        let by_measured = build_media(
            target(),
            None,
            &[measured],
            &movement_segments(),
            &parts(),
            &no_curves(),
        )
        .expect("잰 길이가 WORK 를 덮음");
        assert_eq!(by_measured.files[0].source_end_ms, 1_886_500);
        assert!(by_measured.files[0].source_end_ms >= by_measured.work.end_ms);

        // 보이지 않는 악장은 part 와 parts 에서 빠진다
        let mut hidden = parts();
        hidden.get_mut(&4321).expect("4악장").visible = false;
        let without_hidden = build_media(
            target(),
            Some(9001),
            &files,
            &movement_segments(),
            &hidden,
            &no_curves(),
        )
        .expect("media");
        assert!(without_hidden.part.is_none());
        assert_eq!(
            without_hidden
                .parts
                .iter()
                .map(|part| part.part_id)
                .collect::<Vec<_>>(),
            vec![4318]
        );

        // 단악장: WORK 한 줄만 있으면 part 는 null, parts 는 빈 목록
        let single = build_media(
            target(),
            None,
            &files,
            &[segment(None, 4_000, 1_886_000)],
            &parts(),
            &no_curves(),
        )
        .expect("단악장 media");
        assert!(single.part.is_none());
        assert!(single.parts.is_empty());
    }

    #[test]
    fn media_loudness_is_in_source_coordinates_for_a_single_file_only() {
        let curve = || vec![-20.0, 0.0, -4.0];
        // 원본 4초부터 담은 파일이면 곡선 첫 점은 원본 4초다
        let late = file(4_000, 1_899_000, "v2-fs720");
        let curves = HashMap::from([(late.id, (1_000, curve()))]);
        let media = build_media(
            target(),
            None,
            &[late],
            &movement_segments(),
            &parts(),
            &curves,
        )
        .expect("media");
        let loudness = media.loudness.expect("잰 파일이면 곡선");
        assert_eq!(loudness.start_ms, 4_000);
        assert_eq!(loudness.step_ms, 1_000);
        assert_eq!(loudness.curve_rel_db, curve());

        // 곡선이 없는 파일(안 쟀거나 해시가 달라 빠짐)이면 media 는 그대로, 곡선만 null
        let unmeasured = build_media(
            target(),
            None,
            &[file(0, 1_899_000, "v2-fs720")],
            &movement_segments(),
            &parts(),
            &curves,
        )
        .expect("media");
        assert!(unmeasured.loudness.is_none());

        // 파일이 둘이면 둘 다 잰 곡선이 있어도 null(파일마다 0dB 기준이 다르다)
        let split = [
            file(0, 900_000, "v2-fs720"),
            file(900_000, 1_899_000, "v2-fs720"),
        ];
        let both = split
            .iter()
            .map(|file| (file.id, (1_000, curve())))
            .collect::<HashMap<_, _>>();
        let media = build_media(
            target(),
            None,
            &split,
            &movement_segments(),
            &parts(),
            &both,
        )
        .expect("이어진 두 파일도 media");
        assert_eq!(media.files.len(), 2);
        assert!(media.loudness.is_none());
    }

    #[test]
    fn media_is_null_when_any_condition_is_missing() {
        let files = [file(0, 1_899_000, "v2-fs720")];
        assert!(
            build_media(
                target(),
                None,
                &[],
                &movement_segments(),
                &parts(),
                &no_curves()
            )
            .is_none(),
            "파일 없음"
        );
        assert!(
            build_media(
                target(),
                None,
                &files,
                &[segment(Some(4321), 1_336_000, 1_886_000)],
                &parts(),
                &no_curves(),
            )
            .is_none(),
            "WORK 없음"
        );
        assert!(
            build_media(
                target(),
                None,
                &files,
                &[segment(None, 1_400_000, 1_886_000)],
                &parts(),
                &no_curves(),
            )
            .is_none(),
            "띠가 WORK 밖"
        );
        assert!(
            build_media(
                target(),
                None,
                &[file(0, 1_000_000, "v2-fs720")],
                &movement_segments(),
                &parts(),
                &no_curves(),
            )
            .is_none(),
            "파일이 WORK 를 덮지 않음"
        );
        assert!(
            build_media(
                target(),
                None,
                &[
                    file(0, 1_000_000, "v2-fs720"),
                    file(1_000_000, 1_899_000, "v1-copy")
                ],
                &movement_segments(),
                &parts(),
                &no_curves(),
            )
            .is_none(),
            "프로필이 섞임"
        );
        assert!(
            build_media(
                target(),
                None,
                &[
                    file(0, 1_000_000, "v2-fs720"),
                    file(1_000_500, 1_899_000, "v2-fs720")
                ],
                &movement_segments(),
                &parts(),
                &no_curves(),
            )
            .is_none(),
            "파일 사이에 틈"
        );
        assert!(
            build_media(
                target(),
                None,
                &[
                    file(0, 1_000_000, "v2-fs720"),
                    file(990_000, 1_899_000, "v2-fs720")
                ],
                &movement_segments(),
                &parts(),
                &no_curves(),
            )
            .is_some(),
            "이어진 두 파일은 덮음"
        );
    }

    #[test]
    fn sector_part_groups_by_top_level_and_keeps_own_part_for_notation() {
        let mut parts = parts();
        // 최상위 악장에 걸린 구간: 두 id 가 같다
        let first = sector_part(&parts, 4318).expect("1악장");
        assert_eq!((first.part_id, first.notation_part_id), (4318, 4318));
        // 하위 파트에 걸린 구간: 묶음·이름은 최상위, 조성·박자는 하위 파트
        let coda = sector_part(&parts, 9001).expect("4악장 코다");
        assert_eq!((coda.part_id, coda.notation_part_id), (4321, 9001));
        assert_eq!(coda.label.as_deref(), Some("4악장"));
        let json = serde_json::to_value(&coda).expect("직렬화");
        assert_eq!(json["partId"], 4321);
        assert_eq!(json["notationPartId"], 9001);
        // 하위 파트가 숨김이면 최상위 id 를 쓴다(악장 목록에 없는 id 를 내지 않음)
        parts.get_mut(&9001).expect("코다").visible = false;
        assert_eq!(
            sector_part(&parts, 9001).map(|part| part.notation_part_id),
            Some(4321)
        );
        // 최상위가 숨김이면 칸이 없다
        parts.get_mut(&4321).expect("4악장").visible = false;
        assert!(sector_part(&parts, 9001).is_none());
        assert!(sector_part(&parts, 1).is_none());
    }

    #[test]
    fn top_level_part_follows_parents_and_stops_on_loops() {
        let mut parts = parts();
        assert_eq!(top_level_part(&parts, 9001), Some(4321));
        assert_eq!(top_level_part(&parts, 4318), Some(4318));
        assert_eq!(top_level_part(&parts, 1), None);
        parts.get_mut(&4321).expect("4악장").parent_part_id = Some(9001);
        assert_eq!(top_level_part(&parts, 9001), None, "고리");
    }

    #[test]
    fn file_moments_keep_band_moments_and_work_moments_only_with_media() {
        let stored: Vec<StoredMoment> = parse_json_list(Some(
            r#"[{"atMs": 1369600, "label": "띠 안"}, {"atMs": 1500000, "label": "띠 밖"},
                {"atMs": 1900000, "label": "작품 밖"}]"#,
        ))
        .expect("들을 곳 JSON");
        let work = MediaRange {
            start_ms: 4_000,
            end_ms: 1_886_000,
        };
        let labels = |moments: Vec<FileMoment>| {
            moments
                .into_iter()
                .map(|moment| moment.label)
                .collect::<Vec<_>>()
        };
        assert_eq!(
            labels(note_file_moments(&stored, BAND, None)),
            vec!["띠 안"]
        );
        assert_eq!(
            labels(note_file_moments(&stored, BAND, Some(work))),
            vec!["띠 안", "띠 밖"]
        );

        let pair_stored: Vec<StoredMoment> = parse_json_list(Some(
            r#"[{"performanceId": 96, "atMs": 1500000, "label": "A 띠 밖"},
                {"performanceId": 97, "atMs": 1500000, "label": "B 띠 밖"},
                {"performanceId": 98, "atMs": 1369600, "label": "다른 연주"}]"#,
        ))
        .expect("추천 비교 JSON");
        assert_eq!(
            pair_file_moments(&pair_stored, [(96, BAND, Some(work)), (97, BAND, None)]),
            vec![FeaturedPairFileMoment {
                performance_id: 96,
                at_ms: 1_500_000,
                label: "A 띠 밖".to_string(),
            }]
        );
    }

    fn performance(media: Option<super::PerformanceMedia>) -> ComparisonPerformance {
        ComparisonPerformance {
            id: 96,
            source_id: 31,
            sector_id: 40,
            piece_id: 75,
            piece_title: "교향곡 5번".to_string(),
            piece_title_en: None,
            composer_id: 1,
            composer_name: "베토벤".to_string(),
            composer_name_en: None,
            sector_name: "4악장 코다".to_string(),
            sector_name_en: None,
            start_ms: BAND.start_ms,
            end_ms: BAND.end_ms,
            clip_status: "ready".to_string(),
            clip_url: Some("https://example.test/clip.mp4".to_string()),
            video_id: Some("NWWbA5H5pEs".to_string()),
            video_start_ms: Some(BAND.start_ms),
            video_end_ms: Some(BAND.end_ms),
            credits: Vec::new(),
            note: None,
            loudness: None,
            alignment: None,
            media,
            screen_uses: None,
        }
    }

    #[test]
    fn performance_serializes_media_as_null_or_full_shape() {
        let value = serde_json::to_value(performance(None)).expect("연주 직렬화");
        assert!(
            value.get("media").is_some_and(serde_json::Value::is_null),
            "파일이 없으면 media 키는 null"
        );

        let media = build_media(
            target(),
            Some(4321),
            &[file(0, 1_899_000, "v2-fs720")],
            &movement_segments(),
            &parts(),
            &HashMap::from([(1, (1_000, vec![-3.5, 0.0, -1.2]))]),
        );
        let value = serde_json::to_value(performance(media)).expect("연주 직렬화");
        assert_eq!(
            value["media"],
            json!({
                "profile": "v2-fs720",
                "files": [{
                    "url": "https://example.test/media/0.mp4",
                    "sourceStartMs": 0,
                    "sourceEndMs": 1_899_000,
                    "sizeBytes": 276_824_064
                }],
                "highlight": {"startMs": 1_367_000, "endMs": 1_431_000},
                "work": {"startMs": 4_000, "endMs": 1_886_000},
                "loudness": {"stepMs": 1_000, "startMs": 0, "curveRelDb": [-3.5, 0.0, -1.2]},
                "part": {
                    "partId": 4321, "ordinal": 4, "number": "IV", "label": "4악장", "labelEn": null,
                    "startMs": 1_336_000, "endMs": 1_886_000,
                    "attaccaIn": true, "confidence": "high"
                },
                "parts": [
                    {
                        "partId": 4318, "ordinal": 1, "number": "I", "label": "1악장", "labelEn": null,
                        "startMs": 4_000, "endMs": 470_000,
                        "attaccaIn": false, "confidence": "high"
                    },
                    {
                        "partId": 4321, "ordinal": 4, "number": "IV", "label": "4악장", "labelEn": null,
                        "startMs": 1_336_000, "endMs": 1_886_000,
                        "attaccaIn": true, "confidence": "high"
                    }
                ]
            })
        );
        assert!(
            value["media"].get("fullAlignment").is_none(),
            "4단계 칸은 아직 없음"
        );
    }

    #[test]
    fn status_values_match_database_contract() {
        assert_eq!(EditorialStatus::Published.as_str(), "PUBLISHED");
        assert_eq!(ClipStatus::Ready.as_str(), "READY");
        assert_eq!(PerformancePublishStatus::Draft.as_str(), "DRAFT");
        assert!(ClipStatus::Ready.can_be_published());
        assert!(ClipStatus::Published.can_be_published());
        assert!(!ClipStatus::Generating.can_be_published());
    }

    #[test]
    fn sector_serializes_missing_values_as_null() {
        let sector = ComparisonSector {
            id: 14,
            piece_id: 226,
            sector_name: "1악장 카덴차".to_string(),
            sector_name_en: None,
            sector_type: Some("EXCERPT".to_string()),
            description: None,
            description_en: None,
            display_order: Some(1),
            measure_start: None,
            measure_end: None,
            ready_performance_count: 4,
            primary_artist_count: 3,
            featured_pair: None,
            part: None,
            piece_part_id: Some(4318),
        };

        let value = serde_json::to_value(sector).expect("섹터 직렬화");
        assert!(
            value.get("piecePartId").is_none(),
            "내부 칸은 내보내지 않음"
        );
        assert_eq!(value["sectorName"], "1악장 카덴차");
        assert_eq!(value["readyPerformanceCount"], 4);
        assert_eq!(value["primaryArtistCount"], 3);
        assert_eq!(value["sectorType"], "EXCERPT");
        for key in [
            "sectorNameEn",
            "description",
            "measureStart",
            "measureEnd",
            "featuredPair",
            "part",
        ] {
            assert!(
                value.get(key).is_some_and(serde_json::Value::is_null),
                "{key}"
            );
        }
    }

    #[test]
    fn moments_become_clip_offsets_and_drop_outside_clip() {
        assert_eq!(clip_offset(238_600, 236_000, 259_000), Some(2_600));
        assert_eq!(clip_offset(236_000, 236_000, 259_000), Some(0));
        assert_eq!(clip_offset(259_000, 236_000, 259_000), Some(23_000));
        assert_eq!(clip_offset(235_999, 236_000, 259_000), None);
        assert_eq!(clip_offset(259_001, 236_000, 259_000), None);

        let stored: Vec<StoredMoment> = parse_json_list(Some(
            r#"[{"atMs": 238600, "label": "시작하자마자 정점"}, {"atMs": 300000, "label": "밖"}]"#,
        ))
        .expect("들을 곳 JSON");
        assert_eq!(
            note_moments(stored, 236_000, 259_000),
            vec![ListeningMoment {
                offset_ms: 2_600,
                label: "시작하자마자 정점".to_string(),
            }]
        );
    }

    #[test]
    fn pair_moments_keep_only_the_two_performances() {
        let stored: Vec<StoredMoment> = parse_json_list(Some(
            r#"[
                {"performanceId": 93, "atMs": 238600, "label": "키신의 정점"},
                {"performanceId": 102, "atMs": 262900, "label": "랑랑의 정점"},
                {"performanceId": 104, "atMs": 250000, "label": "다른 연주"},
                {"atMs": 240000, "label": "연주 없음"}
            ]"#,
        ))
        .expect("추천 비교 JSON");
        let moments = pair_moments(stored, [(93, 236_000, 259_000), (102, 243_000, 267_000)]);
        assert_eq!(
            moments,
            vec![
                FeaturedPairMoment {
                    performance_id: 93,
                    offset_ms: 2_600,
                    label: "키신의 정점".to_string(),
                },
                FeaturedPairMoment {
                    performance_id: 102,
                    offset_ms: 19_900,
                    label: "랑랑의 정점".to_string(),
                },
            ]
        );
    }

    #[test]
    fn empty_json_lists_read_as_empty_and_bad_shapes_fail() {
        assert!(parse_json_list::<String>(None).expect("없음").is_empty());
        assert!(parse_json_list::<String>(Some("[]"))
            .expect("빈 배열")
            .is_empty());
        assert_eq!(
            parse_json_list::<String>(Some(r#"["오시아 카덴차"]"#)).expect("사실 태그"),
            vec!["오시아 카덴차".to_string()]
        );
        assert!(parse_json_list::<StoredMoment>(Some(r#"[{"label": "시점 없음"}]"#)).is_err());
    }

    #[test]
    fn unknown_status_is_rejected() {
        assert!(ClipStatus::from_str("DONE").is_err());
        assert!(EditorialStatus::from_str("VERIFIED").is_err());
        assert!(PerformancePublishStatus::from_str("QUEUED").is_err());
    }

    #[test]
    fn piece_genres_match_migration_check() {
        let migration = include_str!("../../migrations/202611110901_add_soundtrack_genre.sql");
        let check = migration
            .split("genre IN (")
            .nth(1)
            .and_then(|rest| rest.split(')').next())
            .expect("장르 CHECK 목록");
        let keys: Vec<&str> = check
            .split(',')
            .map(|key| key.trim().trim_matches('\''))
            .collect();
        assert_eq!(keys, PIECE_GENRES);
        assert!(is_piece_genre("piano"));
        assert!(!is_piece_genre("jazz"));
        assert!(!is_piece_genre("Piano"));
    }

    fn genre_row(
        genre: &str,
        piece_id: i32,
        composer_id: i32,
        avatar: Option<&str>,
    ) -> ComparisonGenrePieceRow {
        ComparisonGenrePieceRow {
            genre: genre.to_string(),
            piece_id,
            composer_id,
            composer_avatar_url: avatar.map(str::to_string),
            performer_count: 0,
        }
    }

    #[test]
    fn genre_summary_counts_in_genre_order_and_skips_repeated_composers() {
        let rows = vec![
            genre_row("piano", 1, 10, Some("a.jpg")),
            genre_row("symphony", 2, 20, Some("b.jpg")),
            genre_row("piano", 3, 10, Some("a2.jpg")),
            genre_row("piano", 4, 11, None),
            genre_row("piano", 5, 12, Some("c.jpg")),
        ];
        let summary = summarize_genres(&rows);
        assert_eq!(
            summary
                .iter()
                .map(|item| item.genre.as_str())
                .collect::<Vec<_>>(),
            vec!["symphony", "piano"],
            "장르 순서를 따르고 작품 없는 장르는 뺀다"
        );
        let piano = &summary[1];
        assert_eq!(piano.piece_count, 4);
        assert_eq!(
            piano
                .portraits
                .iter()
                .map(|portrait| portrait.composer_id)
                .collect::<Vec<_>>(),
            vec![10, 12],
            "같은 작곡가는 한 번, 초상 없는 작곡가는 건너뛴다"
        );
    }
}
