-- 구간 69 월광 3악장 · 리시차 (performance 193, zucBfXpCA6s) 의 끝을 2~402초 → 2~407초로 늘린다.
-- 202612036001 과 같은 까닭이다. 원본 400~401.5초 아르페지오 뒤 402.5·403.5~404.5초에 마지막 화음 둘이 있고
-- 406초에 사라지는데, 클립이 402초에서 −10~−13dB 로 끊겨 있었다. 원본 영상은 406.97초라 새 클립은 405.0초다.
-- 세 쌍 정렬 비용 폴리니↔리시차 0.0505 → 0.0501, 키신↔리시차 0.0500 → 0.0502.
-- 새 끝으로 저장 키·공개 주소(?end=407)가 바뀐다. 클립은 clip-assets-load Job 으로 등록한다.
-- 구간 target 범위(392000~433000)는 그대로 품는다. 지금 값이 예상한 값일 때만 바꾼다.

UPDATE performances
SET end_ms = 407000
WHERE id = 193 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 402000;

UPDATE performance_candidates
SET proposed_end_ms = 407000
WHERE id = 150 AND sector_id = 69 AND performance_source_id = 147
  AND proposed_start_ms = 2000 AND proposed_end_ms = 402000;
