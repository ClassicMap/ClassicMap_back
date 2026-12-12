-- 슈베르트 즉흥곡 Op. 90(작품 121) 이어 붙인 원본 시범.
--
-- 시드 구간 113(no3-g-flat, 「3번 G♭장조 Andante」)을 악장 38287(No. 3 G♭장조)에 잇는다. 구간 이름과
-- 운영 원본 세 개(6~7분짜리 3번 한 곡)가 모두 3번이고, 이어 붙인 원본의 3번 트랙 경계
-- (seed_pipeline/curation/fullperf-2026-12-12-121/assembled-sources.jsonl) 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38287 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 113 AND sector.piece_id = 121
  AND sector.sector_key = 'no3-g-flat'
  AND sector.piece_part_id IS NULL;
