-- 노다메 칸타빌레(애니) 베토벤 7번 큐의 장면 글에서 출처 없는 「23화 R☆S 공연」 문장을 뺀 것(2026-12-10)에 영어를 맞춘다.
-- 한국어 원문은 screen-music-2026-10-05/titles.jsonl 을 적재기로 다시 넣어 바꾼다(적재기는 _en 칸을 쓰지 않는다).
-- 202612049005 와 같은 방식으로, 한국어가 옛 값이든 새 값이든 맞을 때만 영어를 넣는다. 두 번 넣어도 같다.
UPDATE screen_music_cues cue
JOIN screen_titles title ON title.id = cue.screen_title_id
SET cue.scene_note_en = 'In episode 5, Chiaki conducts an S Orchestra rehearsal in Stresemann''s place, but the ensemble falls apart.'
WHERE title.slug = 'nodame-cantabile-anime'
  AND cue.cue_key = 'beethoven-symphony-no-7-in-i-poco-sostenuto'
  AND SHA2(cue.scene_note, 256) IN (
    '3fd9e5459a71536025ef211452cbca12189fac94b9390a1915694c12ae262701',
    '5cc5b01fbda20ae70c3a26d2c634763693d66fad51a1a20b995c5b7066a692d9'
  );
