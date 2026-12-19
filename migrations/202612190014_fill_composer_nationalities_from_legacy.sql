-- 작곡가 국적 1단계: composers.nationality(한 칸, 한국어 표기)를 ISO 3166-1 alpha-2 로 옮긴다.
-- 대응표는 seed_pipeline/curation/composer-nation-2026-12-19/nationality_map.json 이고,
-- 연주자 대응표(202612190009)와 같은 값은 같은 코드다. src/nationality.rs 가 둘을 함께 쓴다.
-- 빗금 값(「러시아/미국」)은 앞 나라만 옮긴다. 뒤 나라는 2단계 판정(202612190015)을 따른다.
-- 괄호 값(「독일 (본)」「체코 (보헤미아)」「러시아 (소련)」)은 괄호 앞 현대 국가로 옮긴다.
-- 옮기지 않는 값: 소련(옛 국가(ISO 3166-1 현행 코드 없음)), 체코슬로바키아(옛 국가(ISO 3166-1 현행 코드 없음)).
-- 값 기준이라 적용 때 늘어난 작곡가도 잡힌다. 국적 줄이 이미 있는 작곡가는 건너뛴다(다시 넣어도 0줄).

INSERT INTO composer_nationalities (composer_id, country_code, display_order, source)
SELECT c.id, m.code, 0, 'legacy_nationality'
FROM composers c
JOIN (
    SELECT '과테말라' AS value, 'GT' AS code
    UNION ALL SELECT '그리스' AS value, 'GR' AS code
    UNION ALL SELECT '남아프리카 공화국' AS value, 'ZA' AS code
    UNION ALL SELECT '네덜란드 왕국' AS value, 'NL' AS code
    UNION ALL SELECT '노르웨이' AS value, 'NO' AS code
    UNION ALL SELECT '대한민국' AS value, 'KR' AS code
    UNION ALL SELECT '덴마크' AS value, 'DK' AS code
    UNION ALL SELECT '덴마크 왕국' AS value, 'DK' AS code
    UNION ALL SELECT '독일' AS value, 'DE' AS code
    UNION ALL SELECT '독일 (바이에른)' AS value, 'DE' AS code
    UNION ALL SELECT '독일 (본)' AS value, 'DE' AS code
    UNION ALL SELECT '독일 (아우크스부르크)' AS value, 'DE' AS code
    UNION ALL SELECT '독일/프랑스' AS value, 'DE' AS code
    UNION ALL SELECT '러시아' AS value, 'RU' AS code
    UNION ALL SELECT '러시아 (소련)' AS value, 'RU' AS code
    UNION ALL SELECT '러시아/미국' AS value, 'RU' AS code
    UNION ALL SELECT '루마니아' AS value, 'RO' AS code
    UNION ALL SELECT '멕시코' AS value, 'MX' AS code
    UNION ALL SELECT '미국' AS value, 'US' AS code
    UNION ALL SELECT '베네수엘라' AS value, 'VE' AS code
    UNION ALL SELECT '벨기에' AS value, 'BE' AS code
    UNION ALL SELECT '벨기에/프랑스' AS value, 'BE' AS code
    UNION ALL SELECT '불가리아' AS value, 'BG' AS code
    UNION ALL SELECT '브라질' AS value, 'BR' AS code
    UNION ALL SELECT '스웨덴' AS value, 'SE' AS code
    UNION ALL SELECT '스위스' AS value, 'CH' AS code
    UNION ALL SELECT '스페인' AS value, 'ES' AS code
    UNION ALL SELECT '아르메니아' AS value, 'AM' AS code
    UNION ALL SELECT '아르메니아 (소련)' AS value, 'AM' AS code
    UNION ALL SELECT '아르헨티나' AS value, 'AR' AS code
    UNION ALL SELECT '아이슬란드' AS value, 'IS' AS code
    UNION ALL SELECT '아일랜드' AS value, 'IE' AS code
    UNION ALL SELECT '에콰도르' AS value, 'EC' AS code
    UNION ALL SELECT '영국' AS value, 'GB' AS code
    UNION ALL SELECT '영국 (잉글랜드)' AS value, 'GB' AS code
    UNION ALL SELECT '오스트레일리아' AS value, 'AU' AS code
    UNION ALL SELECT '오스트리아' AS value, 'AT' AS code
    UNION ALL SELECT '오스트리아 (보헤미아)' AS value, 'AT' AS code
    UNION ALL SELECT '오스트리아 (잘츠부르크)' AS value, 'AT' AS code
    UNION ALL SELECT '오스트리아/미국' AS value, 'AT' AS code
    UNION ALL SELECT '이란' AS value, 'IR' AS code
    UNION ALL SELECT '이스라엘' AS value, 'IL' AS code
    UNION ALL SELECT '이탈리아' AS value, 'IT' AS code
    UNION ALL SELECT '이탈리아 (베네치아)' AS value, 'IT' AS code
    UNION ALL SELECT '일본' AS value, 'JP' AS code
    UNION ALL SELECT '중화인민공화국' AS value, 'CN' AS code
    UNION ALL SELECT '체코' AS value, 'CZ' AS code
    UNION ALL SELECT '체코 (보헤미아)' AS value, 'CZ' AS code
    UNION ALL SELECT '캐나다' AS value, 'CA' AS code
    UNION ALL SELECT '콜롬비아' AS value, 'CO' AS code
    UNION ALL SELECT '쿠바' AS value, 'CU' AS code
    UNION ALL SELECT '크로아티아' AS value, 'HR' AS code
    UNION ALL SELECT '튀르키예' AS value, 'TR' AS code
    UNION ALL SELECT '페루' AS value, 'PE' AS code
    UNION ALL SELECT '포르투갈' AS value, 'PT' AS code
    UNION ALL SELECT '폴란드' AS value, 'PL' AS code
    UNION ALL SELECT '프랑스' AS value, 'FR' AS code
    UNION ALL SELECT '핀란드' AS value, 'FI' AS code
    UNION ALL SELECT '한국' AS value, 'KR' AS code
    UNION ALL SELECT '한국/독일' AS value, 'KR' AS code
    UNION ALL SELECT '한국/미국' AS value, 'KR' AS code
    UNION ALL SELECT '헝가리' AS value, 'HU' AS code
    UNION ALL SELECT '헝가리/오스트리아' AS value, 'HU' AS code
) m ON c.nationality = m.value COLLATE utf8mb4_unicode_ci
WHERE NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id);
