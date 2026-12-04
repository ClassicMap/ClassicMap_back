-- 라흐마니노프 피아노 협주곡 3번(작품 226)의 시드 구간 80~83 을 악장에 잇는다.
--
-- 소스 체계 B3 시범. 구간마다 세 연주의 띠가 같은 악장 안에 있음을 원본 파일의
-- 악장 경계(seed_pipeline/curation/fullperf-2026-12-05-226/segments.jsonl)로 확인했다.
-- 잠긴 수동 구간 14·17·18·19 는 건드리지 않는다.
--
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53714 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 80 AND sector.piece_id = 226
  AND sector.sector_key = 'mv1-cadenza'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53715 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 81 AND sector.piece_id = 226
  AND sector.sector_key = 'mv2-highlight'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53716 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 82 AND sector.piece_id = 226
  AND sector.sector_key = 'mv3-climax'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53716 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 83 AND sector.piece_id = 226
  AND sector.sector_key = 'mv3-opening'
  AND sector.piece_part_id IS NULL;
