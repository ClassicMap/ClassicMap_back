-- 연주자 국적 1단계: artists.nationality(한 칸, 표기 섞임)를 ISO 3166-1 alpha-2 로 옮긴다.
-- 대응표는 seed_pipeline/curation/award-nation-2026-12-19/nationality_map.json 이다.
-- 빗금 값(「중국/미국」)은 앞 나라만 옮긴다. 뒤 나라는 2단계 판정(202612190011)을 따른다.
-- 옮기지 않는 값: International(나라가 아님), 소련(옛 국가(ISO 3166-1 현행 코드 없음)), 유고슬라비아(옛 국가(ISO 3166-1 현행 코드 없음)).
-- 값 기준이라 적용 때 늘어난 연주자도 잡힌다. 국적 줄이 이미 있는 연주자는 건너뛴다(다시 넣어도 0줄).

INSERT INTO artist_nationalities (artist_id, country_code, display_order, source)
SELECT a.id, m.code, 0, 'legacy_nationality'
FROM artists a
JOIN (
    SELECT 'Argentina' AS value, 'AR' AS code
    UNION ALL SELECT 'Armenia' AS value, 'AM' AS code
    UNION ALL SELECT 'Australia' AS value, 'AU' AS code
    UNION ALL SELECT 'Austria' AS value, 'AT' AS code
    UNION ALL SELECT 'Belgium' AS value, 'BE' AS code
    UNION ALL SELECT 'Bulgaria' AS value, 'BG' AS code
    UNION ALL SELECT 'Canada' AS value, 'CA' AS code
    UNION ALL SELECT 'China' AS value, 'CN' AS code
    UNION ALL SELECT 'Colombia' AS value, 'CO' AS code
    UNION ALL SELECT 'Czech Republic' AS value, 'CZ' AS code
    UNION ALL SELECT 'Czechia' AS value, 'CZ' AS code
    UNION ALL SELECT 'Estonia' AS value, 'EE' AS code
    UNION ALL SELECT 'Finland' AS value, 'FI' AS code
    UNION ALL SELECT 'France' AS value, 'FR' AS code
    UNION ALL SELECT 'Georgia' AS value, 'GE' AS code
    UNION ALL SELECT 'Germany' AS value, 'DE' AS code
    UNION ALL SELECT 'Greece' AS value, 'GR' AS code
    UNION ALL SELECT 'Hong Kong' AS value, 'HK' AS code
    UNION ALL SELECT 'Hungary' AS value, 'HU' AS code
    UNION ALL SELECT 'IS' AS value, 'IS' AS code
    UNION ALL SELECT 'India' AS value, 'IN' AS code
    UNION ALL SELECT 'Ireland' AS value, 'IE' AS code
    UNION ALL SELECT 'Israel' AS value, 'IL' AS code
    UNION ALL SELECT 'Italy' AS value, 'IT' AS code
    UNION ALL SELECT 'Japan' AS value, 'JP' AS code
    UNION ALL SELECT 'LV' AS value, 'LV' AS code
    UNION ALL SELECT 'Latvia' AS value, 'LV' AS code
    UNION ALL SELECT 'Mexico' AS value, 'MX' AS code
    UNION ALL SELECT 'Netherlands' AS value, 'NL' AS code
    UNION ALL SELECT 'New Zealand' AS value, 'NZ' AS code
    UNION ALL SELECT 'Norway' AS value, 'NO' AS code
    UNION ALL SELECT 'PE' AS value, 'PE' AS code
    UNION ALL SELECT 'Poland' AS value, 'PL' AS code
    UNION ALL SELECT 'Romania' AS value, 'RO' AS code
    UNION ALL SELECT 'Russia' AS value, 'RU' AS code
    UNION ALL SELECT 'Scotland' AS value, 'GB' AS code
    UNION ALL SELECT 'Serbia' AS value, 'RS' AS code
    UNION ALL SELECT 'Singapore' AS value, 'SG' AS code
    UNION ALL SELECT 'Slovakia' AS value, 'SK' AS code
    UNION ALL SELECT 'South Africa' AS value, 'ZA' AS code
    UNION ALL SELECT 'South Korea' AS value, 'KR' AS code
    UNION ALL SELECT 'Spain' AS value, 'ES' AS code
    UNION ALL SELECT 'Sweden' AS value, 'SE' AS code
    UNION ALL SELECT 'Switzerland' AS value, 'CH' AS code
    UNION ALL SELECT 'Turkey' AS value, 'TR' AS code
    UNION ALL SELECT 'UK' AS value, 'GB' AS code
    UNION ALL SELECT 'USA' AS value, 'US' AS code
    UNION ALL SELECT 'Ukraine' AS value, 'UA' AS code
    UNION ALL SELECT 'United Kingdom' AS value, 'GB' AS code
    UNION ALL SELECT 'United States' AS value, 'US' AS code
    UNION ALL SELECT '그리스' AS value, 'GR' AS code
    UNION ALL SELECT '네덜란드' AS value, 'NL' AS code
    UNION ALL SELECT '네덜란드 왕국' AS value, 'NL' AS code
    UNION ALL SELECT '네팔' AS value, 'NP' AS code
    UNION ALL SELECT '노르웨이' AS value, 'NO' AS code
    UNION ALL SELECT '대만/호주' AS value, 'TW' AS code
    UNION ALL SELECT '대한민국' AS value, 'KR' AS code
    UNION ALL SELECT '독일' AS value, 'DE' AS code
    UNION ALL SELECT '라트비아/이스라엘' AS value, 'LV' AS code
    UNION ALL SELECT '러시아' AS value, 'RU' AS code
    UNION ALL SELECT '러시아/이스라엘' AS value, 'RU' AS code
    UNION ALL SELECT '루마니아' AS value, 'RO' AS code
    UNION ALL SELECT '미국' AS value, 'US' AS code
    UNION ALL SELECT '베네수엘라' AS value, 'VE' AS code
    UNION ALL SELECT '벨기에' AS value, 'BE' AS code
    UNION ALL SELECT '불가리아' AS value, 'BG' AS code
    UNION ALL SELECT '브라질' AS value, 'BR' AS code
    UNION ALL SELECT '스웨덴' AS value, 'SE' AS code
    UNION ALL SELECT '스위스' AS value, 'CH' AS code
    UNION ALL SELECT '스페인' AS value, 'ES' AS code
    UNION ALL SELECT '아르헨티나' AS value, 'AR' AS code
    UNION ALL SELECT '아이슬란드' AS value, 'IS' AS code
    UNION ALL SELECT '영국' AS value, 'GB' AS code
    UNION ALL SELECT '영국/독일' AS value, 'GB' AS code
    UNION ALL SELECT '영국/헝가리' AS value, 'GB' AS code
    UNION ALL SELECT '오스트레일리아' AS value, 'AU' AS code
    UNION ALL SELECT '오스트리아' AS value, 'AT' AS code
    UNION ALL SELECT '우크라이나' AS value, 'UA' AS code
    UNION ALL SELECT '이란' AS value, 'IR' AS code
    UNION ALL SELECT '이스라엘' AS value, 'IL' AS code
    UNION ALL SELECT '이스라엘/러시아' AS value, 'IL' AS code
    UNION ALL SELECT '이탈리아' AS value, 'IT' AS code
    UNION ALL SELECT '일본' AS value, 'JP' AS code
    UNION ALL SELECT '중국' AS value, 'CN' AS code
    UNION ALL SELECT '중국/미국' AS value, 'CN' AS code
    UNION ALL SELECT '중화민국' AS value, 'TW' AS code
    UNION ALL SELECT '체코' AS value, 'CZ' AS code
    UNION ALL SELECT '칠레' AS value, 'CL' AS code
    UNION ALL SELECT '캐나다' AS value, 'CA' AS code
    UNION ALL SELECT '쿠바' AS value, 'CU' AS code
    UNION ALL SELECT '튀르키예' AS value, 'TR' AS code
    UNION ALL SELECT '파키스탄' AS value, 'PK' AS code
    UNION ALL SELECT '포르투갈' AS value, 'PT' AS code
    UNION ALL SELECT '폴란드' AS value, 'PL' AS code
    UNION ALL SELECT '프랑스' AS value, 'FR' AS code
    UNION ALL SELECT '프랑스/미국' AS value, 'FR' AS code
    UNION ALL SELECT '핀란드' AS value, 'FI' AS code
    UNION ALL SELECT '헝가리' AS value, 'HU' AS code
) m ON a.nationality = m.value COLLATE utf8mb4_unicode_ci
WHERE NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id);
