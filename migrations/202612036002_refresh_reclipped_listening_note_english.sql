-- 끝이 잘린 클립을 다시 자른 뒤(202612036001, reclip-2026-12-03) 고친 듣기 노트의 영어를 새 한국어에 맞춘다.
-- 한국어 원문은 listening-notes-2026-10-02/notes.jsonl 을 적재기로 다시 넣어 바꾼다(적재기는 _en 칸을 쓰지 않는다).
-- 202612032001 과 같은 방식으로, 한국어가 옛 값이든 새 값이든 맞을 때만 영어를 넣는다. 두 번 넣어도 같다.
--   performance_sectors.description_en: 3 (구간 69·159·199)
--   sector_featured_pairs.title_en·note_en: 구간 69
--   performance_listening_notes.headline_en·note_en: 연주 189·193·420·160·162
-- 구간 143 추천 비교는 문구를 바꾸지 않고 DRAFT 에서 되살리므로 영어도 그대로다.

CREATE TEMPORARY TABLE tmp_reclip_note_english (
    tbl VARCHAR(64) NOT NULL,
    id BIGINT NOT NULL,
    field VARCHAR(32) NOT NULL,
    old_hash CHAR(64) NOT NULL,
    new_hash CHAR(64) NOT NULL,
    en TEXT NOT NULL,
    PRIMARY KEY (tbl, field, id)
);
INSERT INTO tmp_reclip_note_english (tbl, id, field, old_hash, new_hash, en) VALUES
('performance_sectors', 69, 'description', '0df75ab1d0f1448c963b6403b2a8e2c444150422e45eb4d47231d526b5b43497', '6dc6fceedb7162101598cddcf3b5902e8ca2d641c39a270954ceeab79287fa51', 'The whole third movement, which begins with soft arpeggios that surge upward and collide with two loud chords. A second theme in G♯ minor follows soon after, and near the end the music halts briefly on a two-bar slow passage (Adagio) before closing on a very loud chord. One performance plays loudest more than a minute before the end, and two play **the closing passage loudest**.'),
('performance_sectors', 159, 'description', '20e7e08a67aa09ea94c0882a3d6b4b319273ed34cbbbb18c34031df41c430610', '27cfd837e947359fbaf597d2d44206b5cc1a0a4720c06794f79bd3fdeb53b480', 'A dance that three puppets, brought to life by the magician’s flute, suddenly perform in the middle of the fair. The piano drives chords within the orchestra and pulls along a folk-style melody, sinks softly once in the middle, and returns with the original energy. The three performances divide on **how deeply they sink the middle**.'),
('performance_sectors', 199, 'description', '5e62ec223af1fc3221755a5964b16b7c4eb874bcb7f2163d7ffb5902b339912c', '1cbad8cf56c4a3a88ccd29fc125a40bef2f885c5d0bb84d03e8e48742157acea', 'The first Promenade in Ravel''s orchestration: a solo trumpet states the walking theme and the brass answer in chords. The give-and-take of the original piano piece becomes a contrast between solo and ensemble, and the sound broadens as strings and woodwinds join. In all three performances the last chord is loudest, and the **tempo** differs, so the length ranges from 1:31 to 1:44.'),
('sector_featured_pairs', 69, 'title', '4221f4b182c42a51b6d6e86e7f93cf0c33372af54faa06301a298e80d9c95990', '7536cd868016794a703c41c2e0f2618a4a5f94114443e39fbd018b07b2b2c46a', 'Kissin Peaks a Minute Before the End, Pollini at the Very End'),
('sector_featured_pairs', 69, 'note', '6d2bb4e821f5cc91632638d0118eeb0b670ef3cddde74f0b909b36a70844eeb7', '608c708e47c7b33f561eaaea853621b21968549aab16230fd9f3a9e5ec81862d', 'Kissin plays loudest 1 min 15 sec before the end. Pollini sinks the two slow bars before the end more deeply and saves the loudest sound for the very end.'),
('performance_listening_notes', 189, 'headline', '11f9c83ec3ebe06705c02b32cab26743cbf07ff051c360234cdc9d7869cd1370', '8cc21811cd61547ba96c486cf30c5d92ee5b224d2b4567429e0ce0613c24771d', 'Deepest in the two slow bars'),
('performance_listening_notes', 189, 'note', '6728acf4ecc9d8956a3a675ad14ccfad04e8627239f5b2b4d065fb1f104ebfea', '31875b5631df53dca0609fa054dfa9985e3298e52c5aa8fbda6b95c730d27d22', 'Sinks the two slow bars before the end the deepest of the three. The loudest sound comes at the very end.'),
('performance_listening_notes', 193, 'headline', '9f1686346e299d9bce8e9a5b84684f664576c10dc0632bfb0596a639cb08e0df', 'cfed5f340ebb18e1e55889d05d3a5d9cadfecc58a8e3109822f789ef318c9a5d', 'All at once before the end'),
('performance_listening_notes', 193, 'note', '643387d2aaffdae3c1a1d510f622fc8bcbd89c04654f311dc28ed51700d9ef3b', '6a200f72b88bd984c9405cff5a12f52f3d1b4001c41cac667c3738e3d9ab6f04', 'Holds loud playing longer than the other two. Before the end it drops to its softest, then rises at once to its loudest.'),
('performance_listening_notes', 420, 'note', '717c90fb0d1981447bb6d21c2ace88c964c5997cae7228a66be568232c05232a', 'ea2f088d83aaa8766b29b4c54eb68effdca9f846e60a20645ab191d5543bf12e', 'At 1:53, it is 8 seconds shorter than Karajan and 18 seconds shorter than Abbado. It enters at near maximum from the first sound and rises to its loudest again at the end.'),
('performance_listening_notes', 160, 'note', '734dbe933afd28913a1c52616e5781f4d230b049f0ebe86bea910baeaf20edd3', '46c3d8de08b7cf26f88c1d7c06bc41eae09c17892c63bed2deb445d951a90d95', 'At 6 min 20 sec, it is 27 seconds longer than Thibaudet and 36 seconds longer than Bavouzet. It keeps the loud playing shorter than Thibaudet does, and sets the ending down the softest too.'),
('performance_listening_notes', 162, 'note', '8e9a9ff628e4a41b3d3865bd188afe21379b320b8c5b2eb7035a6a749e3d86fc', 'd948e7e6b5cc72d2282a28c88536a8122dc8d4cbd1d14ed8bed06b183aeb84cf', 'Alone in placing the climax at the very end. Its first sound is also louder than in the other two, and it builds the final return big and sustains it until 5 seconds before the end.');

UPDATE performance_sectors t
JOIN tmp_reclip_note_english x
  ON x.tbl = 'performance_sectors' AND x.field = 'description' AND x.id = t.id
SET t.description_en = x.en
WHERE t.origin = 'seed' AND t.editor_locked = FALSE
  AND SHA2(t.description, 256) IN (x.old_hash, x.new_hash);

UPDATE performance_listening_notes t
JOIN tmp_reclip_note_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'headline' AND x.id = t.performance_id
SET t.headline_en = x.en
WHERE SHA2(t.headline, 256) IN (x.old_hash, x.new_hash);

UPDATE performance_listening_notes t
JOIN tmp_reclip_note_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'note' AND x.id = t.performance_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) IN (x.old_hash, x.new_hash);

UPDATE sector_featured_pairs t
JOIN tmp_reclip_note_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'title' AND x.id = t.sector_id
SET t.title_en = x.en
WHERE SHA2(t.title, 256) IN (x.old_hash, x.new_hash);

UPDATE sector_featured_pairs t
JOIN tmp_reclip_note_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'note' AND x.id = t.sector_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) IN (x.old_hash, x.new_hash);

DROP TEMPORARY TABLE tmp_reclip_note_english;
