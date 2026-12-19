//! 연주자·작곡가 `nationality` 칸(영어·한국어 표기 섞임) → ISO 3166-1 alpha-2 대응표.
//!
//! migration 202612190009(연주자 국적 1단계)와 202612190014(작곡가 국적 1단계)의 값을 합친 표다.
//! 두 표에 같은 값이 있으면 코드도 같다. 관리자 POST·PUT /artists·/composers 가 nationality 를
//! 바꿀 때 이 표로 대표 국적 줄(display_order 0)을 맞춘다.
//! 표를 바꾸면 migration 과 어긋나므로 아래 테스트가 둘을 맞대어 본다. 새 값은 더하기만 한다.
//! 자료: seed_pipeline/curation/award-nation-2026-12-19/nationality_map.json(연주자),
//!       seed_pipeline/curation/composer-nation-2026-12-19/nationality_map.json(작곡가)

use crate::db::DbPool;
use crate::logger::Logger;
use sqlx::{Error, MySql, Transaction};
use std::collections::HashMap;

/// (nationality 값, 나라 코드). 빗금 값(「중국/미국」)은 앞 나라 코드, 괄호 값(「독일 (본)」)은
/// 괄호 앞 현대 국가 코드다.
pub const NATIONALITY_CODES: &[(&str, &str)] = &[
    ("Argentina", "AR"),
    ("Armenia", "AM"),
    ("Australia", "AU"),
    ("Austria", "AT"),
    ("Belgium", "BE"),
    ("Bulgaria", "BG"),
    ("Canada", "CA"),
    ("China", "CN"),
    ("Colombia", "CO"),
    ("Czech Republic", "CZ"),
    ("Czechia", "CZ"),
    ("Estonia", "EE"),
    ("Finland", "FI"),
    ("France", "FR"),
    ("Georgia", "GE"),
    ("Germany", "DE"),
    ("Greece", "GR"),
    ("Hong Kong", "HK"),
    ("Hungary", "HU"),
    ("IS", "IS"),
    ("India", "IN"),
    ("Ireland", "IE"),
    ("Israel", "IL"),
    ("Italy", "IT"),
    ("Japan", "JP"),
    ("LV", "LV"),
    ("Latvia", "LV"),
    ("Mexico", "MX"),
    ("Netherlands", "NL"),
    ("New Zealand", "NZ"),
    ("Norway", "NO"),
    ("PE", "PE"),
    ("Poland", "PL"),
    ("Romania", "RO"),
    ("Russia", "RU"),
    ("Scotland", "GB"),
    ("Serbia", "RS"),
    ("Singapore", "SG"),
    ("Slovakia", "SK"),
    ("South Africa", "ZA"),
    ("South Korea", "KR"),
    ("Spain", "ES"),
    ("Sweden", "SE"),
    ("Switzerland", "CH"),
    ("Turkey", "TR"),
    ("UK", "GB"),
    ("USA", "US"),
    ("Ukraine", "UA"),
    ("United Kingdom", "GB"),
    ("United States", "US"),
    ("과테말라", "GT"),
    ("그리스", "GR"),
    ("남아프리카 공화국", "ZA"),
    ("네덜란드", "NL"),
    ("네덜란드 왕국", "NL"),
    ("네팔", "NP"),
    ("노르웨이", "NO"),
    ("대만/호주", "TW"),
    ("대한민국", "KR"),
    ("덴마크", "DK"),
    ("덴마크 왕국", "DK"),
    ("독일", "DE"),
    ("독일 (바이에른)", "DE"),
    ("독일 (본)", "DE"),
    ("독일 (아우크스부르크)", "DE"),
    ("독일/프랑스", "DE"),
    ("라트비아/이스라엘", "LV"),
    ("러시아", "RU"),
    ("러시아 (소련)", "RU"),
    ("러시아/미국", "RU"),
    ("러시아/이스라엘", "RU"),
    ("루마니아", "RO"),
    ("멕시코", "MX"),
    ("미국", "US"),
    ("베네수엘라", "VE"),
    ("벨기에", "BE"),
    ("벨기에/프랑스", "BE"),
    ("불가리아", "BG"),
    ("브라질", "BR"),
    ("스웨덴", "SE"),
    ("스위스", "CH"),
    ("스페인", "ES"),
    ("아르메니아", "AM"),
    ("아르메니아 (소련)", "AM"),
    ("아르헨티나", "AR"),
    ("아이슬란드", "IS"),
    ("아일랜드", "IE"),
    ("에콰도르", "EC"),
    ("영국", "GB"),
    ("영국 (잉글랜드)", "GB"),
    ("영국/독일", "GB"),
    ("영국/헝가리", "GB"),
    ("오스트레일리아", "AU"),
    ("오스트리아", "AT"),
    ("오스트리아 (보헤미아)", "AT"),
    ("오스트리아 (잘츠부르크)", "AT"),
    ("오스트리아/미국", "AT"),
    ("우크라이나", "UA"),
    ("이란", "IR"),
    ("이스라엘", "IL"),
    ("이스라엘/러시아", "IL"),
    ("이탈리아", "IT"),
    ("이탈리아 (베네치아)", "IT"),
    ("일본", "JP"),
    ("중국", "CN"),
    ("중국/미국", "CN"),
    ("중화민국", "TW"),
    ("중화인민공화국", "CN"),
    ("체코", "CZ"),
    ("체코 (보헤미아)", "CZ"),
    ("칠레", "CL"),
    ("캐나다", "CA"),
    ("콜롬비아", "CO"),
    ("쿠바", "CU"),
    ("크로아티아", "HR"),
    ("튀르키예", "TR"),
    ("파키스탄", "PK"),
    ("페루", "PE"),
    ("포르투갈", "PT"),
    ("폴란드", "PL"),
    ("프랑스", "FR"),
    ("프랑스/미국", "FR"),
    ("핀란드", "FI"),
    ("한국", "KR"),
    ("한국/독일", "KR"),
    ("한국/미국", "KR"),
    ("헝가리", "HU"),
    ("헝가리/오스트리아", "HU"),
];

