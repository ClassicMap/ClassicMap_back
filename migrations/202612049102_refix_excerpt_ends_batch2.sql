-- 시간으로 정한 발췌 끝을 악구가 맺는 자리로 다시 잡는다(2차 15구간).
-- 1차(202612049101)와 같은 방법이다. 기준 연주에서 소리가 꺼지거나 크게 가라앉는 자리를 고르고, 시작을
-- 고정한 chroma DTW 로 다른 연주에 옮긴 뒤 연주마다 0.25초 음량으로 다시 확인했다. 쉼이 없는 곡(대지의 노래·
-- 다프니스와 클로에·볼레로·트리스탄 전주곡)은 가장 가라앉는 곳이나 다음 주제가 들어오기 직전을 골랐다.
-- 잰 값과 까닭은 seed_pipeline/curation/excerpt-ends-2026-12-04/README.md 「2차」에 있다.
--
-- 끝을 당긴 구간은 115·163 둘이다. 옛 끝 앞의 쉼이 구간 이름이 가리키는 대목을 실제로 맺고, 들을 곳이
-- 범위 밖으로 나가지 않을 때만 당겼다. 164·234·240 은 앞의 쉼이 악상 도중이라 다음 맺음까지 늘렸다
-- (164 둘째 총주 끝, 234 바순 둘째 주제 끝, 240 카덴차 끝).
-- 시작이 첫 소리 뒤에 있던 연주는 시작을 당겼다. 215 는 세 연주 모두 첫 트레몰로를 건너뛰고 호른부터
-- 시작해서, 시작을 트레몰로 첫 소리로 옮기고 start_cue 도 고쳤다. 범위는 0.05초 단위다(ms 값은 정수).
-- 180(이상한 만다린)은 넣지 않는다. 뒤투아 영상이 전막판이라 다른 둘(모음곡판)에 없는 18초가 있어,
-- 모음곡판 연주로 바꾸는 다음 PR 에서 다룬다.
-- 범위가 바뀌어 저장 키와 공개 주소(?start=&end=)가 함께 바뀐다. 클립은 이 마이그레이션 뒤에
-- load_clip_assets 로 등록·발행하고, 옛 자산은 그때 retire 된다. 등록 전까지 API 는 옛 클립을 낸다.
-- 듣기 노트의 moments(atMs)는 원본 영상 기준이라 옮기지 않는다. 새 범위 밖으로 나가는 들을 곳은 없다.
-- 바뀐 범위에 맞춘 노트 문구는 listening-notes-2026-10-02/notes.jsonl 과 202612049104 에서 고친다.
--
-- 지금 값이 예상한 값일 때만 바꾸므로 다시 돌려도 같다.

-- 구간 114 · performance 332 (AQOWJruw81A) 0~124초 → 0~185.5초
UPDATE performances
SET start_ms = 0, end_ms = 185500
WHERE id = 332 AND sector_id = 114 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 124000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 185500
WHERE id = 289 AND sector_id = 114 AND performance_source_id = 244
  AND proposed_start_ms = 0 AND proposed_end_ms = 124000;

-- 구간 114 · performance 333 (BEe-lgzUv1g) 8~129초 → 8~202초
UPDATE performances
SET start_ms = 8000, end_ms = 202000
WHERE id = 333 AND sector_id = 114 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 8000 AND end_ms = 129000;

UPDATE performance_candidates
SET proposed_start_ms = 8000, proposed_end_ms = 202000
WHERE id = 290 AND sector_id = 114 AND performance_source_id = 245
  AND proposed_start_ms = 8000 AND proposed_end_ms = 129000;

-- 구간 114 · performance 334 (SLFi3k3KGIc) 1~114초 → 1~179초
UPDATE performances
SET start_ms = 1000, end_ms = 179000
WHERE id = 334 AND sector_id = 114 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 114000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 179000
WHERE id = 291 AND sector_id = 114 AND performance_source_id = 246
  AND proposed_start_ms = 1000 AND proposed_end_ms = 114000;

-- 구간 115 · performance 335 (SxX0MxGCzKQ) 0~91초 → 0~69초
UPDATE performances
SET start_ms = 0, end_ms = 69000
WHERE id = 335 AND sector_id = 115 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 91000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 69000
WHERE id = 292 AND sector_id = 115 AND performance_source_id = 247
  AND proposed_start_ms = 0 AND proposed_end_ms = 91000;

