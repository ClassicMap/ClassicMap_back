-- 아이브스 「뉴잉글랜드의 세 장소」(작품 373) 이어 붙인 원본.
--
-- 시드 구간 250(mv1-st-gaudens, 「1곡 보스턴 공원의 세인트고든스 기념상」)을 악장 38568(1곡)에 잇는다.
-- 구간은 1곡 전체이고, 운영 원본 세 개(8~9분짜리 1곡 트랙)와 이어 붙인 원본의 1번 트랙
-- (seed_pipeline/curation/fullperf-2026-12-12-373-asm/assembled-sources.jsonl) 안에 띠가 든다.
-- 지금 값이 비어 있을 때만 바꾸므로 다시 돌려도 같다.

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38568 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 250 AND sector.piece_id = 373
  AND sector.sector_key = 'mv1-st-gaudens'
  AND sector.piece_part_id IS NULL;
