-- 대표 국적이 없던 연주자(nationality = International) 가운데 위키데이터 P27 과 위키백과 문서가
-- 같은 나라인 사람의 nationality 칸을 고치고 대표 국적 줄(display_order 0)을 넣는다.
-- 202612190005(#210)의 소리타·가르시아와 같은 규칙이고, 표기도 같은 영어 국가명이다.
-- 하오 라오(231, 위키데이터 없음)·제이제이 준 리 부이(233, 위키백과 문서 없음)는 근거가 모자라 보류.
-- id 와 옛 값이 같을 때만 바꾸고, 국적 줄이 없을 때만 넣는다(다시 돌려도 0줄).
-- 판정·인용: seed_pipeline/curation/award-nation-2026-12-19/decisions/second_nationality.jsonl

-- 228 브루스 리우: nationality International → Canada
--   https://en.wikipedia.org/w/index.php?oldid=1391837422
--   「is a Canadian pianist」
UPDATE artists SET nationality = 'Canada'
WHERE id = 228 AND nationality <=> 'International';
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'CA', 0, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1391837422'
FROM artists a WHERE a.id = 228 AND a.nationality <=> 'Canada' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id);

-- 232 레오노라 아르멜리니: nationality International → Italy
--   https://en.wikipedia.org/w/index.php?oldid=1307378873
--   「is an Italian pianist」
UPDATE artists SET nationality = 'Italy'
WHERE id = 232 AND nationality <=> 'International';
INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)
SELECT a.id, 'IT', 0, 'wikidata+wikipedia', 'https://en.wikipedia.org/w/index.php?oldid=1307378873'
FROM artists a WHERE a.id = 232 AND a.nationality <=> 'Italy' AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id);
