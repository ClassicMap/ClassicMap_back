//! 연주자 `nationality` 칸(영어·한국어 표기 섞임) → ISO 3166-1 alpha-2 대응표.
//!
//! migration 202612190009(국적 1단계)와 같은 표다. 관리자 POST·PUT /artists 가 nationality 를
//! 바꿀 때 이 표로 대표 국적 줄(artist_nationalities, display_order 0)을 맞춘다.
//! 표를 바꾸면 migration 과 어긋나므로 아래 테스트가 둘을 맞대어 본다.
//! 자료: seed_pipeline/curation/award-nation-2026-12-19/nationality_map.json

/// (nationality 값, 나라 코드). 빗금 값(「중국/미국」)은 앞 나라 코드다.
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
    ("그리스", "GR"),
    ("네덜란드", "NL"),
    ("네덜란드 왕국", "NL"),
    ("네팔", "NP"),
    ("노르웨이", "NO"),
    ("대만/호주", "TW"),
    ("대한민국", "KR"),
    ("독일", "DE"),
    ("라트비아/이스라엘", "LV"),
    ("러시아", "RU"),
    ("러시아/이스라엘", "RU"),
    ("루마니아", "RO"),
    ("미국", "US"),
    ("베네수엘라", "VE"),
    ("벨기에", "BE"),
    ("불가리아", "BG"),
    ("브라질", "BR"),
    ("스웨덴", "SE"),
    ("스위스", "CH"),
    ("스페인", "ES"),
    ("아르헨티나", "AR"),
    ("아이슬란드", "IS"),
    ("영국", "GB"),
    ("영국/독일", "GB"),
    ("영국/헝가리", "GB"),
    ("오스트레일리아", "AU"),
    ("오스트리아", "AT"),
    ("우크라이나", "UA"),
    ("이란", "IR"),
    ("이스라엘", "IL"),
    ("이스라엘/러시아", "IL"),
    ("이탈리아", "IT"),
    ("일본", "JP"),
    ("중국", "CN"),
    ("중국/미국", "CN"),
    ("중화민국", "TW"),
    ("체코", "CZ"),
    ("칠레", "CL"),
    ("캐나다", "CA"),
    ("쿠바", "CU"),
    ("튀르키예", "TR"),
    ("파키스탄", "PK"),
    ("포르투갈", "PT"),
    ("폴란드", "PL"),
    ("프랑스", "FR"),
    ("프랑스/미국", "FR"),
    ("핀란드", "FI"),
    ("헝가리", "HU"),
];

/// 옮기지 않는 값(나라가 아니거나 옛 국가).
pub const UNMAPPED_NATIONALITIES: &[&str] = &["International", "소련", "유고슬라비아"];

/// nationality 값을 나라 코드로 바꾼다. 앞뒤 공백을 떼고, 로마자는 대소문자를 가리지 않는다
/// (migration 은 utf8mb4_unicode_ci 로 맞댄다). 표에 없으면 None.
pub fn nationality_code(value: &str) -> Option<&'static str> {
    let value = value.trim();
    NATIONALITY_CODES
        .iter()
        .find(|(name, _)| name.eq_ignore_ascii_case(value))
        .map(|(_, code)| *code)
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::BTreeMap;

    const LEGACY_MIGRATION: &str =
        include_str!("../../migrations/202612190009_fill_artist_nationalities_from_legacy.sql");
    const CURATION_MAP: &str =
        include_str!("../../seed_pipeline/curation/award-nation-2026-12-19/nationality_map.json");

    fn migration_pairs() -> BTreeMap<String, String> {
        LEGACY_MIGRATION
            .lines()
            .filter_map(|line| {
                let rest = line.trim().trim_start_matches("UNION ALL ");
                let rest = rest.strip_prefix("SELECT '")?;
                let (value, rest) = rest.split_once("' AS value, '")?;
                let (code, _) = rest.split_once("' AS code")?;
                Some((value.to_string(), code.to_string()))
            })
            .collect()
    }

    fn table_pairs() -> BTreeMap<String, String> {
        NATIONALITY_CODES
            .iter()
            .map(|(name, code)| (name.to_string(), code.to_string()))
            .collect()
    }

    #[test]
    fn table_matches_legacy_migration() {
        let migration = migration_pairs();
        assert_eq!(migration.len(), 98);
        assert_eq!(table_pairs(), migration);
        assert_eq!(
            NATIONALITY_CODES.len(),
            migration.len(),
            "표에 같은 값이 두 번 있음"
        );
    }

    #[test]
    fn table_matches_curation_map() {
        let curation: serde_json::Value = serde_json::from_str(CURATION_MAP).expect("대응표 JSON");
        let map: BTreeMap<String, String> = curation["map"]
            .as_object()
            .expect("map")
            .iter()
            .map(|(k, v)| (k.clone(), v.as_str().expect("코드").to_string()))
            .collect();
        assert_eq!(table_pairs(), map);
        let skip: Vec<&str> = curation["skip"]
            .as_object()
            .expect("skip")
            .keys()
            .map(String::as_str)
            .collect();
        let mut unmapped = UNMAPPED_NATIONALITIES.to_vec();
        unmapped.sort_unstable();
        let mut skip_sorted = skip.clone();
        skip_sorted.sort_unstable();
        assert_eq!(unmapped, skip_sorted);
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
        assert_eq!(nationality_code(" South Korea "), Some("KR"));
        assert_eq!(nationality_code("united states"), Some("US"));
        assert_eq!(nationality_code("중국/미국"), Some("CN"));
        assert_eq!(nationality_code("Scotland"), Some("GB"));
        assert_eq!(nationality_code("소련"), None);
        assert_eq!(nationality_code("International"), None);
        assert_eq!(nationality_code(""), None);
        assert!(UNMAPPED_NATIONALITIES
            .iter()
            .all(|value| nationality_code(value).is_none()));
    }
}
