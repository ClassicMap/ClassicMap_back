use super::category::{stored_values_matching_label, CategoryFilter};
use super::model::{
    Artist, ArtistAward, ArtistBanner, ArtistWithAwards, CreateArtist, CreateArtistAward,
    ImageCredit, UpdateArtist,
};
use super::nationality::nationality_code;
use crate::db::DbPool;
use crate::logger::Logger;
use crate::search::SearchText;
use sqlx::{Error, MySql, Transaction};
use std::collections::HashMap;

pub struct ArtistRepository;

/// 목록 등급 순서: S → A → B → Rising → 그 밖.
const FEATURED_TIER: &str =
    "CASE tier WHEN 'S' THEN 0 WHEN 'A' THEN 1 WHEN 'B' THEN 2 WHEN 'Rising' THEN 3 ELSE 4 END";
/// 한국 연주자. 국적 칸에 영어·한국어가 섞여 있어 둘 다 본다.
const KOREAN: &str =
    "(COALESCE(nationality, '') LIKE '%Korea%' OR COALESCE(nationality, '') LIKE '%한국%')";

/// 기본 목록 순서에 쓰는 칸: 같은 등급·같은 쪽(한국/세계) 안에서 등록 순 번호(0부터).
fn featured_seq_column() -> String {
    format!("ROW_NUMBER() OVER (PARTITION BY {FEATURED_TIER}, {KOREAN} ORDER BY id) - 1 AS featured_seq")
}

/// 기본 목록 순서: 등급 → 등급 안에서 세계 연주자 둘 다음 한국 연주자 하나.
/// 등록 순서대로 두면 먼저 넣은 한국 연주자가 앞에 몰려서 섞는다(2026-11-08 사용자 결정).
/// 평점(rating)은 몇 명만 임의로 채워져 있고 NULL 이 섞여 있어 순서에 쓰지 않는다.
fn featured_order() -> String {
    format!(
        "{FEATURED_TIER}, \
         CASE WHEN {KOREAN} THEN featured_seq * 3 + 2 ELSE featured_seq + FLOOR(featured_seq / 2) END, id"
    )
}

/// 목록·검색에 내놓는 연주자: 숨김 까닭(`artists.hidden_reason`)이 없다. 상세(find_by_id)는 거르지 않는다.
/// v_artists_full 은 hidden_reason 을 담지 않아서 원본 표를 본다.
const VISIBLE_ARTIST: &str =
    "id NOT IN (SELECT hidden.id FROM artists hidden WHERE hidden.hidden_reason IS NOT NULL)";

impl ArtistRepository {
    pub async fn find_all(pool: &DbPool, offset: i64, limit: i64) -> Result<Vec<Artist>, Error> {
        let query = format!(
            "SELECT *, {} FROM v_artists_full WHERE {VISIBLE_ARTIST} ORDER BY {} LIMIT ? OFFSET ?",
            featured_seq_column(),
            featured_order()
        );
        let mut artists = sqlx::query_as::<_, Artist>(&query)
            .bind(limit)
            .bind(offset)
            .fetch_all(pool)
            .await?;
        Self::attach_nationalities(pool, &mut artists).await?;
        Ok(artists)
    }

    pub async fn find_by_id(pool: &DbPool, id: i32) -> Result<Option<Artist>, Error> {
        let artist = sqlx::query_as::<_, Artist>("SELECT * FROM v_artists_full WHERE id = ?")
            .bind(id)
            .fetch_optional(pool)
            .await?;
        Self::with_nationalities(pool, artist).await
    }

    /// 국적 코드(`artist_nationalities`)를 한 번의 질의로 채운다. 줄이 없는 연주자는 빈 배열이다.
    pub async fn attach_nationalities(pool: &DbPool, artists: &mut [Artist]) -> Result<(), Error> {
        if artists.is_empty() {
            return Ok(());
        }
        let query = format!(
            // country_code 는 ascii_bin 이라 그대로 읽으면 BINARY 로 온다
            "SELECT artist_id, CAST(country_code AS CHAR CHARACTER SET utf8mb4) FROM artist_nationalities
             WHERE artist_id IN ({})
             ORDER BY artist_id, display_order, country_code",
            vec!["?"; artists.len()].join(", ")
        );
        let mut rows = sqlx::query_as::<_, (i32, String)>(&query);
        for artist in artists.iter() {
            rows = rows.bind(artist.id);
        }
        let mut codes: HashMap<i32, Vec<String>> = HashMap::new();
        for (artist_id, code) in rows.fetch_all(pool).await? {
            codes.entry(artist_id).or_default().push(code);
        }
        for artist in artists.iter_mut() {
            artist.nationalities = codes.remove(&artist.id).unwrap_or_default();
        }
        Ok(())
    }

