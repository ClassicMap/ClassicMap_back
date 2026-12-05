-- 발췌 끝 1차(202612049101, excerpt-ends-2026-12-04)로 범위가 바뀐 구간의 듣기 노트 영어를 새 한국어에 맞춘다.
-- 한국어 원문은 listening-notes-2026-10-02/notes.jsonl 을 적재기로 다시 넣어 바꾼다(적재기는 _en 칸을 쓰지 않는다).
-- 202612036002 와 같은 방식으로, 한국어가 옛 값이든 새 값이든 맞을 때만 영어를 넣는다. 두 번 넣어도 같다.
--   performance_sectors.description_en: 구간 111·166·186·230
--   sector_featured_pairs.title_en·note_en: 구간 111·166·186·230
--   performance_listening_notes.headline_en·note_en: 구간 105·111·166·186·230 의 연주

CREATE TEMPORARY TABLE tmp_excerpt_ends1_note_english (
    tbl VARCHAR(64) NOT NULL,
    id BIGINT NOT NULL,
    field VARCHAR(32) NOT NULL,
    old_hash CHAR(64) NOT NULL,
    new_hash CHAR(64) NOT NULL,
    en TEXT NOT NULL,
    PRIMARY KEY (tbl, field, id)
);
INSERT INTO tmp_excerpt_ends1_note_english (tbl, id, field, old_hash, new_hash, en) VALUES
('performance_listening_notes', 305, 'headline', '15f9d6fce1538b86087bbb69036a661db77c797b9bcb51d5e00a92255e7e2eed', 'fa7374925e6aa9f138b449c577cec8aed3f2fd1ff0fe2229b83c107fe63b6325', 'Saving it to the end'),
('performance_listening_notes', 305, 'note', '3680b827fba46378637d42d58af127123f6eff6da3394b377de0c87cfe1ffee9', '338d3e9b07a82dc0e29c62df4370bf54c584b06b91a55777d69016c6702b0e07', 'Reaches the loud sound 40 seconds later than Gergiev. It starts building again 30 seconds before the end and pushes to its loudest at the very end.'),
('performance_listening_notes', 306, 'note', 'f0a16272c635ed989ab78aa984825e1b8a6c14207d2886f554f4668c9a62b673', '791536ae4f1a23605012e11453d8e80a0b068c2d967d78987286d6771c85b52b', 'Plays the bassoon''s first note softer than the other two. It builds bit by bit for over a minute and already rises loud once 55 seconds before the end.'),
('performance_listening_notes', 307, 'note', 'ae06280051dda4606e26a4aaedaee1c68dd983dc840e172d19c1275d2efc8277', '21a64eed4cf89a9494a38c722c0d0ef4100fa54c576caf637b3459bfc64ecbe8', 'Opens the bassoon louder than the other two. It holds a similar level for over a minute, raises it once, then builds in a rush to its loudest in the last 20 seconds.'),
('performance_sectors', 111, 'description', 'c08576da2de238e7512c4eaaaf9baa5bbdd61fa0664857586579e663abee929f', '8da90b04fed90d415d823074c5513532a17ffef44d861448911c8a9d2fd0533b', 'The clarinet opens the piece by sliding up in a single sweep from a low trill. After that, the first theme flows in jazz style and the orchestra takes it up. In all three performances the loudest point comes 20 to 30 seconds before the end, and they differ in **how low they keep the music before that**.'),
('sector_featured_pairs', 111, 'note', '6a89739f960811bda114a5bb9ac5ef6fb09d7f44fad3a29e78a3cc592a017d05', 'fe4c3f80e19e6d31047ff6efaff02e6bc223d97f498b9c9af796e7749dbd0418', 'Bernstein raises the level a step from the middle on and builds further after that. Thibaudet keeps the middle low too and rises in one go 20 seconds before the end.'),
('performance_listening_notes', 323, 'note', 'eb144f74faf6af185dfb75ad126d860f2b12f8c54f7b6f1423cdbf2b8af1c6e6', 'b0a349a0d5005bfe1813be42ed39a9acabb73326fc2aa446f51c4ad15ba4d98b', 'Stays low for over a minute, then rises to its loudest in one move 20 seconds before the end. The loud passage passes more quickly than Bernstein''s.'),
('performance_listening_notes', 324, 'note', '1fbac80962992923553cfd7a2193a5c559ded3deb6eb411d755abcf6a270cc10', '2f00d1877b9ac713655f53ebb3df802128fec221ce9bf1b1ffbe2ec65b5f0659', 'At 1 min 47 sec, it is the longest of the three. From the middle section on it raises the volume a level and builds once more after that.'),
('performance_listening_notes', 325, 'note', '38324a76496c836edc500ef3a5d9de59cb29fe9d5bb8528b8229fec228a6556f', '1cbd012957a73425b3bda805fec42ead8829a2459e480b1d50d17f94c7296af8', 'Plays the clarinet''s first note softer than the other two. It also presses the middle low, and rises in one move only 20 seconds before the end.'),
('performance_sectors', 166, 'description', 'c7e96a68ee78f786c2dfd055d6a1efe5fafd70f447fe5b30bbd6e5fd3640c621', '91d08d0cf1c6fbb451a6d7e13f0297dbe21af06c804b79400e9a673ac1c83ad0', 'The overture opens with the clarinets, bassoons and horns softly singing the Pilgrims’ Chorus theme. Soon the strings overlay a sighing, undulating melody, and the Pilgrims’ theme rings out loudly through the full orchestra before sinking softly again. In all three performances the loudest point comes in the middle, and they differ in **how softly the first chorus is brought out**.'),
('sector_featured_pairs', 166, 'title', '5ba8f614e95ca78a6e9e3e64b09603a2bcc301990af214baf37959d91cf6945f', '5574d78370ba762116b5b8b8809349aaf9072e4642d43d7536ad43618833dbbd', 'Abbado Sustains, Nelsons Strikes Briefly'),
('sector_featured_pairs', 166, 'note', '366807e6d77d6e877a5805df5d6dd6fe9d3b7102f32b077019057a03a0954ea2', '148cc5e87261f02d0a04085a59129b8d7adfc6d74aa42c022139d9207214dbca', 'Abbado brings out the first chorale at the softest level and carries the loudest passage for nearly 50 seconds. Nelsons runs 21 seconds longer, yet sets down the loudest sound after about 15 seconds.'),
('performance_listening_notes', 486, 'note', '1aefb06f3e4b1e0ab6fcb60b5cf9af8df4198af130c354f89af50192647b8774', '8f6bf3ca59f636a741055f97feca58a18725a028712aafe110cfbbaa63e762d5', 'It builds the three early peaks evenly at a similar level. Only the last peak is raised a step and carried loudly for nearly 50 seconds, and the ending closes softly.'),
('performance_listening_notes', 487, 'note', '45fb3dcd2e379ca43c994e99ad66b51564a02041d6856f6434d50df1ad1729fc', '318aa23109970f4468419251fcf4527020eafde2209ed033ea53d76b15ba5f70', 'The opening chorale is brought out the softest of the three. It carries the loudest passage more than 30 seconds longer than Nelsons.'),
('performance_listening_notes', 488, 'headline', 'c322df489de13267424513bddc18001014427058aa9d5b2e1686a2ec4b974cef', 'a9750dababeffceef2bed225035536aa678f7259f0a164556fe7675fe0512552', 'Longest, with a brief climax'),
('performance_listening_notes', 488, 'note', 'a358cc6286a933cb3be03080d8183a3d06b7408aee74cd2defe9ea803bcd5165', '1f66ebe74720923f21dcc43b440e51aceb9732ecd3592dc27dc1b4eba9304e1d', 'At 5:01, it is 35 seconds longer than Jansons. It strikes the loudest sound more briefly than the other two and soon comes down.'),
('performance_sectors', 186, 'description', '1bd98b75f0fa4c34605556a362dd35b9809665b8f97a448786323014ed349b2d', 'c5d5c2325e3caf54a7487386e145a3f4c976684aa11e9baaf98ced85d401904c', 'The whole chorus that opens the Magnificat. The orchestra opens forcefully in D major, and the chorus sings the first phrase, “Magnificat anima mea.” In all three performances the chord that closes loudly at around two minutes is the loudest, and they differ in **how long they sustain loud playing before it**.'),
('sector_featured_pairs', 186, 'title', 'a8f0ea519a9731beb4a8743aebf1c0fc7494fefa8788330b892331d395dc4335', '507359a50b08f5ebaa463e50a2646bcfcba1492d5f3731c9e485e37080a8c37f', 'Maximum in the Middle, Only at the Closing Chord'),
('sector_featured_pairs', 186, 'note', '36528500d2905e6eeefc3cb301a7ccd3dbeab6f1ce2ac7d78da2cc1ae01348a9', 'e0cd5acab9021c6f7e4531605f4a22e63ff65d448f3b5d9b57353d6753d191dd', 'Schneider reaches nearly the maximum already in the middle and sustains it for a long time. Willens does not get near the maximum until the chord that closes loudly past the two-minute mark, and stays even.'),
('performance_listening_notes', 548, 'headline', 'a7e10fd564341dcca3d9a660081d30979cb626c77f68245b0d32839c0c7d08bd', 'e89cd622f51edf60d7daba680b2a93c170e1bef7775c1325f9eba9d5a378a0ea', 'Sinking before the closing chord'),
('performance_listening_notes', 548, 'note', 'dd58238794750b49eb64b0079bfb65fe0d748cc777c9734adb570aef3bd7ff98', '591563d838df97351a19e4e3e8eeea512fda8c4daf6e0073f9e982752bcac9a8', 'The first sound is the softest of the three. Just before the chord that closes loudly at around two minutes, it sinks to its smallest level, then rises all at once.'),
('performance_listening_notes', 549, 'headline', 'd94ddc889a2e01b8abc27ab634376d6c16ea6e084d485d9d926f46f845465880', 'ae2524ae1f969527fa329c1a74a4f7cfb4fc1eb6a481db86d48d7699300ebc23', 'Even up to the closing chord'),
('performance_listening_notes', 549, 'note', 'e3055541e2b906b11ba9febde9973690d17ba2de363e443a3c52f02a4653ef05', '91796b467fd136b8520db08418f846d2eeabbe88bd7993f5c9358f2065fec23b', 'It doesn''t reach near maximum until the chord that closes loudly past the two-minute mark, and continues evenly. The gap between quiet and loud is also smaller than with Rademann.'),
('performance_sectors', 230, 'description', 'e61f9d9feecaba41771aca7a23bfe58f79b6434d3e04dfd0279036c98f8f53f7', '544c692f8d8ca8f46f8acfef1dc50e841761a742723d5f49c03c836f7e75b237', 'The piece opens with an unaccompanied flute theme that slides down by semitones and returns. Harp and horns soon answer quietly, and the flute theme comes back over changing harmonies below. All three performances are loudest about 10 seconds before the end, and they differ in **how deeply they let the early part sink**.'),
('sector_featured_pairs', 230, 'note', '7eab29fd3c38b805326d100d4eb68c014a7985d65ec8fca0e54a3b45aa01d423', '673b6f277c76656b5a69818390c7d6122c872cde4e7ad28fa4e84a076933a91e', 'Abbado is 14 seconds shorter. Haitink sinks the early part the shallowest, while Abbado sinks the deepest and keeps things soft until the middle.'),
('performance_listening_notes', 678, 'note', 'c9b990ead1c2b33f966f88edf6274ec79521825128e813249e88c1116ba6078c', '111d9fa76a0f456b9622f5939c0b2a95cb0d39ffe4042f5908a6f305025a6326', 'At 2:05, it is 14 seconds longer than Abbado. The opening doesn''t sink as low as in the other two, and it builds for nearly 20 seconds up to the loudest point.'),
('performance_listening_notes', 679, 'note', '7afd38b51059261947d19c217c485dc2007780d2b4f6ad85a4021e9e00a6f2f9', 'ba68f69d7b3e4df64c42af99a53555617a000cb9f971c55407aa10032a78cd52', 'At 1:51, the shortest of the three. It sinks the lowest at the start and keeps the middle soft too.'),
('performance_listening_notes', 682, 'note', '12df6c0e9fe5c1bb91a39310ea6aca55fd10a11b29fde0a0377f7ac64dd438ec', '7c5acc9859fd3567e8a4033ef4f7428a3d4396b1fb4d4e9631b89525cb1c002f', 'The first flute is softer than in Haitink''s. After a deep pause early on, it steps up one level at a time to the loudest point.');

