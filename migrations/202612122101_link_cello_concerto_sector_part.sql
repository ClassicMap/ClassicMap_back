-- 드보르자크 첼로 협주곡 B단조(작품 198) 전체 연주 시범.
--
-- 시드 구간 202(mv1-allegro, 「1악장 Allegro 도입 (관현악 서주)」)를 악장 49395(I. Allegro)에 잇는다.
-- 구간 이름과 운영 원본 세 개(1악장만 담은 15분 영상)가 모두 1악장이고, 새 전체 연주 원본의 1악장 경계
-- (seed_pipeline/curation/fullperf-2026-12-12-198/segments.pending.jsonl) 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 49395 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 202 AND sector.piece_id = 198
  AND sector.sector_key = 'mv1-allegro'
  AND sector.piece_part_id IS NULL;
