-- 차이콥스키 피아노 협주곡 1번(작품 159) 소스 체계 B3 시범.
--
-- 1. 시드 구간 39(1악장 도입부)·38(3악장 코다)를 악장에 잇는다. 띠가 같은 악장 안에 있음을
--    원본 파일의 악장 경계(seed_pipeline/curation/fullperf-2026-12-09-159/segments.jsonl)로 확인했다.
-- 2. 3악장 코다 띠 둘이 마지막 화음 울림 한가운데에서 끊겨 있었다. 마지막 화음 뒤까지 늘린다.
--    - 아르헤리치 띠 94: 마지막 화음이 2053.3초쯤 끝나고 박수가 이어진다. 2053 → 2054초
--    - 손열음 띠 108: 마지막 화음이 2165.3초쯤 끝나고 박수가 이어진다. 2165 → 2166초
--    새 길이의 클립은 load_clip_assets 로 등록하고 발행한다(옛 자산은 그때 retire 된다).
--
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 44074 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 39 AND sector.piece_id = 159
  AND sector.sector_key = 'mv1-opening'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 44076 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 38 AND sector.piece_id = 159
  AND sector.sector_key = 'mv3-coda'
  AND sector.piece_part_id IS NULL;

UPDATE performances
SET end_ms = 2054000
WHERE id = 94 AND sector_id = 38 AND performance_source_id = 56
  AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1981000 AND end_ms = 2053000;

UPDATE performance_candidates
SET proposed_end_ms = 2054000
WHERE id = 51 AND sector_id = 38 AND performance_source_id = 56
  AND proposed_start_ms = 1981000 AND proposed_end_ms = 2053000;

UPDATE performances
SET end_ms = 2166000
WHERE id = 108 AND sector_id = 38 AND performance_source_id = 63
  AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2088000 AND end_ms = 2165000;

UPDATE performance_candidates
SET proposed_end_ms = 2166000
WHERE id = 65 AND sector_id = 38 AND performance_source_id = 63
  AND proposed_start_ms = 2088000 AND proposed_end_ms = 2165000;