    async fn with_nationalities(
        pool: &DbPool,
        artist: Option<Artist>,
    ) -> Result<Option<Artist>, Error> {
        let Some(mut artist) = artist else {
            return Ok(None);
        };
        Self::attach_nationalities(pool, std::slice::from_mut(&mut artist)).await?;
        Ok(Some(artist))
    }
    pub async fn create(pool: &DbPool, artist: CreateArtist) -> Result<i32, Error> {
        let mut tx = pool.begin().await?;
        let result = sqlx::query(
            "INSERT INTO artists (name, english_name, category, tier, nationality, rating, image_url, cover_image_url, birth_year, bio, style, concert_count, album_count, top_award_id)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
        )
        .bind(&artist.name)
        .bind(&artist.english_name)
        .bind(&artist.category)
        .bind(&artist.tier)
        .bind(&artist.nationality)
        .bind(artist.rating)
        .bind(&artist.image_url)
        .bind(&artist.cover_image_url)
        .bind(&artist.birth_year)
        .bind(&artist.bio)
        .bind(&artist.style)
        .bind(artist.concert_count.unwrap_or(0))
        .bind(artist.album_count.unwrap_or(0))
        .bind(artist.top_award_id)
        .execute(&mut *tx)
        .await?;
        let id = result.last_insert_id() as i32;
        Self::set_primary_nationality(&mut tx, id, &artist.nationality).await?;
        tx.commit().await?;

        Ok(id)
    }

    pub async fn update(pool: &DbPool, id: i32, artist: UpdateArtist) -> Result<u64, Error> {
        let current = Self::find_by_id(pool, id).await?;
        if current.is_none() {
            return Ok(0);
        }
        let current = current.unwrap();
        let changed_nationality = artist
            .nationality
            .clone()
            .filter(|value| *value != current.nationality);

        let mut tx = pool.begin().await?;
        let result = sqlx::query(
            "UPDATE artists SET name = ?, english_name = ?, category = ?, tier = ?, nationality = ?,
             rating = ?, image_url = ?, cover_image_url = ?, birth_year = ?, bio = ?, style = ?,
             concert_count = ?, album_count = ?, top_award_id = ?
             WHERE id = ?"
        )
        .bind(artist.name.unwrap_or(current.name))
        .bind(artist.english_name.unwrap_or(current.english_name))
        .bind(artist.category.unwrap_or(current.category))
        .bind(artist.tier.unwrap_or(current.tier))
        .bind(artist.nationality.unwrap_or(current.nationality))
        .bind(artist.rating.or(current.rating))
        .bind(artist.image_url.or(current.image_url))
        .bind(artist.cover_image_url.or(current.cover_image_url))
        .bind(artist.birth_year.or(current.birth_year))
        .bind(artist.bio.or(current.bio))
        .bind(artist.style.or(current.style))
        .bind(artist.concert_count.unwrap_or(current.concert_count))
        .bind(artist.album_count.unwrap_or(current.album_count))
        .bind(artist.top_award_id.or(current.top_award_id))
        .bind(id)
        .execute(&mut *tx)
        .await?;
        if let Some(value) = changed_nationality {
            Self::set_primary_nationality(&mut tx, id, &value).await?;
        }
        tx.commit().await?;

        Ok(result.rows_affected())
    }

    /// 관리자가 넣은 nationality 값을 대응표(migration 202612190009 와 같은 표)로 나라 코드로 바꿔
    /// 대표 국적 줄(display_order 0)을 바꿔 넣는다. 대표 국적이 이미 그 나라면 그대로 둔다.
    /// 그 나라가 두 번째 국적으로 있었으면 그 줄을 지우고 대표 줄로 넣는다(같은 나라 줄은 하나).
    /// 대응표에 없는 값이면 표는 그대로 두고 경고만 남긴다.
    async fn set_primary_nationality(
        tx: &mut Transaction<'_, MySql>,
        artist_id: i32,
        value: &str,
    ) -> Result<(), Error> {
        let Some(code) = nationality_code(value) else {
            if !value.trim().is_empty() {
                Logger::warn(
                    "ARTIST",
                    &format!(
                        "nationality '{value}' has no ISO code mapping; artist_nationalities left unchanged (artist {artist_id})"
                    ),
                );
            }
            return Ok(());
        };
        let primary: Option<String> = sqlx::query_scalar(
            "SELECT CAST(country_code AS CHAR CHARACTER SET utf8mb4) FROM artist_nationalities
             WHERE artist_id = ? AND display_order = 0",
        )
        .bind(artist_id)
        .fetch_optional(&mut **tx)
        .await?;
        if primary.as_deref() == Some(code) {
            return Ok(());
        }
        sqlx::query(
            "DELETE FROM artist_nationalities
             WHERE artist_id = ? AND (display_order = 0 OR country_code = ?)",
        )
        .bind(artist_id)
        .bind(code)
        .execute(&mut **tx)
        .await?;
        sqlx::query(
            "INSERT INTO artist_nationalities (artist_id, country_code, display_order, source)
             VALUES (?, ?, 0, 'admin')",
        )
        .bind(artist_id)
        .bind(code)
        .execute(&mut **tx)
        .await?;
        Ok(())
    }

