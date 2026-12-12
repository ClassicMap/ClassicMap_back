-- 브리튼 「청소년을 위한 관현악 입문」(작품 356) 전곡 모드(fullperf-2026-12-13-356).
--
-- 시드 구간 246(theme-tutti, 「퍼셀 주제 전 관현악 총주 제시」)을 악장 38500(주제)에 잇는다.
-- 운영 연주 셋(프레빈·슬래트킨·오르만디)의 띠가 모두 주제 안에 든다(원본 0~127.8초·0~117.1초·0~143.1초).
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38500 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 246 AND sector.piece_id = 356
  AND sector.sector_key = 'theme-tutti'
  AND sector.piece_part_id IS NULL;
