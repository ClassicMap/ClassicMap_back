-- 연주자 대표 국적 바로잡기: 위키데이터 P27 과 위키백과 문서(en 또는 ko) 첫 문장·정보 상자가
-- 같은 나라를 가리키면 그 나라를 대표(display_order 0)로 한다(2026-12-19 리드 지시).
-- 지금 대표 나라가 두 근거 어디에도 없으면 그 줄을 빼고, 한쪽에라도 있으면 뒤로 보낸다.
-- nationality 칸도 #210·202612190012 와 같은 영어 국가명으로 맞춘다.
-- 연주자마다 모든 문장이 「id 와 지금 nationality 값이 판정 때와 같을 때」만 바꾸고,
-- nationality 칸은 그 사람의 맨 마지막 문장에서 바꾼다(다시 돌려도 0줄).
-- 판정·인용: seed_pipeline/curation/composer-nation-2026-12-19/decisions/artist_primary.jsonl
-- 연주자 11명.

-- 191 강주미: nationality South Korea → Germany, 국적 KR → DE,KR
--   DE: P27 독일, ko 첫 문장 「한국계 독일의」
--     https://ko.wikipedia.org/w/index.php?oldid=42976435 「클라라 주미 강(1987년 ~ , 한국 )은 한국계 독일의 바이올린 연주자이다.」
--   KR: P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1391363564 「Clara-Jumi Kang (; born 10 June 1987) is a South Korean and German classical violinist.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'DE', 0, 'wikidata+wikipedia', 'https://ko.wikipedia.org/w/index.php?oldid=42976435'
FROM artists a WHERE a.id = 191 AND a.nationality <=> 'South Korea' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'DE');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 191 AND country_code = 'KR' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 191 AND a.nationality <=> 'South Korea');
UPDATE artists SET nationality = 'Germany'
WHERE id = 191 AND nationality <=> 'South Korea';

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

-- 213 레이 첸: nationality 대만/호주 → Australia, 국적 TW → AU,TW
--   AU: P27 오스트레일리아, en 첫 문장 「Taiwanese-Australian」(ko 문서 없음)
--     https://en.wikipedia.org/w/index.php?oldid=1388086731 「Ray Chen (; born 6 March 1989) is a Taiwanese-Australian violinist and YouTuber.」
--   TW: P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1388086731 「Ray Chen (; born 6 March 1989) is a Taiwanese-Australian violinist and YouTuber.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'AU', 0, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1388086731'
FROM artists a WHERE a.id = 213 AND a.nationality <=> '대만/호주' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'AU');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 213 AND country_code = 'TW' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 213 AND a.nationality <=> '대만/호주');
UPDATE artists SET nationality = 'Australia'
WHERE id = 213 AND nationality <=> '대만/호주';

-- 249 이고르 레비트: nationality Russia → Germany, 국적 RU,DE → DE,RU
--   DE: P27 독일, ko 정보 상자 국적·첫 문장 「러시아 출신 독일의」
--     https://ko.wikipedia.org/w/index.php?oldid=42555019 「국적 = 독일」
--   RU: P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1386608841 「Igor Levit (; born 10 March 1987) is a Russian-German pianist who focuses on the works of Bach, Beethoven, and Liszt, and has also recorded modern pieces, inclu」
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 249 AND country_code = 'DE' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 249 AND a.nationality <=> 'Russia');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 249 AND country_code = 'RU' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 249 AND a.nationality <=> 'Russia');
UPDATE artists SET nationality = 'Germany'
WHERE id = 249 AND nationality <=> 'Russia';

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

-- 284 카미유 토마: nationality France → Belgium, 국적 FR → BE,FR
--   BE: P27 벨기에, en 첫 문장 「Franco-Belgian」(ko 문서 없음)
--     https://en.wikipedia.org/w/index.php?oldid=1365731834 「Camille Thomas (born May 1988 in Paris, France) is a Franco-Belgian cellist.」
--   FR: P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1365731834 「Camille Thomas (born May 1988 in Paris, France) is a Franco-Belgian cellist.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'BE', 0, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1365731834'
FROM artists a WHERE a.id = 284 AND a.nationality <=> 'France' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'BE');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 284 AND country_code = 'FR' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 284 AND a.nationality <=> 'France');
UPDATE artists SET nationality = 'Belgium'
WHERE id = 284 AND nationality <=> 'France';

