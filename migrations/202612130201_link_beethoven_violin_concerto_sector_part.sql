-- 베토벤 바이올린 협주곡 D장조 Op. 61(작품 81) 전곡 시범.
--
-- 시드 구간 134(mv1-opening, 「1악장 Allegro ma non troppo 도입」)를 악장 40495(I. Allegro ma non troppo)에 잇는다.
-- 구간 이름과 운영 원본 세 개(23~27분짜리 1악장 영상)가 모두 1악장이고, 새 전곡 원본의 1악장 경계
-- (seed_pipeline/curation/fullperf-2026-12-13-81/segments.pending.jsonl) 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40495 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 134 AND sector.piece_id = 81
  AND sector.sector_key = 'mv1-opening'
  AND sector.piece_part_id IS NULL;
