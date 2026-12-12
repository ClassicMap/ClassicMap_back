-- 끝이 잘린 전곡(whole-work) 클립 5개의 범위를 고친다. 듣기 노트 채우기(back #200)에서 보류한 구간이다.
-- 재 본 값과 까닭은 seed_pipeline/curation/recut-short-ends-2026-12-12/README.md 에 있다.
--
--   구간 45 쇼팽 「혁명」 · 조성진 (performance 126, qhYn9sirsJs) 0~129초 → 0~155초
--     끝 대목과 마지막 화음(146~151.5초)이 통째로 빠져 있었다. 화음은 153.4초에 −47dB 로 사라진다.
--   구간 48 쇼팽 「영웅」 폴로네즈 · 키신 (performance 128, 8QT7ITv9Ecs) 5~328초 → 0~387초
--     조성진·호로비츠와 화성 윤곽으로 맞추면 키신 328초는 두 연주의 359·360초다. 마지막 57초가 빠져 있었다.
--     첫 음도 0.8초에 울려 시작 5초는 도입 상행 음형 4초를 잘랐다. 원본 영상은 387.0초에서 화음이 사라지며 끝난다.
--   구간 48 · 조성진 (performance 132, d3IKMiv8AHw) 5~413초 → 2~421초
--     키신 마지막 화음(384.5초)이 조성진 420.0초다. 413초는 마지막 화음 7초 앞이다. 박수는 421.0초부터다.
--     첫 음은 2.8초라 시작 5초는 도입 2초를 잘랐다.
--   구간 48 · 호로비츠 (performance 135, p1-uOCXQ_0I) 12~412초 → 12~419초
--     키신 마지막 화음이 호로비츠 418.7초다. 박수는 418.8초부터다. 시작(첫 음 12.4초)은 맞다.
--   구간 244 아이브스 「대답 없는 질문」 · 길렌 (performance 723, lXjhwCKJw6s) 0~315초 → 0~318초
--     마지막 현 화음이 사라지는 도중(−45dB)에 끊겼다. 317.8초부터 원본이 무음이다.
--
-- 새 범위로 저장 키와 공개 주소(?start=·?end=)가 바뀐다. 클립은 이 마이그레이션 뒤 clip-assets-load Job 으로
-- 등록하고 발행한다. 옛 자산은 그때 retire 된다. 구간 48 의 target 상한이 조성진 419초를 품게 넓힌다.
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performances
SET end_ms = 155000
WHERE id = 126 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 129000;

UPDATE performance_candidates
SET proposed_end_ms = 155000
WHERE id = 83 AND sector_id = 45 AND performance_source_id = 80
  AND proposed_start_ms = 0 AND proposed_end_ms = 129000;

UPDATE performances
SET start_ms = 0, end_ms = 387000
WHERE id = 128 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 5000 AND end_ms = 328000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 387000
WHERE id = 85 AND sector_id = 48 AND performance_source_id = 82
  AND proposed_start_ms = 5000 AND proposed_end_ms = 328000;

UPDATE performances
SET start_ms = 2000, end_ms = 421000
WHERE id = 132 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 5000 AND end_ms = 413000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 421000
WHERE id = 89 AND sector_id = 48 AND performance_source_id = 86
  AND proposed_start_ms = 5000 AND proposed_end_ms = 413000;

UPDATE performances
SET end_ms = 419000
WHERE id = 135 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 12000 AND end_ms = 412000;

UPDATE performance_candidates
SET proposed_end_ms = 419000
WHERE id = 92 AND sector_id = 48 AND performance_source_id = 89
  AND proposed_start_ms = 12000 AND proposed_end_ms = 412000;

UPDATE performances
SET end_ms = 318000
WHERE id = 723 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 315000;

UPDATE performance_candidates
SET proposed_end_ms = 318000
WHERE id = 680 AND sector_id = 244 AND performance_source_id = 635
  AND proposed_start_ms = 0 AND proposed_end_ms = 315000;

UPDATE performance_sectors
SET target_max_ms = 425000
WHERE id = 48 AND sector_key = 'whole-work' AND origin = 'seed' AND editor_locked = FALSE
  AND target_max_ms = 413000;
