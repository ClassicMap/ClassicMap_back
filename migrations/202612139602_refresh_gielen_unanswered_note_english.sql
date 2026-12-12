-- 구간 244 아이브스 「대답 없는 질문」 길렌 클립을 0~318초로 다시 자르면서(202612139601) 고친 두 노트의 영어.
-- 한국어는 listening-notes-backfill-2026-12-12/notes.jsonl 에서 고쳤고 노트 적재 Job 을 다시 돌려 넣는다.
--   추천 비교: 틸슨 토머스가 1분 57초 → 1분 54초 길어요(432.0 − 318.0초)
--   길렌 노트: 5분 15초 → 5분 18초로 셋 중 가장 짧아요
-- 202612139701(#201)이 넣은 옛 영어 그대로일 때만 바꾼다. 그래서 #200 노트 적재와 #201 배포 뒤에 배포해야 한다.
-- 다시 돌려도 같다.

UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.note_en = 'Tilson Thomas is 1 min 54 sec longer. He leaves much longer gaps between the questions.'
WHERE s.piece_id = 370 AND s.sector_key = 'whole-work'
  AND SHA2(fp.note_en, 256) = '1d771b71b12fecb82c7c25039209329cb7720b61d3538505267e5768eb73f18e';

UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.note_en = 'At 5 min 18 sec, the shortest of the three. The wait for the first question is also 19 sec shorter than with Bernstein.'
WHERE s.piece_id = 370 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lXjhwCKJw6s'
  AND pf.retired_at IS NULL
  AND SHA2(n.note_en, 256) = 'd2a6c097e55d5229d1767044c3a19548ae4d41b6b2dcc656d35afca3e8425a1f';
