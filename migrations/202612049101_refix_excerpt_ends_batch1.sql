-- 시간으로 정한 발췌 끝을 악구가 맺는 자리로 다시 잡는다(1차 5구간).
-- 이 구간들의 끝은 「기준 연주 머리부터 N초」를 다른 연주로 옮겨 정해서, 큰 소리 도중에 끊겼다.
-- 새 끝은 소리가 꺼지는 자리(쉼·마지막 화음 뒤·절정이 끊긴 뒤)다. 기준 연주에서 고르고 시작을 고정한
-- chroma DTW 로 다른 연주에 옮긴 뒤, 연주마다 0.25초 음량으로 다시 확인했다.
-- 잰 값과 까닭은 seed_pipeline/curation/excerpt-ends-2026-12-04/README.md 에 있다.
--
-- 시작이 첫 음 뒤에 있던 연주(봄의 제전 둘, 목신 하나)와 첫 음 둘레가 1초 안에 붙어 있던 연주(탄호이저 셋,
-- 마니피카트 하나)는 시작을 당겨 앞 여백을 두었다.
-- 범위가 바뀌어 저장 키와 공개 주소(?start=&end=)가 함께 바뀐다. 클립은 이 마이그레이션 뒤에
-- load_clip_assets 로 등록·발행하고, 옛 자산은 그때 retire 된다. 등록 전까지 API 는 옛 클립을 낸다.
-- 듣기 노트의 moments(atMs)는 원본 영상 기준이라 옮기지 않는다. 새 범위가 옛 범위를 모두 품어
-- 범위 밖으로 나가는 들을 곳은 없다.
--
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

-- 구간 105 · performance 305 (5ss-JBw08v4) 2~93초 → 0~169초
UPDATE performances
SET start_ms = 0, end_ms = 169000
WHERE id = 305 AND sector_id = 105 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 93000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 169000
WHERE id = 262 AND sector_id = 105 AND performance_source_id = 217
  AND proposed_start_ms = 2000 AND proposed_end_ms = 93000;

-- 구간 105 · performance 306 (EkkFz9OlDLg) 3~87초 → 0~169초
UPDATE performances
SET start_ms = 0, end_ms = 169000
WHERE id = 306 AND sector_id = 105 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 3000 AND end_ms = 87000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 169000
WHERE id = 263 AND sector_id = 105 AND performance_source_id = 218
  AND proposed_start_ms = 3000 AND proposed_end_ms = 87000;

-- 구간 105 · performance 307 (uG6in-SrtdA) 2~88초 → 2~172초
UPDATE performances
SET start_ms = 2000, end_ms = 172000
WHERE id = 307 AND sector_id = 105 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 88000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 172000
WHERE id = 264 AND sector_id = 105 AND performance_source_id = 219
  AND proposed_start_ms = 2000 AND proposed_end_ms = 88000;

-- 구간 111 · performance 323 (1wL7M4T7y-U) 0~87초 → 0~96초
UPDATE performances
SET start_ms = 0, end_ms = 96000
WHERE id = 323 AND sector_id = 111 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 87000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 96000
WHERE id = 280 AND sector_id = 111 AND performance_source_id = 235
  AND proposed_start_ms = 0 AND proposed_end_ms = 87000;

-- 구간 111 · performance 324 (4jVh5cZ_ZvM) 2~98초 → 2~109초
UPDATE performances
SET start_ms = 2000, end_ms = 109000
WHERE id = 324 AND sector_id = 111 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 98000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 109000
WHERE id = 281 AND sector_id = 111 AND performance_source_id = 236
  AND proposed_start_ms = 2000 AND proposed_end_ms = 98000;

-- 구간 111 · performance 325 (6v-Jotfey68) 6~97초 → 6~106초
UPDATE performances
SET start_ms = 6000, end_ms = 106000
WHERE id = 325 AND sector_id = 111 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 6000 AND end_ms = 97000;

UPDATE performance_candidates
SET proposed_start_ms = 6000, proposed_end_ms = 106000
WHERE id = 282 AND sector_id = 111 AND performance_source_id = 237
  AND proposed_start_ms = 6000 AND proposed_end_ms = 97000;

-- 구간 166 · performance 486 (AXiXjpq-jzM) 1~118초 → 0~266초
UPDATE performances
SET start_ms = 0, end_ms = 266000
WHERE id = 486 AND sector_id = 166 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 118000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 266000
WHERE id = 443 AND sector_id = 166 AND performance_source_id = 398
  AND proposed_start_ms = 1000 AND proposed_end_ms = 118000;

-- 구간 166 · performance 487 (L1FJDkSG-oA) 2~123초 → 0~280초
UPDATE performances
SET start_ms = 0, end_ms = 280000
WHERE id = 487 AND sector_id = 166 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 123000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 280000
WHERE id = 444 AND sector_id = 166 AND performance_source_id = 399
  AND proposed_start_ms = 2000 AND proposed_end_ms = 123000;