-- 구간 115 · performance 336 (YuS3Vwsl4fo) 8~97초 → 8~76.5초
UPDATE performances
SET start_ms = 8000, end_ms = 76500
WHERE id = 336 AND sector_id = 115 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 8000 AND end_ms = 97000;

UPDATE performance_candidates
SET proposed_start_ms = 8000, proposed_end_ms = 76500
WHERE id = 293 AND sector_id = 115 AND performance_source_id = 248
  AND proposed_start_ms = 8000 AND proposed_end_ms = 97000;

-- 구간 115 · performance 339 (xQ8wULjf3x0) 1~89초 → 1~69초
UPDATE performances
SET start_ms = 1000, end_ms = 69000
WHERE id = 339 AND sector_id = 115 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 89000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 69000
WHERE id = 296 AND sector_id = 115 AND performance_source_id = 251
  AND proposed_start_ms = 1000 AND proposed_end_ms = 89000;

-- 구간 163 · performance 477 (5Bgv0Iye6-s) 2~123초 → 2~111초
UPDATE performances
SET start_ms = 2000, end_ms = 111000
WHERE id = 477 AND sector_id = 163 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 123000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 111000
WHERE id = 434 AND sector_id = 163 AND performance_source_id = 389
  AND proposed_start_ms = 2000 AND proposed_end_ms = 123000;

-- 구간 163 · performance 478 (6qKOrTNx6ek) 1~130초 → 0.5~119초
UPDATE performances
SET start_ms = 500, end_ms = 119000
WHERE id = 478 AND sector_id = 163 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 130000;

UPDATE performance_candidates
SET proposed_start_ms = 500, proposed_end_ms = 119000
WHERE id = 435 AND sector_id = 163 AND performance_source_id = 390
  AND proposed_start_ms = 1000 AND proposed_end_ms = 130000;

-- 구간 163 · performance 479 (8RsX5Wv6rVI) 1~155초 → 1~143초
UPDATE performances
SET start_ms = 1000, end_ms = 143000
WHERE id = 479 AND sector_id = 163 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 155000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 143000
WHERE id = 436 AND sector_id = 163 AND performance_source_id = 391
  AND proposed_start_ms = 1000 AND proposed_end_ms = 155000;

-- 구간 164 · performance 481 (IgXVHd-d45E) 4~134초 → 3.5~242.8초
UPDATE performances
SET start_ms = 3500, end_ms = 242800
WHERE id = 481 AND sector_id = 164 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 4000 AND end_ms = 134000;

UPDATE performance_candidates
SET proposed_start_ms = 3500, proposed_end_ms = 242800
WHERE id = 438 AND sector_id = 164 AND performance_source_id = 393
  AND proposed_start_ms = 4000 AND proposed_end_ms = 134000;

-- 구간 164 · performance 482 (PG09Sv94tZU) 0~129초 → 0~232.65초
UPDATE performances
SET start_ms = 0, end_ms = 232650
WHERE id = 482 AND sector_id = 164 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 129000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 232650
WHERE id = 439 AND sector_id = 164 AND performance_source_id = 394
  AND proposed_start_ms = 0 AND proposed_end_ms = 129000;

-- 구간 164 · performance 483 (cyBcpCrOuQg) 1~122초 → 1~224.95초
UPDATE performances
SET start_ms = 1000, end_ms = 224950
WHERE id = 483 AND sector_id = 164 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 122000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 224950
WHERE id = 440 AND sector_id = 164 AND performance_source_id = 395
  AND proposed_start_ms = 1000 AND proposed_end_ms = 122000;

-- 구간 182 · performance 532 (fnku4qbHJog) 0~97초 → 0~98초
UPDATE performances
SET start_ms = 0, end_ms = 98000
WHERE id = 532 AND sector_id = 182 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 97000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 98000
WHERE id = 489 AND sector_id = 182 AND performance_source_id = 444
  AND proposed_start_ms = 0 AND proposed_end_ms = 97000;

-- 구간 182 · performance 533 (iTKTV0c7Cno) 1~122초 → 1~125초
UPDATE performances
SET start_ms = 1000, end_ms = 125000
WHERE id = 533 AND sector_id = 182 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 122000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 125000
WHERE id = 490 AND sector_id = 182 AND performance_source_id = 445
  AND proposed_start_ms = 1000 AND proposed_end_ms = 122000;

