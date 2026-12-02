-- 끝이 잘린 비교 클립 3개의 끝을 늘린다. 듣기 노트 감사(2026-12-03, back #100)에서 찾았다.
-- 재 본 값과 까닭은 seed_pipeline/curation/reclip-2026-12-03/README.md 에 있다.
--
--   구간 69 월광 3악장 · 폴리니 (performance 189, JyO8iFLFqec) 1~398초 → 1~429초
--     Adagio 두 마디와 마지막 화음까지 29초가 통째로 빠져 있었다. 원본은 403~410초 여린 Adagio,
--     411~426초 끝 대목, 427초에 화음이 사라진다. 세 쌍 정렬 비용 0.0766/0.0666 → 0.0578/0.0505.
--   구간 143 브람스 1번 서주 · 아바도 (performance 418, SHK95KzvtFE) 5~128초 → 5~136초
--     발췌 끝을 옮길 때 부분열 DTW 가 끝에서 밀려, 기준(카라얀 123초)보다 8초 앞, 총주가 막
--     시작된 곳에서 끊겼다. 두 연주 전체를 맞춘 DTW 로 카라얀 123초가 아바도 136.05초다.
--     세 쌍 비용 0.0424/0.0507/0.0472 → 0.0435/0.0507/0.0477.
--   구간 57 파반느 · 티보데 (performance 162, _nprLUqPnZM) 13~362초 → 13~366초
--     마지막 화음이 울리는 도중(−13dB)에 끊겼다. 365초에 페달을 떼 −34dB 로 사라진다.
--
-- 새 끝으로 저장 키와 공개 주소(?end=)가 바뀐다. 공개 주소는 Cloudflare 가 30일 immutable 로
-- 캐시하므로 같은 주소로 다시 만들면 옛 파일이 나간다. 그래서 키를 바꾸는 쪽으로 고쳤다.
-- 클립은 이 마이그레이션 뒤에 load_clip_assets 로 등록하고 발행한다. 옛 자산은 그때 retire 된다.
-- API 는 clip_assets.public_url 을 쓰므로 등록 전까지는 옛 클립이 그대로 나간다.
--
-- 구간 target 범위가 새 길이를 품게 넓힌다(69: 428초, 143: 131초). 적재기만 보는 값이다.
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

UPDATE performances
SET end_ms = 429000
WHERE id = 189 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 398000;

UPDATE performance_candidates
SET proposed_end_ms = 429000
WHERE id = 146 AND sector_id = 69 AND performance_source_id = 143
  AND proposed_start_ms = 1000 AND proposed_end_ms = 398000;

UPDATE performances
SET end_ms = 136000
WHERE id = 418 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 5000 AND end_ms = 128000;

UPDATE performance_candidates
SET proposed_end_ms = 136000
WHERE id = 375 AND sector_id = 143 AND performance_source_id = 330
  AND proposed_start_ms = 5000 AND proposed_end_ms = 128000;

UPDATE performances
SET end_ms = 366000
WHERE id = 162 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 13000 AND end_ms = 362000;

UPDATE performance_candidates
SET proposed_end_ms = 366000
WHERE id = 119 AND sector_id = 57 AND performance_source_id = 116
  AND proposed_start_ms = 13000 AND proposed_end_ms = 362000;

UPDATE performance_sectors
SET target_max_ms = 433000
WHERE id = 69 AND sector_key = 'mv3-presto' AND origin = 'seed' AND editor_locked = FALSE
  AND target_max_ms = 422000;

UPDATE performance_sectors
SET target_max_ms = 136000
WHERE id = 143 AND sector_key = 'mv1-un-poco-sostenuto' AND origin = 'seed' AND editor_locked = FALSE
  AND target_max_ms = 128000;