-- 구간 166 · performance 488 (NItNBq_Rw0A) 1~129초 → 0~301초
UPDATE performances
SET start_ms = 0, end_ms = 301000
WHERE id = 488 AND sector_id = 166 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 129000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 301000
WHERE id = 445 AND sector_id = 166 AND performance_source_id = 400
  AND proposed_start_ms = 1000 AND proposed_end_ms = 129000;

-- 구간 186 · performance 546 (9gkyyZJRLhQ) 2~127초 → 2~179초
UPDATE performances
SET start_ms = 2000, end_ms = 179000
WHERE id = 546 AND sector_id = 186 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 127000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 179000
WHERE id = 503 AND sector_id = 186 AND performance_source_id = 458
  AND proposed_start_ms = 2000 AND proposed_end_ms = 127000;

-- 구간 186 · performance 548 (T5DXyvE5Q1E) 1~122초 → 1~171초
UPDATE performances
SET start_ms = 1000, end_ms = 171000
WHERE id = 548 AND sector_id = 186 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 122000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 171000
WHERE id = 505 AND sector_id = 186 AND performance_source_id = 460
  AND proposed_start_ms = 1000 AND proposed_end_ms = 122000;

-- 구간 186 · performance 549 (UqTnFUUbO-Y) 2~132초 → 1~186초
UPDATE performances
SET start_ms = 1000, end_ms = 186000
WHERE id = 549 AND sector_id = 186 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 132000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 186000
WHERE id = 506 AND sector_id = 186 AND performance_source_id = 461
  AND proposed_start_ms = 2000 AND proposed_end_ms = 132000;

-- 구간 230 · performance 678 (Xa_9hF3L6fQ) 2~123초 → 2~127초
UPDATE performances
SET start_ms = 2000, end_ms = 127000
WHERE id = 678 AND sector_id = 230 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 123000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 127000
WHERE id = 635 AND sector_id = 230 AND performance_source_id = 590
  AND proposed_start_ms = 2000 AND proposed_end_ms = 123000;

-- 구간 230 · performance 679 (aCphwVnD_hM) 4~110초 → 2~113초
UPDATE performances
SET start_ms = 2000, end_ms = 113000
WHERE id = 679 AND sector_id = 230 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 4000 AND end_ms = 110000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 113000
WHERE id = 636 AND sector_id = 230 AND performance_source_id = 591
  AND proposed_start_ms = 4000 AND proposed_end_ms = 110000;

-- 구간 230 · performance 682 (yHy64Bg_hGs) 1~115초 → 1~119초
UPDATE performances
SET start_ms = 1000, end_ms = 119000
WHERE id = 682 AND sector_id = 230 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 115000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 119000
WHERE id = 639 AND sector_id = 230 AND performance_source_id = 594
  AND proposed_start_ms = 1000 AND proposed_end_ms = 115000;

-- 구간 경계 문구와 길이 범위(적재기만 보는 값)
UPDATE performance_sectors
SET end_cue = '관현악 절정이 끊긴 뒤, 바순 독주가 돌아오기 직전', target_min_ms = 169000, target_max_ms = 171000
WHERE id = 105 AND sector_key = 'part1-introduction' AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 79000 AND target_max_ms = 96000;

UPDATE performance_sectors
SET end_cue = '소리가 처음으로 모두 멈추는 쉼', target_min_ms = 96000, target_max_ms = 108000
WHERE id = 111 AND sector_key = 'opening' AND piece_id = 332 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 82000 AND target_max_ms = 101000;

UPDATE performance_sectors
SET end_cue = '안단테 마에스토소가 여리게 맺고 알레그로가 시작하기 직전', target_min_ms = 266000, target_max_ms = 302000
WHERE id = 166 AND sector_key = 'opening' AND piece_id = 147 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 112000 AND target_max_ms = 133000;

-- 마니피카트 1곡은 원본이 그 곡 한 트랙(3분 안팎)이라 곡 끝까지 담는다. 그래서 이름의 「도입」을 뺀다.
UPDATE performance_sectors
SET end_cue = '1곡 마지막 화음', target_min_ms = 170000, target_max_ms = 186000,
    sector_name = '1곡 “Magnificat anima mea”', name_ko = '1곡 “Magnificat anima mea”',
    name_en = 'No. 1 “Magnificat anima mea”'
WHERE id = 186 AND sector_key = 'no1-magnificat' AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 116000 AND target_max_ms = 135000
  AND name_ko = '1곡 “Magnificat anima mea” 도입';

UPDATE performance_sectors
SET end_cue = '첫 고조가 가라앉아 소리가 거의 꺼지는 곳', target_min_ms = 111000, target_max_ms = 126000
WHERE id = 230 AND sector_key = 'opening' AND piece_id = 221 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 101000 AND target_max_ms = 126000;
