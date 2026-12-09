-- 라흐마니노프 피아노 협주곡 2번(작품 225) 소스 체계 B3 시범.
--
-- 시드 구간 270(1악장 도입)·84(1악장)·85(2악장)·86(3악장)을 악장에 잇는다. 띠가 같은 악장 안에 있음을
-- 원본 파일의 악장 경계(seed_pipeline/curation/fullperf-2026-12-09-225/segments.jsonl)로 확인했다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53691 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 270 AND sector.piece_id = 225
  AND sector.sector_key = 'mv1-opening'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53691 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 84 AND sector.piece_id = 225
  AND sector.sector_key = 'mv1-excerpt'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53692 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 85 AND sector.piece_id = 225
  AND sector.sector_key = 'mv2-excerpt'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53693 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 86 AND sector.piece_id = 225
  AND sector.sector_key = 'mv3-excerpt'
  AND sector.piece_part_id IS NULL;