-- 구간 182 · performance 536 (mf9upCNqyMQ) 0~126초 → 0~130초
UPDATE performances
SET start_ms = 0, end_ms = 130000
WHERE id = 536 AND sector_id = 182 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 126000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 130000
WHERE id = 493 AND sector_id = 182 AND performance_source_id = 448
  AND proposed_start_ms = 0 AND proposed_end_ms = 126000;

-- 구간 213 · performance 625 (HcXodVXXreE) 4~125초 → 4~196.5초
UPDATE performances
SET start_ms = 4000, end_ms = 196500
WHERE id = 625 AND sector_id = 213 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 4000 AND end_ms = 125000;

UPDATE performance_candidates
SET proposed_start_ms = 4000, proposed_end_ms = 196500
WHERE id = 582 AND sector_id = 213 AND performance_source_id = 537
  AND proposed_start_ms = 4000 AND proposed_end_ms = 125000;

-- 구간 213 · performance 626 (HoZ2uPNyUHw) 1~119초 → 1~188.25초
UPDATE performances
SET start_ms = 1000, end_ms = 188250
WHERE id = 626 AND sector_id = 213 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 119000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 188250
WHERE id = 583 AND sector_id = 213 AND performance_source_id = 538
  AND proposed_start_ms = 1000 AND proposed_end_ms = 119000;

-- 구간 213 · performance 630 (q5APtY9c_lM) 7~121초 → 7~184.5초
UPDATE performances
SET start_ms = 7000, end_ms = 184500
WHERE id = 630 AND sector_id = 213 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 7000 AND end_ms = 121000;

UPDATE performance_candidates
SET proposed_start_ms = 7000, proposed_end_ms = 184500
WHERE id = 587 AND sector_id = 213 AND performance_source_id = 542
  AND proposed_start_ms = 7000 AND proposed_end_ms = 121000;

-- 구간 214 · performance 632 (BBy8gWDE2nQ) 0~121초 → 0~145.5초
UPDATE performances
SET start_ms = 0, end_ms = 145500
WHERE id = 632 AND sector_id = 214 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 121000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 145500
WHERE id = 589 AND sector_id = 214 AND performance_source_id = 544
  AND proposed_start_ms = 0 AND proposed_end_ms = 121000;

-- 구간 214 · performance 636 (Yg_5gR9YZT8) 5~111초 → 5~134.5초
UPDATE performances
SET start_ms = 5000, end_ms = 134500
WHERE id = 636 AND sector_id = 214 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 5000 AND end_ms = 111000;

UPDATE performance_candidates
SET proposed_start_ms = 5000, proposed_end_ms = 134500
WHERE id = 593 AND sector_id = 214 AND performance_source_id = 548
  AND proposed_start_ms = 5000 AND proposed_end_ms = 111000;

-- 구간 214 · performance 638 (iZX7RyQ9GNY) 0~121초 → 0~146초
UPDATE performances
SET start_ms = 0, end_ms = 146000
WHERE id = 638 AND sector_id = 214 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 121000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 146000
WHERE id = 595 AND sector_id = 214 AND performance_source_id = 550
  AND proposed_start_ms = 0 AND proposed_end_ms = 121000;

-- 구간 215 · performance 633 (GCpSbBZ_dyI) 4~120초 → 0~140.55초
UPDATE performances
SET start_ms = 0, end_ms = 140550
WHERE id = 633 AND sector_id = 215 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 4000 AND end_ms = 120000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 140550
WHERE id = 590 AND sector_id = 215 AND performance_source_id = 545
  AND proposed_start_ms = 4000 AND proposed_end_ms = 120000;

-- 구간 215 · performance 639 (iyG2iBRDSVI) 4~113초 → 0~134.05초
UPDATE performances
SET start_ms = 0, end_ms = 134050
WHERE id = 639 AND sector_id = 215 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 4000 AND end_ms = 113000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 134050
WHERE id = 596 AND sector_id = 215 AND performance_source_id = 551
  AND proposed_start_ms = 4000 AND proposed_end_ms = 113000;

-- 구간 215 · performance 640 (uZM5scZkm_Y) 4~125초 → 0.25~146.95초
UPDATE performances
SET start_ms = 250, end_ms = 146950
WHERE id = 640 AND sector_id = 215 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 4000 AND end_ms = 125000;

UPDATE performance_candidates
SET proposed_start_ms = 250, proposed_end_ms = 146950
WHERE id = 597 AND sector_id = 215 AND performance_source_id = 552
  AND proposed_start_ms = 4000 AND proposed_end_ms = 125000;

