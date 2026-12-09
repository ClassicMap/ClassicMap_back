-- 베토벤 5번 새 구간(2악장 두 주제 402·3악장 스케르초 401)의 영어를 넣는다. 구간은 #121 의 seed-publish 로 12/9 발행했고,
-- 한국어 원문은 fullperf-2026-12-04-75/notes.jsonl 을 적재기로 넣었다(적재기는 _en 칸을 쓰지 않는다).
-- 202612036002 와 같은 방식으로 운영 id 와 지금 한국어의 해시가 맞을 때만 영어를 넣는다. 두 번 넣어도 같다.
--   performance_sectors.description_en: 401·402
--   sector_featured_pairs.title_en·note_en: 401·402
--   performance_listening_notes.headline_en·note_en: 연주 1193~1198(정명훈 1193·1194, 클라이버 1195·1196, 틸레만 1197·1198)
-- 구간 이름 영어(name_en)는 발행 때 이미 들어 있고, 노트 facts 는 비어 있으며, 들을 곳 이름은 앱 사전이 옮긴다.

CREATE TEMPORARY TABLE tmp_b5_new_sectors_english (
    tbl VARCHAR(64) NOT NULL,
    id BIGINT NOT NULL,
    field VARCHAR(32) NOT NULL,
    ko_hash CHAR(64) NOT NULL,
    en TEXT NOT NULL,
    PRIMARY KEY (tbl, field, id)
);
INSERT INTO tmp_b5_new_sectors_english (tbl, id, field, ko_hash, en) VALUES
('performance_sectors', 401, 'description', '82ea47740c5db0b651fb54316358617801b6c107b6131ebea798bca6264756d5', 'The opening of the third-movement scherzo. The cellos and double basses pose a very soft question, the horns hammer out a theme built on the fate rhythm very loudly, and after one more big surge the passage closes on a C minor chord. The **tempo** differs from performance to performance, so this passage takes anywhere from 1:45 to 1:55.'),
('performance_sectors', 402, 'description', 'c5f6ba6581a579e023b4c950d655d1ff179db1607a631077394df8ee454b1721', 'The passage where the two themes of the second movement first appear. The violas and cellos sing the first theme softly, the clarinets and bassoons take up the second theme, and then the music turns to C major as the trumpets and timpani blare out a fanfare very loudly. The performances differ in **how softly they keep the two themes**, which decides the contrast when the fanfare bursts out.'),
('sector_featured_pairs', 401, 'title', '8b70f1cc0cf9186feddaffc3338e8d0ace9598165d78c55ce53032692ae51bea', 'Kleiber Lingers in the Quiet Passage, Thielemann Presses On'),
('sector_featured_pairs', 402, 'title', 'efecffe61286bd4b98ceacc922b16b9144cd6b6f285362079787376e2c33499c', 'Kleiber Stays Soft, Chung Bursts Out at Once'),
('sector_featured_pairs', 401, 'note', '8925375fb9dc6dd61e3ca525a83713db70babede8019b51c6ce4be24cdaf2631', 'Kleiber takes about 9 seconds longer. Kleiber also draws out the quiet passage between the two horn themes about 3 seconds longer.'),
('sector_featured_pairs', 402, 'note', 'ec8059943a953e9a5065866abdb9cffa1621be8fe33eabb5bab0fd17accb3310', 'Kleiber keeps the two themes much softer and is loudest just before the final chord. Myung-Whun Chung plays loudest the moment the fanfare bursts out.'),
('performance_listening_notes', 1193, 'headline', '1bd099ca48857da7ad2dfd65472f762c182e44159f83d313484a715350a5cfa6', 'A short opening question'),
('performance_listening_notes', 1194, 'headline', '292d9fcccebb2e4872ecad9af866c92212682f97a98f767d55e52bcd3a3d7072', 'Loudest the moment it bursts'),
('performance_listening_notes', 1195, 'headline', 'f784a4ae3f47ddf83a4f8256a0f0c61fde8f26426a26f8662fbd35e71c8a1738', 'The longest scherzo'),
('performance_listening_notes', 1196, 'headline', '34e5125c5f724772ec7da3a9d480fab97a7d5c0795ee5091290326ad63f64a71', 'Two deeply hushed themes'),
('performance_listening_notes', 1197, 'headline', 'f72fa003b39891907c56b79426a354eff86694c6e401857000690ac18d7a5ec5', 'Shaped much like Chung'),
('performance_listening_notes', 1198, 'headline', '7de8dc364b3345666a9b65a06e2e399563186bf9bc1e948c0adfd4c86d623a30', 'A slightly slower pace'),
('performance_listening_notes', 1193, 'note', 'd41638476c07fad9615e099dd03f5b003d9258896aa2f7b3bb10b6c9f1ec2c9b', 'Passes quickly through the two opening questions, so the horn theme enters 2 to 3 seconds earlier than in the other two. It also sinks the quiet passage between the two horn themes less.'),
('performance_listening_notes', 1194, 'note', '870748eca00337daf7eedac8c740bd64fe6a53907a5e39f84bd79f665af1bef4', 'Plays loudest the moment the fanfare bursts out, then carries on a little below that up to the final chord. It doesn''t lower the two themes as softly as the other two do.'),
('performance_listening_notes', 1195, 'note', '05b4bb141774c8e976a72f5f3c782988bc5b8d2aaa83506b8f29c41791edb796', 'At 1 min 55 sec, it is nearly 10 seconds longer than the other two. It draws out the quiet passage between the two horn themes longer and softer.'),
('performance_listening_notes', 1196, 'note', '7c95306bf56e56360be196934c6e939e389859fb941aa2496673a1f6a043766f', 'Keeps the two themes the softest of the three, and drops lower once more just before the fanfare. That makes the contrast large when the fanfare bursts out.'),
('performance_listening_notes', 1197, 'note', 'd8ea7d972a86043746284a9353615a8bae3c7f8defa04dc0f6f13c0ec640d4e4', 'At 1 min 46 sec, it is almost the same as Chung in both length and shape. Only the opening question is drawn out about 3 seconds longer than Chung''s.'),
('performance_listening_notes', 1198, 'note', '8c0b4ad954f94a9400aa788733555b7b50be7a264dda89d5bd0f2f8f92df3233', 'Takes about 4 seconds longer than the other two over the same passage. It reaches near full volume at the fanfare, steps back once, and is loudest just before the final chord.');

UPDATE performance_sectors t
JOIN tmp_b5_new_sectors_english x
  ON x.tbl = 'performance_sectors' AND x.field = 'description' AND x.id = t.id
SET t.description_en = x.en
WHERE t.origin = 'seed' AND t.editor_locked = FALSE
  AND SHA2(t.description, 256) = x.ko_hash;

UPDATE sector_featured_pairs t
JOIN tmp_b5_new_sectors_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'title' AND x.id = t.sector_id
SET t.title_en = x.en
WHERE SHA2(t.title, 256) = x.ko_hash;

UPDATE sector_featured_pairs t
JOIN tmp_b5_new_sectors_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'note' AND x.id = t.sector_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) = x.ko_hash;

UPDATE performance_listening_notes t
JOIN tmp_b5_new_sectors_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'headline' AND x.id = t.performance_id
SET t.headline_en = x.en
WHERE SHA2(t.headline, 256) = x.ko_hash;

UPDATE performance_listening_notes t
JOIN tmp_b5_new_sectors_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'note' AND x.id = t.performance_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) = x.ko_hash;

DROP TEMPORARY TABLE tmp_b5_new_sectors_english;
