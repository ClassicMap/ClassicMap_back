-- 차이콥스키 교향곡 6번 「비창」(작품 158) 전곡 시범(fullperf-2026-12-13-158).
--
-- 시드 구간 147(mv4-adagio-lamentoso, 「4악장 Adagio lamentoso 도입」)을 악장 44315(IV. 피날레.
-- Adagio lamentoso)에 잇는다. 구간 이름과 운영 원본 세 개(10~11분짜리 4악장 영상)가 모두 4악장이고,
-- 새 전곡 원본들의 4악장 원본 구간 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 44315 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 147 AND sector.piece_id = 158
  AND sector.sector_key = 'mv4-adagio-lamentoso'
  AND sector.piece_part_id IS NULL;