-- 구간 218 · performance 644 (bju1nDX9_rc) 1~258초 → 0~259초
UPDATE performances
SET start_ms = 0, end_ms = 259000
WHERE id = 644 AND sector_id = 218 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 258000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 259000
WHERE id = 601 AND sector_id = 218 AND performance_source_id = 556
  AND proposed_start_ms = 1000 AND proposed_end_ms = 258000;

-- 구간 218 · performance 646 (ygsksBdffJI) 0~220초 → 0~221.5초
UPDATE performances
SET start_ms = 0, end_ms = 221500
WHERE id = 646 AND sector_id = 218 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 220000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 221500
WHERE id = 603 AND sector_id = 218 AND performance_source_id = 558
  AND proposed_start_ms = 0 AND proposed_end_ms = 220000;

-- 구간 234 · performance 690 (BV-nm2OIEzM) 0~117초 → 0~154.9초
UPDATE performances
SET start_ms = 0, end_ms = 154900
WHERE id = 690 AND sector_id = 234 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 117000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 154900
WHERE id = 647 AND sector_id = 234 AND performance_source_id = 602
  AND proposed_start_ms = 0 AND proposed_end_ms = 117000;

-- 구간 234 · performance 695 (pFFigPdKPg4) 6~120초 → 6~156.4초
UPDATE performances
SET start_ms = 6000, end_ms = 156400
WHERE id = 695 AND sector_id = 234 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 6000 AND end_ms = 120000;

UPDATE performance_candidates
SET proposed_start_ms = 6000, proposed_end_ms = 156400
WHERE id = 652 AND sector_id = 234 AND performance_source_id = 607
  AND proposed_start_ms = 6000 AND proposed_end_ms = 120000;

-- 구간 234 · performance 697 (zfwcuz0W3d4) 2~123초 → 2~162.3초
UPDATE performances
SET start_ms = 2000, end_ms = 162300
WHERE id = 697 AND sector_id = 234 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 123000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 162300
WHERE id = 654 AND sector_id = 234 AND performance_source_id = 609
  AND proposed_start_ms = 2000 AND proposed_end_ms = 123000;

-- 구간 239 · performance 707 (92TSV_kL_p4) 3~123초 → 2.5~133초
UPDATE performances
SET start_ms = 2500, end_ms = 133000
WHERE id = 707 AND sector_id = 239 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 3000 AND end_ms = 123000;

UPDATE performance_candidates
SET proposed_start_ms = 2500, proposed_end_ms = 133000
WHERE id = 664 AND sector_id = 239 AND performance_source_id = 619
  AND proposed_start_ms = 3000 AND proposed_end_ms = 123000;

-- 구간 239 · performance 709 (Gfujg6ECsz8) 0~88초 → 0~94초
UPDATE performances
SET start_ms = 0, end_ms = 94000
WHERE id = 709 AND sector_id = 239 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 88000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 94000
WHERE id = 666 AND sector_id = 239 AND performance_source_id = 621
  AND proposed_start_ms = 0 AND proposed_end_ms = 88000;

-- 구간 239 · performance 712 (OiVOvVao2v4) 24~117초 → 24~124.5초
UPDATE performances
SET start_ms = 24000, end_ms = 124500
WHERE id = 712 AND sector_id = 239 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 24000 AND end_ms = 117000;

UPDATE performance_candidates
SET proposed_start_ms = 24000, proposed_end_ms = 124500
WHERE id = 669 AND sector_id = 239 AND performance_source_id = 624
  AND proposed_start_ms = 24000 AND proposed_end_ms = 117000;

-- 구간 240 · performance 708 (9Ho2xgkmaSc) 0~121초 → 0~259.1초
UPDATE performances
SET start_ms = 0, end_ms = 259100
WHERE id = 708 AND sector_id = 240 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 121000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 259100
WHERE id = 665 AND sector_id = 240 AND performance_source_id = 620
  AND proposed_start_ms = 0 AND proposed_end_ms = 121000;

-- 구간 240 · performance 710 (N0S7XTFPFAs) 9~130초 → 8.5~247.6초
UPDATE performances
SET start_ms = 8500, end_ms = 247600
WHERE id = 710 AND sector_id = 240 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 9000 AND end_ms = 130000;

UPDATE performance_candidates
SET proposed_start_ms = 8500, proposed_end_ms = 247600
WHERE id = 667 AND sector_id = 240 AND performance_source_id = 622
  AND proposed_start_ms = 9000 AND proposed_end_ms = 130000;

