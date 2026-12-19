-- 작곡가 두 번째 국적: 위키데이터 P27 에 현대 국가로 있고, 위키백과 문서(en 또는 ko)가
-- 국적·시민권·귀화로 적은 나라만 넣는다(source 'wikidata+wikipedia', evidence_url 은 문서 고정 판).
-- 연주자(202612190011)와 같은 규칙이다. 옛 국가(그레이트브리튼 왕국·러시아 제국 등)는 넣지 않는다.
-- 작곡가의 지금 nationality 값이 판정 때와 같고, 대표 국적(display_order 0, 202612190014) 줄이 있고,
-- 같은 나라 줄이 없을 때만 넣는다(다시 돌려도 0줄).
-- 판정·인용: seed_pipeline/curation/composer-nation-2026-12-19/decisions/composer_second_nationality.jsonl
-- 작곡가 12명, 13줄.

-- 28 쇼팽 +FR: en·ko 본문 시민권(1835)
--   https://en.wikipedia.org/w/index.php?oldid=1386817911
--   「after receiving French citizenship in 1835」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'FR', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1386817911'
FROM composers c WHERE c.id = 28 AND c.nationality <=> '폴란드' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'FR');
-- 40 프랑크 +FR: en 본문 국적(1872)·「프랑스로 귀화한 사람」 분류. P27 프랑스는 끝난 해가 죽은 해(1890)
--   https://en.wikipedia.org/w/index.php?oldid=1362775913
--   「he took French nationality」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'FR', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1362775913'
FROM composers c WHERE c.id = 40 AND c.nationality <=> '벨기에/프랑스' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'FR');
-- 51 라흐마니노프 +US: en 본문 귀화(1943)
--   https://en.wikipedia.org/w/index.php?oldid=1392311100
--   「became naturalised American citizens」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1392311100'
FROM composers c WHERE c.id = 51 AND c.nationality <=> '러시아/미국' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
-- 57 오펜바흐 +FR: en 본문 시민권·ko 정보 상자 국적 프랑스
--   https://en.wikipedia.org/w/index.php?oldid=1386578923
--   「granted him French citizenship」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'FR', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1386578923'
FROM composers c WHERE c.id = 57 AND c.nationality <=> '독일/프랑스' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'FR');
-- 81 스트라빈스키 +US: en 본문 시민권(1945)·ko 「미국으로 귀화한 사람」 분류
--   https://en.wikipedia.org/w/index.php?oldid=1387761726
--   「In 1945, Stravinsky received American citizenship」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1387761726'
FROM composers c WHERE c.id = 81 AND c.nationality <=> '러시아/미국' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
-- 81 스트라빈스키 +FR: en 본문 귀화(1934)·ko 「프랑스로 귀화한 사람」 분류
--   https://en.wikipedia.org/w/index.php?oldid=1387761726
--   「Stravinsky became a naturalized French citizen」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'FR', 2, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1387761726'
FROM composers c WHERE c.id = 81 AND c.nationality <=> '러시아/미국' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'FR');
-- 82 쇤베르크 +US: en·ko 본문 시민권(1941)·ko 정보 상자 국적 「오스트리아, 미국」
--   https://en.wikipedia.org/w/index.php?oldid=1392132218
--   「In 1941, he became a U.S. citizen.」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1392132218'
FROM composers c WHERE c.id = 82 AND c.nationality <=> '오스트리아/미국' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
-- 85 버르토크 +US: en 본문 시민권(1945, ko 정보 상자는 헝가리뿐)
--   https://en.wikipedia.org/w/index.php?oldid=1391057695
--   「he became a US citizen in 1945 shortly before his death」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1391057695'
FROM composers c WHERE c.id = 85 AND c.nationality <=> '헝가리' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
-- 90 윤이상 +DE: en 본문 시민권(1971)
--   https://en.wikipedia.org/w/index.php?oldid=1383548133
--   「In 1971, he obtained German citizenship」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'DE', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1383548133'
FROM composers c WHERE c.id = 90 AND c.nationality <=> '한국/독일' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'DE');
-- 102 백남준 +US: en 본문 귀화
--   https://en.wikipedia.org/w/index.php?oldid=1388271766
--   「Paik became a naturalized American citizen」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388271766'
FROM composers c WHERE c.id = 102 AND c.nationality <=> '한국/미국' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
-- 106 힌데미트 +US: en 본문 시민권(1946)·ko 「미국으로 귀화한 사람」 분류
--   https://en.wikipedia.org/w/index.php?oldid=1390313487
--   「Hindemith became a U.S. citizen in 1946」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1390313487'
FROM composers c WHERE c.id = 106 AND c.nationality <=> '독일' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
-- 499 리게티 +AT: en 본문 시민권·ko 정보 상자 「헝가리 → 오스트리아」
--   https://en.wikipedia.org/w/index.php?oldid=1376721984
--   「He became an Austrian citizen in 1968」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'AT', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1376721984'
FROM composers c WHERE c.id = 499 AND c.nationality <=> '헝가리/오스트리아' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'AT');
-- 503 크라이슬러 +US: en 본문 귀화(1943)
--   https://en.wikipedia.org/w/index.php?oldid=1379763129
--   「becoming a naturalized citizen in 1943」
INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)
SELECT c.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1379763129'
FROM composers c WHERE c.id = 503 AND c.nationality <=> '오스트리아/미국' AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = 'US');
