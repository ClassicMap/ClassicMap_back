-- 202612190002 로 엔티티에 이은 연주자 8명의 수상을
-- #208 과 같은 범위·원칙으로 모아 넣는다.
-- 위키백과 수상자 목록의 문서 링크→위키데이터 QID→artists 로만 이었다
-- (이름만으로 잇지 않음).
-- 운영 2,368줄과 같은 연주자·상·해·부문 줄은 넣지 않는다.
-- 기존 줄은 지우거나 고치지 않는다.
-- 넣기 6줄. 근거·후보는
-- seed_pipeline/curation/award-qid-fill-2026-12-19/ 에 있다.

INSERT INTO artist_awards (artist_id, year, award_name, award_name_en, award_type, organization, category, ranking, source, display_order, notes, evidence_url, verified_at)
SELECT a.id, '2019', '대원음악상', 'Daewon Music Award', 'Industry Award', '대원문화재단', '신인상', 'Winner', 'Wikipedia list', 500, NULL, 'https://ko.wikipedia.org/w/index.php?oldid=40380296', '2026-12-19'
FROM artists a WHERE a.id = 192 AND NOT EXISTS (SELECT 1 FROM artist_awards x WHERE x.artist_id = 192 AND x.award_name = '대원음악상' AND x.year <=> '2019' AND x.category <=> '신인상');
INSERT INTO artist_awards (artist_id, year, award_name, award_name_en, award_type, organization, category, ranking, source, display_order, notes, evidence_url, verified_at)
SELECT a.id, '2014', '예후디 메뉴인 국제 바이올린 콩쿠르', 'Yehudi Menuhin International Violin Competition', 'Competition', 'Menuhin Competition', 'Violin (Senior)', '2nd Prize', 'Wikipedia list', 130, NULL, 'https://en.wikipedia.org/w/index.php?oldid=1356412218', '2026-12-19'
FROM artists a WHERE a.id = 192 AND NOT EXISTS (SELECT 1 FROM artist_awards x WHERE x.artist_id = 192 AND x.award_name = '예후디 메뉴인 국제 바이올린 콩쿠르' AND x.year <=> '2014' AND x.category <=> 'Violin (Senior)');
INSERT INTO artist_awards (artist_id, year, award_name, award_name_en, award_type, organization, category, ranking, source, display_order, notes, evidence_url, verified_at)
SELECT a.id, '2017', '대원음악상', 'Daewon Music Award', 'Industry Award', '대원문화재단', '대상', 'Winner', 'Wikipedia list', 500, NULL, 'https://ko.wikipedia.org/w/index.php?oldid=40380296', '2026-12-19'
FROM artists a WHERE a.id = 193 AND NOT EXISTS (SELECT 1 FROM artist_awards x WHERE x.artist_id = 193 AND x.award_name = '대원음악상' AND x.year <=> '2017' AND x.category <=> '대상');
INSERT INTO artist_awards (artist_id, year, award_name, award_name_en, award_type, organization, category, ranking, source, display_order, notes, evidence_url, verified_at)
SELECT a.id, '2011', '루빈슈타인 국제 피아노 마스터 콩쿠르', 'Arthur Rubinstein International Piano Master Competition', 'Competition', 'Rubinstein International Piano Master Competition', 'Piano', '3rd Prize', 'Wikipedia list', 60, NULL, 'https://en.wikipedia.org/w/index.php?oldid=1383302152', '2026-12-19'
FROM artists a WHERE a.id = 221 AND NOT EXISTS (SELECT 1 FROM artist_awards x WHERE x.artist_id = 221 AND x.award_name = '루빈슈타인 국제 피아노 마스터 콩쿠르' AND x.year <=> '2011' AND x.category <=> 'Piano');
INSERT INTO artist_awards (artist_id, year, award_name, award_name_en, award_type, organization, category, ranking, source, display_order, notes, evidence_url, verified_at)
SELECT a.id, '2014', '에네스쿠 국제 콩쿠르', 'George Enescu International Competition', 'Competition', 'George Enescu International Competition', 'Piano', '2nd Prize', 'Wikipedia list', 160, NULL, 'https://en.wikipedia.org/w/index.php?oldid=1378875302', '2026-12-19'
FROM artists a WHERE a.id = 221 AND NOT EXISTS (SELECT 1 FROM artist_awards x WHERE x.artist_id = 221 AND x.award_name = '에네스쿠 국제 콩쿠르' AND x.year <=> '2014' AND x.category <=> 'Piano');
INSERT INTO artist_awards (artist_id, year, award_name, award_name_en, award_type, organization, category, ranking, source, display_order, notes, evidence_url, verified_at)
SELECT a.id, '2021', '클리블랜드 국제 피아노 콩쿠르', 'Cleveland International Piano Competition', 'Competition', 'Cleveland International Piano Competition', 'Piano', '1st Prize / Winner', 'Wikipedia list', 150, NULL, 'https://en.wikipedia.org/w/index.php?oldid=1386197311', '2026-12-19'
FROM artists a WHERE a.id = 230 AND NOT EXISTS (SELECT 1 FROM artist_awards x WHERE x.artist_id = 230 AND x.award_name = '클리블랜드 국제 피아노 콩쿠르' AND x.year <=> '2021' AND x.category <=> 'Piano');