/// 옮기지 않는 값(나라가 아니거나 옛 국가).
pub const UNMAPPED_NATIONALITIES: &[&str] =
    &["International", "소련", "유고슬라비아", "체코슬로바키아"];

/// nationality 값을 나라 코드로 바꾼다. 앞뒤 공백을 떼고, 로마자는 대소문자를 가리지 않는다
/// (migration 은 utf8mb4_unicode_ci 로 맞댄다). 표에 없으면 None.
pub fn nationality_code(value: &str) -> Option<&'static str> {
    let value = value.trim();
    NATIONALITY_CODES
        .iter()
        .find(|(name, _)| name.eq_ignore_ascii_case(value))
        .map(|(_, code)| *code)
}

/// 국적 줄을 가진 쪽. 표 이름과 열 이름이 다를 뿐 꼴(display_order 0 이 대표 국적)은 같다.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum NationalityOwner {
    /// `artist_nationalities`(202612190008)
    Artist,
    /// `composer_nationalities`(202612190013)
    Composer,
}

impl NationalityOwner {
    fn table(self) -> &'static str {
        match self {
            Self::Artist => "artist_nationalities",
            Self::Composer => "composer_nationalities",
        }
    }

    fn key(self) -> &'static str {
        match self {
            Self::Artist => "artist_id",
            Self::Composer => "composer_id",
        }
    }

    fn label(self) -> &'static str {
        match self {
            Self::Artist => "artist",
            Self::Composer => "composer",
        }
    }
}