-- 291 키릴 페트렌코: nationality Russia → Austria, 국적 RU,AT → AT,RU
--   AT: P27 오스트리아, en·ko 첫 문장
--     https://en.wikipedia.org/w/index.php?oldid=1372338513 「Kirill Garrievich Petrenko (, <small>Latin script:</small> ; born 11 February 1972) is a Russian-Austrian conductor.」
--     https://ko.wikipedia.org/w/index.php?oldid=41536744 「키릴 가리예비치 페트렌코 (러시아어: , <small>라틴 문자:</small> ; 1972년 2월 11일 ~ )는 러시아-오스트리아 국적의 지휘자이다.」
--   RU: P27 은 소련뿐(옛 국가)이고 en·ko 첫 문장에 있어 뒤로
--     https://ko.wikipedia.org/w/index.php?oldid=41536744 「키릴 가리예비치 페트렌코 (러시아어: , <small>라틴 문자:</small> ; 1972년 2월 11일 ~ )는 러시아-오스트리아 국적의 지휘자이다.」
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 291 AND country_code = 'AT' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 291 AND a.nationality <=> 'Russia');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 291 AND country_code = 'RU' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 291 AND a.nationality <=> 'Russia');
UPDATE artists SET nationality = 'Austria'
WHERE id = 291 AND nationality <=> 'Russia';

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

-- 567 발렌티나 리시차: nationality Ukraine → United States, 국적 UA,US → US,UA
--   US: P27 미국, ko 정보 상자 국적·첫 문장 「우크라이나 태생 미국의」
--     https://ko.wikipedia.org/w/index.php?oldid=40612883 「국적 = 미국」
--   UA: P27 에 없고 en 첫 문장에만 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1390830561 「Valentina Yevhenivna Lisitsa (born 1973) is a Ukrainian classical concert pianist.」
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 567 AND country_code = 'US' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 567 AND a.nationality <=> 'Ukraine');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 567 AND country_code = 'UA' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 567 AND a.nationality <=> 'Ukraine');
UPDATE artists SET nationality = 'United States'
WHERE id = 567 AND nationality <=> 'Ukraine';

-- 739 루돌프 피르쿠슈니: nationality Czechia → United States, 국적 CZ → US,CZ
--   US: P27 미국(체코슬로바키아는 옛 국가), en 첫 문장·본문 시민권(ko 문서 없음)
--     https://en.wikipedia.org/w/index.php?oldid=1390301042 「Rudolf Firkušný (; 11 February 1912 – 19 July 1994) was a Czech and American classical pianist.」
--     https://en.wikipedia.org/w/index.php?oldid=1390301042 「He escaped the Nazis in 1939, fled to Paris, later settled in New York and eventually became a U.S. citizen.」
--   CZ: P27 에 없고 en 첫 문장 꾸밈말에만 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1390301042 「Rudolf Firkušný (; 11 February 1912 – 19 July 1994) was a Czech and American classical pianist.」
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'US', 0, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1390301042'
FROM artists a WHERE a.id = 739 AND a.nationality <=> 'Czechia' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = 'US');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 739 AND country_code = 'CZ' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 739 AND a.nationality <=> 'Czechia');
UPDATE artists SET nationality = 'United States'
WHERE id = 739 AND nationality <=> 'Czechia';

-- 862 레오폴드 스토코프스키: nationality United States → United Kingdom, 국적 US,GB → GB,US
--   GB: P27 영국, en 첫 문장·ko 정보 상자 국적
--     https://en.wikipedia.org/w/index.php?oldid=1391351339 「Leopold Anthony Stokowski ( ,  ; 18 April 1882 – 13 September 1977) was a British conductor.」
--     https://ko.wikipedia.org/w/index.php?oldid=41230157 「국적 = 영국」
--   US: P27 에 없고 en 「미국으로 귀화한 사람」 분류에 있어 뒤로
--     https://en.wikipedia.org/w/index.php?oldid=1391351339 「Category:Naturalized citizens of the United States」
UPDATE artist_nationalities SET display_order = 0
WHERE artist_id = 862 AND country_code = 'GB' AND display_order = 1 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 862 AND a.nationality <=> 'United States');
UPDATE artist_nationalities SET display_order = 1
WHERE artist_id = 862 AND country_code = 'US' AND display_order = 0 AND EXISTS (SELECT 1 FROM artists a WHERE a.id = 862 AND a.nationality <=> 'United States');
UPDATE artists SET nationality = 'United Kingdom'
WHERE id = 862 AND nationality <=> 'United States';
