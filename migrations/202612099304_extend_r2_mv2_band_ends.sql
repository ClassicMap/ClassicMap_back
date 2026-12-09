-- 라흐마니노프 피아노 협주곡 2번(작품 225) 구간 85(2악장 발췌) 옛 띠 둘의 끝을 늘린다.
--
-- 유자 왕 띠 239·페도로바 띠 241 은 조성진 띠 240 끝(1401초)보다 음악상 먼저 끝났다.
-- 조성진 1401초를 원본 전체 정렬 지도(chroma chain)로 옮기고 ±2초 안 악구 사이 숨에 붙였다.
--   - 유자 왕 띠 239: 1281 → 1288초(지도 1286.8초, 숨 1287.5초)
--   - 페도로바 띠 241: 1374 → 1385초(지도 1383.7초, 숨 1384.8초)
-- 새 길이의 클립은 load_clip_assets 로 등록하고 발행한다(옛 자산은 그때 retire 된다).
-- 근거: seed_pipeline/curation/fullperf-2026-12-09-225/review-report.md
--
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performances
SET end_ms = 1288000
WHERE id = 239 AND sector_id = 85 AND performance_source_id = 8
  AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1241000 AND end_ms = 1281000;

UPDATE performance_candidates
SET proposed_end_ms = 1288000
WHERE id = 196 AND sector_id = 85 AND performance_source_id = 8
  AND proposed_start_ms = 1241000 AND proposed_end_ms = 1281000;

UPDATE performances
SET end_ms = 1385000
WHERE id = 241 AND sector_id = 85 AND performance_source_id = 6
  AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1334000 AND end_ms = 1374000;

UPDATE performance_candidates
SET proposed_end_ms = 1385000
WHERE id = 198 AND sector_id = 85 AND performance_source_id = 6
  AND proposed_start_ms = 1334000 AND proposed_end_ms = 1374000;