/// 국적 코드를 한 번의 질의로 읽는다(대표 국적 먼저). 줄이 없는 id 는 맵에 없다.
pub async fn nationalities_by_id(
    pool: &DbPool,
    owner: NationalityOwner,
    ids: &[i32],
) -> Result<HashMap<i32, Vec<String>>, Error> {
    let mut codes: HashMap<i32, Vec<String>> = HashMap::new();
    if ids.is_empty() {
        return Ok(codes);
    }
    let query = format!(
        // country_code 는 ascii_bin 이라 그대로 읽으면 BINARY 로 온다
        "SELECT {key}, CAST(country_code AS CHAR CHARACTER SET utf8mb4) FROM {table}
         WHERE {key} IN ({marks})
         ORDER BY {key}, display_order, country_code",
        key = owner.key(),
        table = owner.table(),
        marks = vec!["?"; ids.len()].join(", ")
    );
    let mut rows = sqlx::query_as::<_, (i32, String)>(&query);
    for id in ids {
        rows = rows.bind(id);
    }
    for (id, code) in rows.fetch_all(pool).await? {
        codes.entry(id).or_default().push(code);
    }
    Ok(codes)
}

/// 관리자가 넣은 nationality 값을 대응표로 나라 코드로 바꿔 대표 국적 줄(display_order 0)을
/// 바꿔 넣는다(source 'admin'). 대표 국적이 이미 그 나라면 그대로 둔다.
/// 그 나라가 두 번째 국적으로 있었으면 그 줄을 지우고 대표 줄로 넣는다(같은 나라 줄은 하나).
/// 대응표에 없는 값이면 표는 그대로 두고 경고만 남긴다.
pub async fn set_primary_nationality(
    tx: &mut Transaction<'_, MySql>,
    owner: NationalityOwner,
    id: i32,
    value: &str,
) -> Result<(), Error> {
    let Some(code) = nationality_code(value) else {
        if !value.trim().is_empty() {
            Logger::warn(
                &owner.label().to_uppercase(),
                &format!(
                    "nationality '{value}' has no ISO code mapping; {} left unchanged ({} {id})",
                    owner.table(),
                    owner.label()
                ),
            );
        }
        return Ok(());
    };
    let (table, key) = (owner.table(), owner.key());
    let primary: Option<String> = sqlx::query_scalar(&format!(
        "SELECT CAST(country_code AS CHAR CHARACTER SET utf8mb4) FROM {table}
         WHERE {key} = ? AND display_order = 0"
    ))
    .bind(id)
    .fetch_optional(&mut **tx)
    .await?;
    if primary.as_deref() == Some(code) {
        return Ok(());
    }
    sqlx::query(&format!(
        "DELETE FROM {table} WHERE {key} = ? AND (display_order = 0 OR country_code = ?)"
    ))
    .bind(id)
    .bind(code)
    .execute(&mut **tx)
    .await?;
    sqlx::query(&format!(
        "INSERT INTO {table} ({key}, country_code, display_order, source) VALUES (?, ?, 0, 'admin')"
    ))
    .bind(id)
    .bind(code)
    .execute(&mut **tx)
    .await?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    const ARTIST_MIGRATION: &str =
        include_str!("../migrations/202612190009_fill_artist_nationalities_from_legacy.sql");
    const COMPOSER_MIGRATION: &str =
        include_str!("../migrations/202612190014_fill_composer_nationalities_from_legacy.sql");
    const ARTIST_MAP: &str =
        include_str!("../seed_pipeline/curation/award-nation-2026-12-19/nationality_map.json");
    const COMPOSER_MAP: &str =
        include_str!("../seed_pipeline/curation/composer-nation-2026-12-19/nationality_map.json");

    fn migration_pairs(sql: &str) -> BTreeMap<String, String> {
        sql.lines()
            .filter_map(|line| {
                let rest = line.trim().trim_start_matches("UNION ALL ");
                let rest = rest.strip_prefix("SELECT '")?;
                let (value, rest) = rest.split_once("' AS value, '")?;
                let (code, _) = rest.split_once("' AS code")?;
                Some((value.to_string(), code.to_string()))
            })
            .collect()
    }

    fn map_pairs(json: &str) -> (BTreeMap<String, String>, Vec<String>) {
        let curation: serde_json::Value = serde_json::from_str(json).expect("대응표 JSON");
        let map = curation["map"]
            .as_object()
            .expect("map")
            .iter()
            .map(|(k, v)| (k.clone(), v.as_str().expect("코드").to_string()))
            .collect();
        let skip = curation["skip"]
            .as_object()
            .expect("skip")
            .keys()
            .cloned()
            .collect();
        (map, skip)
    }

    fn table_pairs() -> BTreeMap<String, String> {
        NATIONALITY_CODES
            .iter()
            .map(|(name, code)| (name.to_string(), code.to_string()))
            .collect()
    }

    fn assert_subset(
        part: &BTreeMap<String, String>,
        table: &BTreeMap<String, String>,
        what: &str,
    ) {
        for (value, code) in part {
            assert_eq!(table.get(value), Some(code), "{what}: {value}");
        }
    }

    #[test]
    fn table_is_union_of_both_migrations() {
        let table = table_pairs();
        assert_eq!(
            NATIONALITY_CODES.len(),
            table.len(),
            "표에 같은 값이 두 번 있음"
        );
        let artists = migration_pairs(ARTIST_MIGRATION);
        let composers = migration_pairs(COMPOSER_MIGRATION);
        assert_eq!(artists.len(), 98);
        assert_eq!(composers.len(), 63);
        assert_subset(&artists, &table, "연주자 migration");
        assert_subset(&composers, &table, "작곡가 migration");
        let mut union = artists.clone();
        union.extend(composers.clone());
        assert_eq!(table, union, "표에 migration 에 없는 값이 있음");
        for (value, code) in &composers {
            if let Some(other) = artists.get(value) {
                assert_eq!(other, code, "같은 값에 다른 코드: {value}");
            }
        }
    }

    #[test]
    fn migrations_match_curation_maps() {
        let (artist_map, artist_skip) = map_pairs(ARTIST_MAP);
        let (composer_map, composer_skip) = map_pairs(COMPOSER_MAP);
        assert_eq!(migration_pairs(ARTIST_MIGRATION), artist_map);
        assert_eq!(migration_pairs(COMPOSER_MIGRATION), composer_map);
        let mut skip: Vec<String> = artist_skip.into_iter().chain(composer_skip).collect();
        skip.sort_unstable();
        skip.dedup();
        let mut unmapped: Vec<String> = UNMAPPED_NATIONALITIES
            .iter()
            .map(|v| v.to_string())
            .collect();
        unmapped.sort_unstable();
        assert_eq!(unmapped, skip);
    }

    #[test]
    fn codes_are_two_uppercase_letters() {
        assert!(NATIONALITY_CODES
            .iter()
            .all(|(_, code)| code.len() == 2 && code.bytes().all(|b| b.is_ascii_uppercase())));
    }

    #[test]
    fn maps_admin_input_like_migration() {
        assert_eq!(nationality_code("대한민국"), Some("KR"));
        assert_eq!(nationality_code("한국"), Some("KR"));
        assert_eq!(nationality_code(" South Korea "), Some("KR"));
        assert_eq!(nationality_code("united states"), Some("US"));
        assert_eq!(nationality_code("중국/미국"), Some("CN"));
        assert_eq!(nationality_code("러시아/미국"), Some("RU"));
        assert_eq!(nationality_code("독일 (본)"), Some("DE"));
        assert_eq!(nationality_code("체코 (보헤미아)"), Some("CZ"));
        assert_eq!(nationality_code("덴마크 왕국"), Some("DK"));
        assert_eq!(nationality_code("Scotland"), Some("GB"));
        assert_eq!(nationality_code("소련"), None);
        assert_eq!(nationality_code("체코슬로바키아"), None);
        assert_eq!(nationality_code("International"), None);
        assert_eq!(nationality_code(""), None);
        assert!(UNMAPPED_NATIONALITIES
            .iter()
            .all(|value| nationality_code(value).is_none()));
    }
}
