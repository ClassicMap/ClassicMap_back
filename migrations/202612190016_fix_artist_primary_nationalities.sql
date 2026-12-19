-- 연주자 대표 국적 바로잡기(2026-12-19 리드 지시·결정): 지금 대표 나라가 두 근거(위키데이터 P27,
-- 위키백과 문서 en 또는 ko)어디에도 없을 때만 대표를 P27 과 문서가 함께 가리키는 나라로 바꾸고 옛 대표 줄을 뺀다.
-- 이때 nationality 칸도 #210·202612190012 와 같은 영어 국가명으로 맞춘다.
-- 지금 대표가 근거 하나에라도 있으면 그대로 두고, P27 과 문서가 함께 가리키는 나라가 없으면 뒤에 더한다.
-- 연주자마다 모든 문장이 「id 와 지금 nationality 값이 판정 때와 같을 때」만 바꾸고,
-- nationality 칸은 그 사람의 맨 마지막 문장에서 바꾼다(다시 돌려도 0줄).
-- 판정·인용: seed_pipeline/curation/composer-nation-2026-12-19/decisions/artist_primary.jsonl
-- 연주자 7명(대표 바꿈 3, 둘째 더함 4).

-- 191 강주미: nationality South Korea 그대로, 국적 KR → KR,DE
--   KR: 지금 대표. en 첫 문장이 South Korean 을 먼저 적어 그대로(12/19 리드 결정)
--     https://en.wikipedia.org/w/index.php?oldid=1391363564 「Clara-Jumi Kang (; born 10 June 1987) is a South Korean and German classical violinist.」
--   DE: P27 독일, en 첫 문장 「South Korean and German」·ko 첫 문장 「한국계 독일의」
--     https://ko.wikipedia.org/w/index.php?oldid=42976435 「클라라 주미 강(1987년 ~ , 한국 )은 한국계 독일의 바이올린 연주자이다.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'DE', 1, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=42976435'
FROM artists a WHERE a.id = 191 AND a.nationality <=> 'South Korea' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'DE');

-- 201 유자 왕: nationality 중국/미국 → United States, 국적 CN,US → US
--   US: P27 미국, en 정보 상자 시민권·ko 정보 상자 국적 미국
--     https://en.wikipedia.org/w/index.php?oldid=1388440190 「citizenship = United States」
--     https://ko.wikipedia.org/w/index.php?oldid=42379245 「국적 = 미국」
--   CN 뺌: P27 에 없고 문서는 「Chinese-born」(출생지)뿐
DELETE FROM artist_nationalities
WHERE artist_id = 201 AND country_code = 'CN' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 201 AND a.nationality <=> '중국/미국');
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 201 AND country_code = 'US' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 201 AND a.nationality <=> '중국/미국');
UPDATE artists SET nationality = 'United States'
WHERE id = 201 AND nationality <=> '중국/미국';

-- 213 레이 첸: nationality 대만/호주 그대로, 국적 TW → TW,AU
--   TW: 지금 대표. en 첫 문장 「Taiwanese-Australian」에 있어 그대로
--     https://en.wikipedia.org/w/index.php?oldid=1388086731 「Ray Chen (; born 6 March 1989) is a Taiwanese-Australian violinist and YouTuber.」
--   AU: P27 오스트레일리아, en 첫 문장(ko 문서 없음)
--     https://en.wikipedia.org/w/index.php?oldid=1388086731 「Ray Chen (; born 6 March 1989) is a Taiwanese-Australian violinist and YouTuber.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'AU', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388086731'
FROM artists a WHERE a.id = 213 AND a.nationality <=> '대만/호주' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'AU');

-- 270 다니엘 호프: nationality UK → Germany, 국적 GB,DE,IE → DE,IE
--   DE: P27 독일·아일랜드, en 본문 국적 문장(첫 문장은 「South African-born」뿐). 두 나라 중 P27·지금 순서대로 독일을 앞에
--     https://en.wikipedia.org/w/index.php?oldid=1383406454 「He holds Irish and German nationality.」
--   IE: P27 아일랜드, en 본문 국적 문장
--     https://en.wikipedia.org/w/index.php?oldid=1383406454 「He holds Irish and German nationality.」
--   GB 뺌: P27·en 문서 어디에도 영국 국적 없음(ko 문서 없음)
DELETE FROM artist_nationalities
WHERE artist_id = 270 AND country_code = 'GB' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 270 AND a.nationality <=> 'UK');
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 270 AND country_code = 'DE' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 270 AND a.nationality <=> 'UK');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 270 AND country_code = 'IE' AND display_order = 2 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 270 AND a.nationality <=> 'UK');
UPDATE artists SET nationality = 'Germany'
WHERE id = 270 AND nationality <=> 'UK';

-- 284 카미유 토마: nationality France 그대로, 국적 FR → FR,BE
--   FR: 지금 대표. en 첫 문장 「Franco-Belgian」에 있어 그대로
--     https://en.wikipedia.org/w/index.php?oldid=1365731834 「Camille Thomas (born May 1988 in Paris, France) is a Franco-Belgian cellist.」
--   BE: P27 벨기에, en 첫 문장(ko 문서 없음)
--     https://en.wikipedia.org/w/index.php?oldid=1365731834 「Camille Thomas (born May 1988 in Paris, France) is a Franco-Belgian cellist.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'BE', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1365731834'
FROM artists a WHERE a.id = 284 AND a.nationality <=> 'France' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'BE');

-- 367 블라디미르 호로비츠: nationality 우크라이나 → United States, 국적 UA,US → US
--   US: P27 미국, ko 정보 상자 국적·en 첫 문장·본문 시민권
--     https://ko.wikipedia.org/w/index.php?oldid=40688285 「국적 = 미국」
--     https://en.wikipedia.org/w/index.php?oldid=1391600299 「Vladimir Samoylovich Horowitz (November 5, 1989) was a Russian and American pianist.」
--     https://en.wikipedia.org/w/index.php?oldid=1391600299 「Horowitz settled in the U.S. in 1939 and became an American citizen in 1944.」
--   UA 뺌: P27 의 우크라이나는 deprecated, 문서는 「우크라이나 출신」(출생지)뿐
DELETE FROM artist_nationalities
WHERE artist_id = 367 AND country_code = 'UA' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 367 AND a.nationality <=> '우크라이나');
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 367 AND country_code = 'US' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 367 AND a.nationality <=> '우크라이나');
UPDATE artists SET nationality = 'United States'
WHERE id = 367 AND nationality <=> '우크라이나';

-- 739 루돌프 피르쿠슈니: nationality Czechia 그대로, 국적 CZ → CZ,US
--   CZ: 지금 대표. en 첫 문장 「Czech and American」에 있어 그대로
--     https://en.wikipedia.org/w/index.php?oldid=1390301042 「Rudolf Firkušný (; 11 February 1912 – 19 July 1994) was a Czech and American classical pianist.」
--   US: P27 미국(체코슬로바키아는 옛 국가), en 첫 문장·본문 시민권(ko 문서 없음)
--     https://en.wikipedia.org/w/index.php?oldid=1390301042 「Rudolf Firkušný (; 11 February 1912 – 19 July 1994) was a Czech and American classical pianist.」
--     https://en.wikipedia.org/w/index.php?oldid=1390301042 「He escaped the Nazis in 1939, fled to Paris, later settled in New York and eventually became a U.S. citizen.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 1, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1390301042'
FROM artists a WHERE a.id = 739 AND a.nationality <=> 'Czechia' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
