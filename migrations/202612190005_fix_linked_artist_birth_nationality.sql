-- 위키데이터와 이은 연주자 8명(202612190002)의 생년·국적을 바로잡는다.
--
-- 위키데이터(P569 생년·P27 국적)와 위키백과 문서(en·ko) 하나 이상이
-- 같은 값일 때만 고친다.
-- 근거: seed_pipeline/curation/artist-facts-fix-2026-12-19/decisions/facts.jsonl
-- 국적은 이 8명이 이미 쓰는 영어 국가명 표기(South Korea·Russia)와 같은 꼴로 쓴다.
-- 소개 글(bio·bio_en) 속 연도는 따로 다시 쓰는 중이라 건드리지 않는다.
-- id 와 옛 값이 같을 때만 바꾸므로 다시 넣어도 바뀌는 줄이 없다.

-- 193 김대진: birth_year 1954 → 1962
--   wikidata Q9298953
--   https://ko.wikipedia.org/w/index.php?oldid=41219200
UPDATE artists SET birth_year = '1962'
WHERE id = 193 AND birth_year <=> '1954';

-- 195 대니구: birth_year 1997 → 1991
--   wikidata Q113490321
--   https://ko.wikipedia.org/w/index.php?oldid=42766301
UPDATE artists SET birth_year = '1991'
WHERE id = 195 AND birth_year <=> '1997';

-- 221 일리야 라쉬코프스키: birth_year 1985 → 1984
--   wikidata Q1659273
--   https://en.wikipedia.org/w/index.php?oldid=1383506368
UPDATE artists SET birth_year = '1984'
WHERE id = 221 AND birth_year <=> '1985';

-- 229 소리타 교헤이: nationality International → Japan
--   wikidata Q17160446
--   https://en.wikipedia.org/w/index.php?oldid=1365164652
UPDATE artists SET nationality = 'Japan'
WHERE id = 229 AND nationality <=> 'International';

-- 230 마르틴 가르시아: nationality International → Spain
--   wikidata Q108915116
--   https://en.wikipedia.org/w/index.php?oldid=1389887658
UPDATE artists SET nationality = 'Spain'
WHERE id = 230 AND nationality <=> 'International';

-- 244 이지윤: birth_year 1997 → 1992
--   wikidata Q85984134
--   https://ko.wikipedia.org/w/index.php?oldid=39567884
UPDATE artists SET birth_year = '1992'
WHERE id = 244 AND birth_year <=> '1997';

-- 313 드미트리 마슬레예프: birth_year 1987 → 1988
--   wikidata Q20635115
--   https://en.wikipedia.org/w/index.php?oldid=1350805823
UPDATE artists SET birth_year = '1988'
WHERE id = 313 AND birth_year <=> '1987';
