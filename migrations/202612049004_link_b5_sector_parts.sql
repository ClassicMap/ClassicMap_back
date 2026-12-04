-- 베토벤 5번(#75) 전체 연주 시범: 기존 비교 구간 둘을 최상위 악장에 잇고,
-- 4악장 정명훈 띠의 시작을 첫 화음으로 옮긴다.
--
-- 새 악장 구간(2악장 두 주제·3악장 스케르초)은 후보 적재기가 악장 MusicBrainz 작품으로
-- 해소해 처음부터 piece_part_id 를 채운다. 여기서는 이미 있는 구간만 다룬다.
--
-- 구간 40 4악장 개선 주제 · 정명훈 (performance 96, NWWbA5H5pEs) 1367~1431초 → 1375.3~1431초
--   띠가 4악장 첫 C장조 화음(1375.8초)보다 8.8초 앞, 3악장 끝 다리(팀파니 G 페달·크레셴도)에서
--   시작했다. 세 근거가 같은 자리를 가리킨다.
--     - 0.1초 크로마의 C장조−G7 점수가 +로 뒤집히는 곳: 클라이버 1351.6 · 틸레만 1510.3 · 정명훈 1375.8
--       (다른 둘의 띠는 그보다 0.6초·0.3초 앞에서 시작한다)
--     - 같은 자리에서 onset 과 저역(트롬본·콘트라바순이 처음 들어옴)이 함께 뛴다
--     - 전곡 chain 지도가 클라이버 1351.5초를 정명훈 1375.9초로 옮긴다
--   세 쌍 정렬 비용 0.0574/0.0562 → 0.0526/0.0500 으로 내려간다.
--   새 시작으로 저장 키와 공개 주소(?start=)가 바뀐다. 클립은 이 마이그레이션 뒤에
--   load_clip_assets 로 등록하고 발행한다(옛 자산 35 는 그때 retire 된다).
--
-- 구간 41(1악장 운명 동기)은 1악장(40501), 구간 40 은 4악장(40504)에 잇는다.
-- 근거는 seed_pipeline/curation/fullperf-2026-12-04-75/review-report.md.
--
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performances
SET start_ms = 1375300
WHERE id = 96 AND sector_id = 40 AND performance_source_id = 57
  AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1367000 AND end_ms = 1431000;

UPDATE performance_candidates
SET proposed_start_ms = 1375300
WHERE id = 53 AND sector_id = 40 AND performance_source_id = 57
  AND proposed_start_ms = 1367000 AND proposed_end_ms = 1431000;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40501 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 41 AND sector.piece_id = 75
  AND sector.sector_key = 'mv1-fate'
  AND sector.piece_part_id IS NULL;

UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40504 AND part.piece_id = sector.piece_id AND part.parent_part_id IS NULL
SET sector.piece_part_id = part.id
WHERE sector.id = 40 AND sector.piece_id = 75
  AND sector.sector_key = 'mv4-triumph'
  AND sector.piece_part_id IS NULL;
