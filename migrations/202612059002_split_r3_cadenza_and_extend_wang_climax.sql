-- 라흐마니노프 피아노 협주곡 3번(작품 226) 소스 체계 B3 시범.
--
-- 1. 구간 80 이름에 카덴차 판을 밝힌다. 라흐마니노프는 1악장 카덴차를 두 판으로 남겼다.
--    임윤찬·유자 왕·루간스키는 나중에 쓴 가벼운 판(라흐마니노프가 자기 녹음에서 친 판)을 치고,
--    먼저 쓴 큰 판(오시아)을 치는 연주는 새 구간
--    mv1-cadenza-ossia 로 따로 모은다(후보 bundle 이 만든다). 판을 가른 근거는
--    seed_pipeline/curation/fullperf-2026-12-05-226/review-report.md, 판 이름의 출처는 score-facts.md.
-- 2. 유자 왕의 띠 230(구간 82, 3악장 클라이맥스)은 마지막 화음(2623.7초) 앞 2618초에서
--    끊겨 있었다. 다른 연주처럼 마지막 화음 울림까지(2624.5초) 늘린다. 새 길이의 클립은
--    load_clip_assets 로 등록하고 발행한다(옛 자산 142 는 그때 retire 된다).
--
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors
SET sector_name = '1악장 카덴차 — 가벼운 판',
    name_ko = '1악장 카덴차 — 가벼운 판',
    name_en = 'I. Allegro ma non tanto — cadenza (lighter version)'
WHERE id = 80 AND piece_id = 226 AND sector_key = 'mv1-cadenza'
  AND origin = 'seed' AND editor_locked = FALSE
  AND name_ko = '1악장 카덴차';

UPDATE performances
SET end_ms = 2624500
WHERE id = 230 AND sector_id = 82 AND performance_source_id = 11
  AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2317000 AND end_ms = 2618000;

UPDATE performance_candidates
SET proposed_end_ms = 2624500
WHERE id = 187 AND sector_id = 82 AND performance_source_id = 11
  AND proposed_start_ms = 2317000 AND proposed_end_ms = 2618000;
