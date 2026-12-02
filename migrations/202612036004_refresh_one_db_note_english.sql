-- 1dB 안쪽 차이에 기댄 듣기 노트를 고친 뒤(2026-12-03, reclip-2026-12-03) 영어를 새 한국어에 맞춘다.
-- 202612036002 와 같은 방식이다. 한국어가 옛 값이든 새 값이든 맞을 때만 영어를 넣고, 두 번 넣어도 같다.
--   performance_sectors.description_en: 구간 104(합창 4악장 도입)
--   performance_listening_notes.headline_en·note_en: 연주 587(데이비스)·594(무티)

CREATE TEMPORARY TABLE tmp_reclip2_note_english (
    tbl VARCHAR(64) NOT NULL,
    id BIGINT NOT NULL,
    field VARCHAR(32) NOT NULL,
    old_hash CHAR(64) NOT NULL,
    new_hash CHAR(64) NOT NULL,
    en TEXT NOT NULL,
    PRIMARY KEY (tbl, field, id)
);
INSERT INTO tmp_reclip2_note_english (tbl, id, field, old_hash, new_hash, en) VALUES
('performance_sectors', 104, 'description', '9ccd8ee940649ab7cb8f81785cf3ee6da4d71b785573a360ddb4ae6d18392b16', 'f0a312e992d018e3c08dee50df58156c089ca9ff77fa70f3fa3b8bcf34a18a31', 'The last movement opens with a fanfare in which the whole orchestra hurls out a dissonance at once. Then the cellos and double basses declaim a recitative as if speaking, calling up the openings of the previous movements one by one and rejecting them. The three performances differ in **length**, from 1:45 to 2:10.'),
('performance_listening_notes', 587, 'headline', '99ba5b6f298a4b1b36e1270da3b0e7a6145dd796573a47f630c3d1abc4105551', '5a844ef196f7500edc68433767195a3eddd37db22720cda7b1c0f4735969f71d', 'Holding loud playing long'),
('performance_listening_notes', 587, 'note', '1bf357ed950fd646790e0c751b3f3f2ab2181787f63b33f069d186ad1a2efc6e', 'cccfe01dbaad8b6588779691e30642e2171e32b92c2daafb0dff2a6ed7f09d51', 'It holds loud playing for the longest time of the three. In the middle, too, it rises once to near maximum.'),
('performance_listening_notes', 594, 'headline', '09fa5c4878229ed3dfdd060cf06681a178729530bad16e12f2f82cefea9ae668', 'ae31625795ee20f083e038ef986f8017fcc2a6776e31ae75ad51e95a260135a2', 'Short at 1:31'),
('performance_listening_notes', 594, 'note', 'efe689493a6810a3436235692e46c0506d1883a9781f28ad6150308a58460f62', '87d5ac0f8c533b48d7e8cfe271725945edeeda00461ca8baf2c767b248c35823', 'At 1:31, it is 13 seconds shorter than Abbado. Like the other two, it puts the loudest sound on the last chord.');

UPDATE performance_sectors t
JOIN tmp_reclip2_note_english x
  ON x.tbl = 'performance_sectors' AND x.field = 'description' AND x.id = t.id
SET t.description_en = x.en
WHERE t.origin = 'seed' AND t.editor_locked = FALSE
  AND SHA2(t.description, 256) IN (x.old_hash, x.new_hash);

UPDATE performance_listening_notes t
JOIN tmp_reclip2_note_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'headline' AND x.id = t.performance_id
SET t.headline_en = x.en
WHERE SHA2(t.headline, 256) IN (x.old_hash, x.new_hash);

UPDATE performance_listening_notes t
JOIN tmp_reclip2_note_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'note' AND x.id = t.performance_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) IN (x.old_hash, x.new_hash);

UPDATE sector_featured_pairs t
JOIN tmp_reclip2_note_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'title' AND x.id = t.sector_id
SET t.title_en = x.en
WHERE SHA2(t.title, 256) IN (x.old_hash, x.new_hash);

UPDATE sector_featured_pairs t
JOIN tmp_reclip2_note_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'note' AND x.id = t.sector_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) IN (x.old_hash, x.new_hash);

DROP TEMPORARY TABLE tmp_reclip2_note_english;