    pub async fn delete(pool: &DbPool, id: i32) -> Result<u64, Error> {
        let result = sqlx::query("DELETE FROM artists WHERE id = ?")
            .bind(id)
            .execute(pool)
            .await?;

        Ok(result.rows_affected())
    }

    // Artist with awards
    pub async fn find_by_id_with_awards(
        pool: &DbPool,
        id: i32,
    ) -> Result<Option<ArtistWithAwards>, Error> {
        let artist_opt = Self::find_by_id(pool, id).await?;

        if let Some(artist) = artist_opt {
            let awards = Self::find_awards_by_artist(pool, id).await?;
            let image_credit = Self::find_image_credit(pool, id).await?;
            let banner = Self::find_banner(pool, id).await?;
            Ok(Some(ArtistWithAwards {
                artist,
                awards,
                image_credit,
                banner,
            }))
        } else {
            Ok(None)
        }
    }

    /// 지금 사진과 같은 파일의 공개된 출처 기록. 사진을 바꾸면 옛 기록은 맞지 않으므로 파일 주소로 맞춘다
    pub async fn find_image_credit(
        pool: &DbPool,
        artist_id: i32,
    ) -> Result<Option<ImageCredit>, Error> {
        sqlx::query_as::<_, ImageCredit>(
            "SELECT NULLIF(image.credit_line, '') AS credit_line,
                    NULLIF(image.author, '') AS author,
                    NULLIF(image.license, '') AS license,
                    NULLIF(image.license_url, '') AS license_url,
                    image.source_url
             FROM artists artist
             JOIN entity_images image
               ON image.authority_entity_id = artist.authority_entity_id
              AND image.file_url = artist.image_url
             WHERE artist.id = ?
               AND image.editorial_status = 'PUBLISHED'
             ORDER BY image.is_primary DESC, image.id DESC
             LIMIT 1",
        )
        .bind(artist_id)
        .fetch_optional(pool)
        .await
    }

    /// 화면 머리 배너: 공개된 'banner' 종류 그림 중 대표
    pub async fn find_banner(pool: &DbPool, artist_id: i32) -> Result<Option<ArtistBanner>, Error> {
        sqlx::query_as::<_, ArtistBanner>(
            "SELECT image.file_url AS url,
                    NULLIF(image.focal_point, '') AS focal_point,
                    NULLIF(image.credit_line, '') AS credit_line,
                    NULLIF(image.author, '') AS author,
                    NULLIF(image.license, '') AS license,
                    NULLIF(image.license_url, '') AS license_url,
                    image.source_url
             FROM artists artist
             JOIN entity_images image
               ON image.authority_entity_id = artist.authority_entity_id
              AND image.image_kind = 'banner'
             WHERE artist.id = ?
               AND image.editorial_status = 'PUBLISHED'
             ORDER BY image.is_primary DESC, image.id DESC
             LIMIT 1",
        )
        .bind(artist_id)
        .fetch_optional(pool)
        .await
    }

    // Award CRUD
    pub async fn find_awards_by_artist(
        pool: &DbPool,
        artist_id: i32,
    ) -> Result<Vec<ArtistAward>, Error> {
        sqlx::query_as::<_, ArtistAward>(
            "SELECT * FROM artist_awards WHERE artist_id = ? ORDER BY display_order, year DESC",
        )
        .bind(artist_id)
        .fetch_all(pool)
        .await
    }

    pub async fn create_award(
        pool: &DbPool,
        artist_id: i32,
        award: CreateArtistAward,
    ) -> Result<i32, Error> {
        let result = sqlx::query(
            "INSERT INTO artist_awards (artist_id, year, award_name, award_type, organization, category, ranking, source, notes, display_order)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
        )
        .bind(artist_id)
        .bind(&award.year)
        .bind(&award.award_name)
        .bind(&award.award_type)
        .bind(&award.organization)
        .bind(&award.category)
        .bind(&award.ranking)
        .bind(&award.source)
        .bind(&award.notes)
        .bind(award.display_order.unwrap_or(0))
        .execute(pool)
        .await?;

        Ok(result.last_insert_id() as i32)
    }

