-- 베토벤 교향곡 7번(작품 438) 전곡 시범.
--
-- 시드 구간 131(mv2-allegretto, 「2악장 Allegretto 도입 (오스티나토 주제)」)을 악장 40572(II. Allegretto)에 잇는다.
-- 구간 이름과 운영 원본 세 개(2악장만 담은 영상)가 모두 2악장이고, 새 전곡 원본의 2악장 경계
-- (seed_pipeline/curation/fullperf-2026-12-12-438/segments.pending.jsonl) 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40572 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 131 AND sector.piece_id = 438
  AND sector.sector_key = 'mv2-allegretto'
  AND sector.piece_part_id IS NULL;