-- 구간 240 · performance 713 (fO7UkB6btLo) 1~129초 → 1~257.9초
UPDATE performances
SET start_ms = 1000, end_ms = 257900
WHERE id = 713 AND sector_id = 240 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 129000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 257900
WHERE id = 670 AND sector_id = 240 AND performance_source_id = 625
  AND proposed_start_ms = 1000 AND proposed_end_ms = 129000;

-- 구간 245 · performance 725 (4eS8SQzuO0s) 1~122초 → 0.5~140.6초
UPDATE performances
SET start_ms = 500, end_ms = 140600
WHERE id = 725 AND sector_id = 245 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 122000;

UPDATE performance_candidates
SET proposed_start_ms = 500, proposed_end_ms = 140600
WHERE id = 682 AND sector_id = 245 AND performance_source_id = 637
  AND proposed_start_ms = 1000 AND proposed_end_ms = 122000;

-- 구간 245 · performance 732 (jpOnq_Egjp8) 2~145초 → 2~167.8초
UPDATE performances
SET start_ms = 2000, end_ms = 167800
WHERE id = 732 AND sector_id = 245 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 2000 AND end_ms = 145000;

UPDATE performance_candidates
SET proposed_start_ms = 2000, proposed_end_ms = 167800
WHERE id = 689 AND sector_id = 245 AND performance_source_id = 644
  AND proposed_start_ms = 2000 AND proposed_end_ms = 145000;

-- 구간 245 · performance 733 (oW9RnGEfs7w) 3~159초 → 1.5~185.3초
UPDATE performances
SET start_ms = 1500, end_ms = 185300
WHERE id = 733 AND sector_id = 245 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 3000 AND end_ms = 159000;

UPDATE performance_candidates
SET proposed_start_ms = 1500, proposed_end_ms = 185300
WHERE id = 690 AND sector_id = 245 AND performance_source_id = 645
  AND proposed_start_ms = 3000 AND proposed_end_ms = 159000;

-- 구간 246 · performance 726 (CBdltQz5eQM) 0~121초 → 0~127.6초
UPDATE performances
SET start_ms = 0, end_ms = 127600
WHERE id = 726 AND sector_id = 246 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 0 AND end_ms = 121000;

UPDATE performance_candidates
SET proposed_start_ms = 0, proposed_end_ms = 127600
WHERE id = 683 AND sector_id = 246 AND performance_source_id = 638
  AND proposed_start_ms = 0 AND proposed_end_ms = 121000;

-- 구간 246 · performance 729 (QcfXhTN3mg4) 1~121초 → 0.5~115.75초
UPDATE performances
SET start_ms = 500, end_ms = 115750
WHERE id = 729 AND sector_id = 246 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 121000;

UPDATE performance_candidates
SET proposed_start_ms = 500, proposed_end_ms = 115750
WHERE id = 686 AND sector_id = 246 AND performance_source_id = 641
  AND proposed_start_ms = 1000 AND proposed_end_ms = 121000;

-- 구간 246 · performance 731 (eLvdpwvI0sU) 1~122초 → 1~142.5초
UPDATE performances
SET start_ms = 1000, end_ms = 142500
WHERE id = 731 AND sector_id = 246 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 122000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 142500
WHERE id = 688 AND sector_id = 246 AND performance_source_id = 643
  AND proposed_start_ms = 1000 AND proposed_end_ms = 122000;

-- 구간 380 · performance 1136 (eQNpcTSWKio) 1~92초 → 1~91.5초
UPDATE performances
SET start_ms = 1000, end_ms = 91500
WHERE id = 1136 AND sector_id = 380 AND origin = 'seed' AND editor_locked = FALSE
  AND start_ms = 1000 AND end_ms = 92000;

UPDATE performance_candidates
SET proposed_start_ms = 1000, proposed_end_ms = 91500
WHERE id = 1093 AND sector_id = 380 AND performance_source_id = 1048
  AND proposed_start_ms = 1000 AND proposed_end_ms = 92000;

-- 구간 행: 끝 설명과 길이 범위

UPDATE performance_sectors
SET end_cue = '관현악이 처음 크게 맺고 소리가 잦아든 쉼', target_min_ms = 178000, target_max_ms = 194000
WHERE id = 114 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 108000 AND target_max_ms = 129000;

UPDATE performance_sectors
SET end_cue = '처음으로 소리가 거의 멈추는 쉼', target_min_ms = 68000, target_max_ms = 69000
WHERE id = 115 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 83000 AND target_max_ms = 96000;