    pub async fn delete_award(pool: &DbPool, award_id: i32) -> Result<u64, Error> {
        let result = sqlx::query("DELETE FROM artist_awards WHERE id = ?")
            .bind(award_id)
            .execute(pool)
            .await?;

        Ok(result.rows_affected())
    }

    pub async fn delete_awards_by_artist(pool: &DbPool, artist_id: i32) -> Result<u64, Error> {
        let result = sqlx::query("DELETE FROM artist_awards WHERE artist_id = ?")
            .bind(artist_id)
            .execute(pool)
            .await?;

        Ok(result.rows_affected())
    }

    /// Full-text search across artists with pagination.
    /// 검색어가 있으면 이름 관련도(완전 일치 → 접두사 → 포함 → 다른 열)를 먼저 본다.
    pub async fn search_artists_by_text(
        pool: &DbPool,
        search_query: Option<&str>,
        tier: Option<&str>,
        category: Option<&CategoryFilter>,
        offset: i64,
        limit: i64,
    ) -> Result<Vec<Artist>, Error> {
        let search_text = SearchText::parse(search_query);
        // "피아" 같은 검색어가 분류 라벨(피아니스트)에 걸리면 그 분류의 원본 값도 찾는다.
        let label_values = search_query
            .map(stored_values_matching_label)
            .unwrap_or_default();

        let mut query = format!(
            "SELECT *, {} FROM v_artists_full WHERE {VISIBLE_ARTIST}",
            featured_seq_column()
        );

        // Text search across multiple fields
        if search_text.is_some() {
            query.push_str(
                " AND (name LIKE ? OR english_name LIKE ? OR category LIKE ? OR nationality LIKE ? OR bio LIKE ? OR style LIKE ?"
            );
            if !label_values.is_empty() {
                query.push_str(&format!(
                    " OR category IN ({})",
                    vec!["?"; label_values.len()].join(", ")
                ));
            }
            query.push(')');
        }

        // Tier filter
        if tier.is_some() {
            query.push_str(" AND tier = ?");
        }

        // Category filter: 코드에 묶인 원본 값 전부를 SQL에서 거른다.
        if let Some(filter) = category {
            query.push_str(" AND ");
            query.push_str(&filter.sql("category"));
        }

        let relevance = search_text
            .as_ref()
            .map(|text| text.name_relevance(&["name", "english_name"]));
        query.push_str(" ORDER BY ");
        if let Some((relevance_sql, _)) = &relevance {
            query.push_str(relevance_sql);
            query.push_str(", ");
        }
        query.push_str(&featured_order());
        query.push_str(" LIMIT ? OFFSET ?");

        let mut sql_query = sqlx::query_as::<_, Artist>(&query);

        // Bind search query with wildcards
        if let Some(text) = &search_text {
            for _ in 0..6 {
                // name, english_name, category, nationality, bio, style
                sql_query = sql_query.bind(text.contains());
            }
            for value in &label_values {
                sql_query = sql_query.bind(*value);
            }
        }

        // Bind tier filter
        if let Some(t) = tier {
            sql_query = sql_query.bind(t);
        }

        // Bind category filter
        if let Some(filter) = category {
            for value in filter.values() {
                sql_query = sql_query.bind(*value);
            }
        }

        if let Some((_, relevance_binds)) = relevance {
            for value in relevance_binds {
                sql_query = sql_query.bind(value);
            }
        }

        // Bind pagination
        sql_query = sql_query.bind(limit).bind(offset);

        let mut artists = sql_query.fetch_all(pool).await?;
        Self::attach_nationalities(pool, &mut artists).await?;
        Ok(artists)
    }

    /// 아티스트 이름으로 검색 (한국어 이름 또는 영어 이름)
    /// cast 필드에서 추출한 이름으로 매칭할 때 사용
    pub async fn find_by_name(pool: &DbPool, name: &str) -> Result<Option<Artist>, Error> {
        let artist = sqlx::query_as::<_, Artist>(
            "SELECT * FROM v_artists_full
             WHERE name = ? OR english_name = ?
             LIMIT 1",
        )
        .bind(name)
        .bind(name)
        .fetch_optional(pool)
        .await?;
        Self::with_nationalities(pool, artist).await
    }
}
