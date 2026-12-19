-- 연주자 두 번째 국적: 위키데이터 P27 에 현대 국가로 있고, 위키백과 문서(en 또는 ko)가
-- 국적·시민권·귀화로 적은 나라만 넣는다(source 'wikidata+wikipedia', evidence_url 은 문서 고정 판).
-- 연주자의 지금 nationality 값이 판정 때와 같고 같은 나라 줄이 없을 때만 넣는다(다시 돌려도 0줄).
-- 대표 국적(display_order 0, 202612190009)이 있는 연주자에게만 넣는다.
-- 판정·인용: seed_pipeline/curation/award-nation-2026-12-19/decisions/second_nationality.jsonl
-- 연주자 29명, 32줄.

INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388440190'
FROM artists a WHERE a.id = 201 AND a.nationality <=> '중국/미국' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IL', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=40953854'
FROM artists a WHERE a.id = 203 AND a.nationality <=> '미국' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'IL');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'CH', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1384756204'
FROM artists a WHERE a.id = 204 AND a.nationality <=> '아르헨티나' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'CH');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'ES', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1389060762'
FROM artists a WHERE a.id = 205 AND a.nationality <=> '러시아' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'ES');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IL', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1383646725'
FROM artists a WHERE a.id = 206 AND a.nationality <=> '러시아/이스라엘' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'IL');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'GB', 2, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1383646725'
FROM artists a WHERE a.id = 206 AND a.nationality <=> '러시아/이스라엘' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'GB');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'HU', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=39625139'
FROM artists a WHERE a.id = 208 AND a.nationality <=> '영국/헝가리' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'HU');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IL', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1381372610'
FROM artists a WHERE a.id = 216 AND a.nationality <=> '라트비아/이스라엘' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'IL');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'DE', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=42555019'
FROM artists a WHERE a.id = 249 AND a.nationality <=> 'Russia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'DE');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'GB', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1385927233'
FROM artists a WHERE a.id = 252 AND a.nationality <=> 'Romania' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'GB');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'AU', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1390042356'
FROM artists a WHERE a.id = 261 AND a.nationality <=> 'UK' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'AU');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'DE', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1383406454'
FROM artists a WHERE a.id = 270 AND a.nationality <=> 'UK' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'DE');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IE', 2, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1383406454'
FROM artists a WHERE a.id = 270 AND a.nationality <=> 'UK' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'IE');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'RU', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388504165'
FROM artists a WHERE a.id = 288 AND a.nationality <=> 'LV' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'RU');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'AT', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=41536744'
FROM artists a WHERE a.id = 291 AND a.nationality <=> 'Russia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'AT');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'AT', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388042389'
FROM artists a WHERE a.id = 300 AND a.nationality <=> 'Germany' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'AT');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1391600299'
FROM artists a WHERE a.id = 367 AND a.nationality <=> '우크라이나' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=40949712'
FROM artists a WHERE a.id = 368 AND a.nationality <=> '폴란드' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'FR', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=41363413'
FROM artists a WHERE a.id = 564 AND a.nationality <=> 'Georgia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'FR');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=40612883'
FROM artists a WHERE a.id = 567 AND a.nationality <=> 'Ukraine' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388716009'
FROM artists a WHERE a.id = 583 AND a.nationality <=> 'Estonia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'RU', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1385727355'
FROM artists a WHERE a.id = 615 AND a.nationality <=> 'Greece' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'RU');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'ES', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1392215163'
FROM artists a WHERE a.id = 632 AND a.nationality <=> 'Argentina' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'ES');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IL', 2, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1392215163'
FROM artists a WHERE a.id = 632 AND a.nationality <=> 'Argentina' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'IL');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'AT', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1389105190'
FROM artists a WHERE a.id = 668 AND a.nationality <=> 'Romania' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'AT');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IT', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1387167417'
FROM artists a WHERE a.id = 676 AND a.nationality <=> 'France' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'IT');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=40951871'
FROM artists a WHERE a.id = 752 AND a.nationality <=> 'Hungary' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'SE', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1378531785'
FROM artists a WHERE a.id = 753 AND a.nationality <=> 'United States' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'SE');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388516525'
FROM artists a WHERE a.id = 817 AND a.nationality <=> 'Estonia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'DE', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1377485687'
FROM artists a WHERE a.id = 824 AND a.nationality <=> 'Latvia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'DE');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'GB', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=41230157'
FROM artists a WHERE a.id = 862 AND a.nationality <=> 'United States' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'GB');
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'GB', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1379513973'
FROM artists a WHERE a.id = 913 AND a.nationality <=> 'Russia' AND EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = a.id AND z.display_order = 0) AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'GB');
