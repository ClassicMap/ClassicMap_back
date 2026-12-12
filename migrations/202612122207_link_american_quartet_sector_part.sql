-- 드보르자크 현악 사중주 12번 「아메리카」(작품 200) 이어 붙인 원본.
--
-- 시드 구간 203(mv1-allegro-ma-non-troppo, 「1악장 Allegro ma non troppo 도입」)을 악장 49358(1악장)에 잇는다.
-- 구간은 1악장 첫머리이고, 운영 원본 세 개(1악장 트랙)와 이어 붙인 원본의 1번 트랙
-- (seed_pipeline/curation/fullperf-2026-12-12-200-asm/assembled-sources.jsonl) 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 49358 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 203 AND sector.piece_id = 200
  AND sector.sector_key = 'mv1-allegro-ma-non-troppo'
  AND sector.piece_part_id IS NULL;