UPDATE performance_sectors t
JOIN tmp_excerpt_ends1_note_english x
  ON x.tbl = 'performance_sectors' AND x.field = 'description' AND x.id = t.id
SET t.description_en = x.en
WHERE t.origin = 'seed' AND t.editor_locked = FALSE
  AND SHA2(t.description, 256) IN (x.old_hash, x.new_hash);

UPDATE performance_listening_notes t
JOIN tmp_excerpt_ends1_note_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'headline' AND x.id = t.performance_id
SET t.headline_en = x.en
WHERE SHA2(t.headline, 256) IN (x.old_hash, x.new_hash);

UPDATE performance_listening_notes t
JOIN tmp_excerpt_ends1_note_english x
  ON x.tbl = 'performance_listening_notes' AND x.field = 'note' AND x.id = t.performance_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) IN (x.old_hash, x.new_hash);

UPDATE sector_featured_pairs t
JOIN tmp_excerpt_ends1_note_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'title' AND x.id = t.sector_id
SET t.title_en = x.en
WHERE SHA2(t.title, 256) IN (x.old_hash, x.new_hash);

UPDATE sector_featured_pairs t
JOIN tmp_excerpt_ends1_note_english x
  ON x.tbl = 'sector_featured_pairs' AND x.field = 'note' AND x.id = t.sector_id
SET t.note_en = x.en
WHERE SHA2(t.note, 256) IN (x.old_hash, x.new_hash);

DROP TEMPORARY TABLE tmp_excerpt_ends1_note_english;