UPDATE performance_sectors
SET end_cue = '절정이 가라앉아 여린 대목으로 넘어가는 곳', target_min_ms = 109000, target_max_ms = 142000
WHERE id = 163 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 116000 AND target_max_ms = 159000;

-- 프롤로그를 둘째 총주까지 거의 전부 담으므로 이름의 「도입」을 뺀다.
UPDATE performance_sectors
SET end_cue = '둘째 총주가 끊기고 다음 대목이 들어오기 직전', target_min_ms = 223950, target_max_ms = 239300,
    sector_name = 'Prologue (손가락 튕김과 3온음 동기)', name_ko = 'Prologue (손가락 튕김과 3온음 동기)',
    name_en = 'Prologue'
WHERE id = 164 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 116000 AND target_max_ms = 135000
  AND name_ko = 'Prologue 도입 (손가락 튕김과 3온음 동기)';

UPDATE performance_sectors
SET end_cue = '관현악이 처음 크게 일어난 화음이 잦아드는 곳', target_min_ms = 98000, target_max_ms = 130000
WHERE id = 182 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 구간의 끝' AND target_min_ms = 92000 AND target_max_ms = 131000;

UPDATE performance_sectors
SET end_cue = '여린 대목이 끝나고 관현악이 다시 세게 들어오기 직전', target_min_ms = 177000, target_max_ms = 193000
WHERE id = 213 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 109000 AND target_max_ms = 126000;

UPDATE performance_sectors
SET end_cue = '소리가 거의 멈추는 긴 쉼', target_min_ms = 129000, target_max_ms = 146000
WHERE id = 214 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 101000 AND target_max_ms = 126000;

UPDATE performance_sectors
SET end_cue = '첫 왈츠의 센 마무리가 끝나고 여린 대목으로 넘어가는 곳', target_min_ms = 134000, target_max_ms = 147000,
    start_cue = '현의 여린 트레몰로 첫 소리(작품 시작)'
WHERE id = 215 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 104000 AND target_max_ms = 126000
  AND start_cue = '현의 트레몰로 위 호른 주제 첫 음(작품 시작)';

UPDATE performance_sectors
SET end_cue = '곡 끝 화음이 잦아든 곳', target_min_ms = 207000, target_max_ms = 259000
WHERE id = 218 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 202000 AND target_max_ms = 263000;

-- 플루트 첫 주제에서 바순의 둘째 주제까지 담으므로 이름도 그에 맞춘다.
UPDATE performance_sectors
SET end_cue = '바순이 둘째 주제를 마치고 E♭ 클라리넷이 들어오기 직전', target_min_ms = 150400, target_max_ms = 160300,
    sector_name = '도입 (플루트 첫 주제부터 바순의 둘째 주제까지)', name_ko = '도입 (플루트 첫 주제부터 바순의 둘째 주제까지)',
    name_en = 'Opening, from the first flute theme to the second theme on bassoon'
WHERE id = 234 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 109000 AND target_max_ms = 126000
  AND name_ko = '도입 (작은북 오스티나토와 플루트 첫 주제)';

UPDATE performance_sectors
SET end_cue = '첫 물결이 가라앉는 곳', target_min_ms = 94000, target_max_ms = 131000
WHERE id = 239 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 83000 AND target_max_ms = 125000;

UPDATE performance_sectors
SET end_cue = '카덴차가 끝나고 하프가 들어오기 직전', target_min_ms = 239100, target_max_ms = 259100
WHERE id = 240 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 116000 AND target_max_ms = 133000;

UPDATE performance_sectors
SET end_cue = '첫 절정 뒤 합창이 가장 여리게 가라앉은 곳', target_min_ms = 140000, target_max_ms = 184000
WHERE id = 245 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 116000 AND target_max_ms = 161000;

UPDATE performance_sectors
SET end_cue = '마지막 총주가 끝나고 변주가 시작하기 전의 쉼', target_min_ms = 115000, target_max_ms = 142000
WHERE id = 246 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 115000 AND target_max_ms = 126000;

UPDATE performance_sectors
SET end_cue = '점점 여려진 뒤 멈추는 쉼', target_min_ms = 90000, target_max_ms = 92000
WHERE id = 380 AND origin = 'seed' AND editor_locked = FALSE
  AND end_cue = '발췌 끝' AND target_min_ms = 85000 AND target_max_ms = 97000;

