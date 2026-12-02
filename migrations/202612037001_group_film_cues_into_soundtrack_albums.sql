-- 글래스·나이먼·킬라르·멀리 '기타' 갈래의 영화 음악 큐를 사운드트랙 음반 단위로 묶는다(12/3).
-- 6차 음반 묶음(202611100210~0220)·#86 McQueen 과 같은 꼴: 음반이 한 줄 묶음 작품(type album, manual, 잠금)이
-- 되고 큐는 그 안 곡(piece_parts.linked_piece_id)이 된다. 갈래는 사운드트랙(screen/soundtrack).
-- 이미 영화 작품이 있으면(「영화 <디 아워스> 사운드트랙」 등) 새로 만들지 않고 그 안에 잇는다.
-- 큐 작품은 모두 잠겨 있어(editor_locked=1) 빈 칸만 채운다: 갈래·형식·연도는 NULL 일 때, part 의
-- linked_piece_id 는 NULL 일 때만. 곡 제목은 바꾸지 않는다. 다시 넣어도 같다.
-- 근거와 다시 만들기: seed_pipeline/curation/soundtrack-albums-2026-12-03/README.md

-- ===== 마이클 나이먼 · 영화 <가타카> 사운드트랙
-- 음반: Gattaca: Original Motion Picture Soundtrack (https://musicbrainz.org/release-group/cfd356d3-a158-3b8d-a33c-01ac0e9832c9)
-- 한국어 위키백과 「가타카」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <가타카> 사운드트랙', 'Gattaca: Original Motion Picture Soundtrack', 'album', 'screen', 'soundtrack', 1997, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <가타카> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18303 AND linked.composer_id = 280), 'musicbrainz:8d1b1b66-2c64-3111-933e-b358570abfaa', 1, NULL, 'The Morrow', 'The Morrow', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8d1b1b66-2c64-3111-933e-b358570abfaa'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18474 AND linked.composer_id = 280), 'musicbrainz:973437d6-2396-3978-b96d-37feb58ebcae', 2, NULL, 'God''s Hands', 'God''s Hands', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:973437d6-2396-3978-b96d-37feb58ebcae'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19176 AND linked.composer_id = 280), 'musicbrainz:c3abc524-612a-3f0f-a790-5877a0d4f541', 3, NULL, 'The One Moment', 'The One Moment', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c3abc524-612a-3f0f-a790-5877a0d4f541'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17135 AND linked.composer_id = 280), 'musicbrainz:44cb78de-ef07-3e73-9fc3-628409d598ab', 4, NULL, 'Traces', 'Traces', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:44cb78de-ef07-3e73-9fc3-628409d598ab'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18757 AND linked.composer_id = 280), 'musicbrainz:a8cbba53-912d-32ac-9d6a-b8311c947026', 5, NULL, 'The Arrival', 'The Arrival', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a8cbba53-912d-32ac-9d6a-b8311c947026'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17687 AND linked.composer_id = 280), 'musicbrainz:66499cb9-e6eb-3d28-8cf6-cdd589781ddd', 6, NULL, 'Becoming Jerome', 'Becoming Jerome', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:66499cb9-e6eb-3d28-8cf6-cdd589781ddd'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16462 AND linked.composer_id = 280), 'musicbrainz:1aa3ba82-14ac-3eeb-bc70-f5d84a790a6b', 7, NULL, 'Call Me Eugene', 'Call Me Eugene', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1aa3ba82-14ac-3eeb-bc70-f5d84a790a6b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17960 AND linked.composer_id = 280), 'musicbrainz:763aee8b-cb60-3772-9687-688196c5403e', 8, NULL, 'A Borrowed Ladder', 'A Borrowed Ladder', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:763aee8b-cb60-3772-9687-688196c5403e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19084 AND linked.composer_id = 280), 'musicbrainz:be507f82-65bb-31ab-b01d-48de94fbed10', 9, NULL, 'Further and Further', 'Further and Further', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:be507f82-65bb-31ab-b01d-48de94fbed10'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20082 AND linked.composer_id = 280), 'musicbrainz:fee9c9a5-825b-3aba-813d-fad4e739e792', 10, NULL, 'Not the Only One', 'Not the Only One', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fee9c9a5-825b-3aba-813d-fad4e739e792'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18497 AND linked.composer_id = 280), 'musicbrainz:987571ed-c3c3-358e-9f66-70bcc05988df', 11, NULL, 'Second Morrow', 'Second Morrow', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:987571ed-c3c3-358e-9f66-70bcc05988df'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:20bb3a29-514a-3a1a-82ec-fdd01e453753', 12, NULL, 'Impromptu for 12 Fingers (From Schubert''s "Impromptu in G-flat major, Op. 90 No. 3")', 'Impromptu for 12 Fingers (From Schubert''s "Impromptu in G-flat major, Op. 90 No. 3")', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:20bb3a29-514a-3a1a-82ec-fdd01e453753'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19314 AND linked.composer_id = 280), 'musicbrainz:ccdef343-bff4-3d0a-9992-b470c55d9d38', 13, NULL, 'The Crossing', 'The Crossing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ccdef343-bff4-3d0a-9992-b470c55d9d38'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18549 AND linked.composer_id = 280), 'musicbrainz:9bb2769f-ae29-3d02-a633-ea9730826bac', 14, NULL, 'It Must Be the Light', 'It Must Be the Light', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9bb2769f-ae29-3d02-a633-ea9730826bac'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18410 AND linked.composer_id = 280), 'musicbrainz:9338492a-ad59-3ecb-8c50-ac8a1d9d45c5', 15, NULL, 'Only a Matter of Time', 'Only a Matter of Time', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9338492a-ad59-3ecb-8c50-ac8a1d9d45c5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20004 AND linked.composer_id = 280), 'musicbrainz:f9c7a0c2-a5ae-38d3-9a2b-6befccb15a81', 16, NULL, 'I Thought You Wanted to Dance', 'I Thought You Wanted to Dance', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f9c7a0c2-a5ae-38d3-9a2b-6befccb15a81'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17467 AND linked.composer_id = 280), 'musicbrainz:58463be2-cf7f-3490-8cf6-901837b87273', 17, NULL, 'Irene''s Theme', 'Irene''s Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:58463be2-cf7f-3490-8cf6-901837b87273'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18683 AND linked.composer_id = 280), 'musicbrainz:a47ff668-ee54-3af6-b4ec-76c49e06a986', 18, NULL, 'Yourself for the Day', 'Yourself for the Day', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a47ff668-ee54-3af6-b4ec-76c49e06a986'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16111 AND linked.composer_id = 280), 'musicbrainz:072cff32-2343-3896-922a-26abbed28685', 19, NULL, 'Up Stairs', 'Up Stairs', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:072cff32-2343-3896-922a-26abbed28685'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17663 AND linked.composer_id = 280), 'musicbrainz:64b95dc0-5478-32ce-9084-73c11dbead2d', 20, NULL, 'Now That You''re Here', 'Now That You''re Here', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:64b95dc0-5478-32ce-9084-73c11dbead2d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19654 AND linked.composer_id = 280), 'musicbrainz:e378fed5-8c27-3cfe-a35f-f2b14d548fb2', 21, NULL, 'The Truth', 'The Truth', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e378fed5-8c27-3cfe-a35f-f2b14d548fb2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32867 AND linked.composer_id = 280), 'musicbrainz:2029f87a-cb62-3685-becb-7a8ffc7d0f8a', 22, NULL, 'The Other Side', 'The Other Side', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2029f87a-cb62-3685-becb-7a8ffc7d0f8a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18319 AND linked.composer_id = 280), 'musicbrainz:8e17a176-d96e-430d-baf4-93ae963c2ae5', 23, NULL, 'The Departure', 'The Departure', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8e17a176-d96e-430d-baf4-93ae963c2ae5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16562 AND linked.composer_id = 280), 'musicbrainz:21a48e08-952b-3075-9669-587b77ec95a1', 24, NULL, 'Irene / The Morrow', 'Irene / The Morrow', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <가타카> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:21a48e08-952b-3075-9669-587b77ec95a1'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16111, 16462, 16562, 17135, 17467, 17663, 17687, 17960, 18303, 18319, 18410, 18474, 18497, 18549, 18683, 18757, 19084, 19176, 19314, 19654, 20004, 20082, 32867) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <리버틴> 사운드트랙
-- 음반: The Libertine (https://musicbrainz.org/release-group/6b7e33b9-8eab-37ea-a844-17d9b4ee9a93)
-- 한국어 위키백과 「리버틴」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <리버틴> 사운드트랙', 'The Libertine (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2004, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <리버틴> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32850 AND linked.composer_id = 280), 'musicbrainz:da8c0e34-1ce7-4be1-94fb-7ec65407dff6', 1, NULL, 'History of the Insipid', 'History of the Insipid', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:da8c0e34-1ce7-4be1-94fb-7ec65407dff6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19597 AND linked.composer_id = 280), 'musicbrainz:e017ab11-d565-4fd7-9d44-8a60ac032601', 2, NULL, 'Upon Drinking in a Bowl', 'Upon Drinking in a Bowl', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e017ab11-d565-4fd7-9d44-8a60ac032601'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:c26d2fba-49d7-478f-98db-d2e2bc63457a', 3, NULL, 'Impromptu on an English Court', 'Impromptu on an English Court', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c26d2fba-49d7-478f-98db-d2e2bc63457a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32868 AND linked.composer_id = 280), 'musicbrainz:5c746bac-4eb6-42fb-a5aa-8a5e6815f90b', 4, NULL, 'Upon Nothing', 'Upon Nothing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5c746bac-4eb6-42fb-a5aa-8a5e6815f90b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17484 AND linked.composer_id = 280), 'musicbrainz:5971d183-bce2-40cc-ab31-b9b43caee9d0', 5, NULL, 'The Maimed Debauchee', 'The Maimed Debauchee', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5971d183-bce2-40cc-ab31-b9b43caee9d0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16492 AND linked.composer_id = 280), 'musicbrainz:1cc17d85-c2c6-44bb-9165-3349915e799d', 6, NULL, 'The Wish', 'The Wish', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1cc17d85-c2c6-44bb-9165-3349915e799d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19864 AND linked.composer_id = 280), 'musicbrainz:f276d663-e0e4-4975-bac4-763baf6427af', 7, NULL, 'The Submission', 'The Submission', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f276d663-e0e4-4975-bac4-763baf6427af'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32841 AND linked.composer_id = 280), 'musicbrainz:51061366-caa9-46db-96c1-741c2b09d801', 8, NULL, 'A Ramble in St. James''s Park', 'A Ramble in St. James''s Park', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:51061366-caa9-46db-96c1-741c2b09d801'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32866 AND linked.composer_id = 280), 'musicbrainz:5710542c-9fde-4bab-a565-f802bd93ba5a', 9, NULL, 'The Mistress', 'The Mistress', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5710542c-9fde-4bab-a565-f802bd93ba5a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19771 AND linked.composer_id = 280), 'musicbrainz:ece9fd81-aef7-4a8a-b6a7-4b4996fc4eee', 10, NULL, 'Signior Dildo', 'Signior Dildo', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ece9fd81-aef7-4a8a-b6a7-4b4996fc4eee'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32845 AND linked.composer_id = 280), 'musicbrainz:0ae2e380-ec8b-40b6-a400-ef11b4501a48', 11, NULL, 'Against Constancy', 'Against Constancy', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0ae2e380-ec8b-40b6-a400-ef11b4501a48'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32857 AND linked.composer_id = 280), 'musicbrainz:0f067484-2e4f-416c-a78c-2a3f573a04d2', 12, NULL, 'My Lord All-Pride', 'My Lord All-Pride', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0f067484-2e4f-416c-a78c-2a3f573a04d2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18128 AND linked.composer_id = 280), 'musicbrainz:812b1a96-71a6-49ea-a7ea-760bf41e1b3a', 13, NULL, 'The Imperfect Enjoyment', 'The Imperfect Enjoyment', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:812b1a96-71a6-49ea-a7ea-760bf41e1b3a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32843 AND linked.composer_id = 280), 'musicbrainz:ea364e12-7c33-450b-bcbf-623b20917811', 14, NULL, 'A Satire Against Reason', 'A Satire Against Reason', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ea364e12-7c33-450b-bcbf-623b20917811'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16094 AND linked.composer_id = 280), 'musicbrainz:0604f0f7-1216-4e06-b453-00f58b7bb518', 15, NULL, 'Rochester''s Farewell', 'Rochester''s Farewell', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0604f0f7-1216-4e06-b453-00f58b7bb518'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32842 AND linked.composer_id = 280), 'musicbrainz:54f6d9c9-87fa-4702-99f0-046f6c393d50', 16, NULL, 'A Satire Against Mankind', 'A Satire Against Mankind', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:54f6d9c9-87fa-4702-99f0-046f6c393d50'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17191 AND linked.composer_id = 280), 'musicbrainz:474dd249-f512-4610-b691-45a14915a523', 17, NULL, 'Upon Leaving His Mistress', 'Upon Leaving His Mistress', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <리버틴> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:474dd249-f512-4610-b691-45a14915a523'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16094, 16492, 17191, 17484, 18128, 19597, 19771, 19864, 32841, 32842, 32843, 32845, 32850, 32857, 32866, 32868) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <The Cold Room> 사운드트랙
-- 음반: The Cold Room (https://musicbrainz.org/release-group/91eeae3b-7ea6-3564-a90e-b54cd64ad5f2)
-- 1984년 영화, 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <The Cold Room> 사운드트랙', 'The Cold Room (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1984, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <The Cold Room> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32854 AND linked.composer_id = 280), 'musicbrainz:a09563d5-39f0-40fe-b010-15a60d9be7ba', 1, NULL, 'Main Theme', 'Main Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a09563d5-39f0-40fe-b010-15a60d9be7ba'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19643 AND linked.composer_id = 280), 'musicbrainz:e284426d-326a-41b7-b1d1-47c8ebcf68b7', 2, NULL, 'The Nightmare Begins', 'The Nightmare Begins', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e284426d-326a-41b7-b1d1-47c8ebcf68b7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16063 AND linked.composer_id = 280), 'musicbrainz:04631b69-fd2d-42d2-9427-26c6c3345dc3', 3, NULL, 'The Closet', 'The Closet', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:04631b69-fd2d-42d2-9427-26c6c3345dc3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19503 AND linked.composer_id = 280), 'musicbrainz:d984c921-5287-421e-8a38-fbc4582a03d0', 4, NULL, 'Sorcerer', 'Sorcerer', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d984c921-5287-421e-8a38-fbc4582a03d0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19572 AND linked.composer_id = 280), 'musicbrainz:de5264b1-67d8-4110-b375-d652103cfb32', 5, NULL, 'Sounds of the Night', 'Sounds of the Night', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:de5264b1-67d8-4110-b375-d652103cfb32'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16322 AND linked.composer_id = 280), 'musicbrainz:1310ecc5-d020-4457-b4f4-a7c39d7f1c62', 6, NULL, 'Her Man Awaits', 'Her Man Awaits', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1310ecc5-d020-4457-b4f4-a7c39d7f1c62'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18168 AND linked.composer_id = 280), 'musicbrainz:846f352b-732a-4853-9eb1-db650be12ae8', 7, NULL, 'Ghosts of the Past', 'Ghosts of the Past', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:846f352b-732a-4853-9eb1-db650be12ae8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19064 AND linked.composer_id = 280), 'musicbrainz:bd2061ea-577c-4355-ba9b-90e68616cc75', 8, NULL, 'The Damned', 'The Damned', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bd2061ea-577c-4355-ba9b-90e68616cc75'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17635 AND linked.composer_id = 280), 'musicbrainz:62fe0287-d640-4cdb-a6a1-2cac2e983fcc', 9, NULL, 'Thoughtful', 'Thoughtful', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:62fe0287-d640-4cdb-a6a1-2cac2e983fcc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16944 AND linked.composer_id = 280), 'musicbrainz:38c17c12-77f2-4d67-b472-878f75e47524', 10, NULL, 'Spectral Movements', 'Spectral Movements', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:38c17c12-77f2-4d67-b472-878f75e47524'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:a3919133-cfec-4da4-a489-071e1a120e7a', 11, NULL, 'Macabre Piano', 'Macabre Piano', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a3919133-cfec-4da4-a489-071e1a120e7a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18169 AND linked.composer_id = 280), 'musicbrainz:8479fc10-c73c-4694-abae-ce649ee4772f', 12, NULL, 'A Cold Spot', 'A Cold Spot', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8479fc10-c73c-4694-abae-ce649ee4772f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17654 AND linked.composer_id = 280), 'musicbrainz:6439af7b-c794-4bfa-94bf-bfc780ec9347', 13, NULL, 'Red Drum', 'Red Drum', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6439af7b-c794-4bfa-94bf-bfc780ec9347'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32846 AND linked.composer_id = 280), 'musicbrainz:84647e88-2e82-4e62-b6db-36553beee324', 14, NULL, 'Chase', 'Chase', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:84647e88-2e82-4e62-b6db-36553beee324'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19829 AND linked.composer_id = 280), 'musicbrainz:f08f7210-d3d5-4a17-a8d5-e98d0b4a68ae', 15, NULL, 'The Nightmare Ends', 'The Nightmare Ends', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f08f7210-d3d5-4a17-a8d5-e98d0b4a68ae'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16454 AND linked.composer_id = 280), 'musicbrainz:1a2d43ee-4292-4025-92c0-e6b9c1c841c8', 16, NULL, 'Main Theme - Reprise', 'Main Theme - Reprise', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Cold Room> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1a2d43ee-4292-4025-92c0-e6b9c1c841c8'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16063, 16322, 16454, 16944, 17635, 17654, 18168, 18169, 19064, 19503, 19572, 19643, 19829, 32846, 32854) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <차례로 익사시키기> 사운드트랙
-- 음반: Drowning by Numbers (https://musicbrainz.org/release-group/d676427f-a288-3329-af1c-9acb993e70dc)
-- 한국어 위키백과 「차례로 익사시키기」, 모음집 「The Nyman/Greenaway Soundtracks」가 아닌 1988 원래 음반
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <차례로 익사시키기> 사운드트랙', 'Drowning by Numbers (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1988, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <차례로 익사시키기> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 26020 AND linked.composer_id = 280), 'musicbrainz:992621d3-c236-4a85-b75f-88c547e232e0', 1, NULL, 'Trysting Fields', 'Trysting Fields', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:992621d3-c236-4a85-b75f-88c547e232e0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 15893 AND linked.composer_id = 280), 'musicbrainz:95a0d31f-0e4d-4472-b64a-f86a33112dba', 2, NULL, 'Sheep and Tides', 'Sheep and Tides', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:95a0d31f-0e4d-4472-b64a-f86a33112dba'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17971 AND linked.composer_id = 280), 'musicbrainz:773b2309-7ddb-4ebb-bcfc-50395d39c2e6', 3, NULL, 'Great Death Game', 'Great Death Game', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:773b2309-7ddb-4ebb-bcfc-50395d39c2e6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16117 AND linked.composer_id = 280), 'musicbrainz:0770f5f4-e000-4014-aa7f-5bfffa4c5541', 4, NULL, 'Drowning by Number 3', 'Drowning by Number 3', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0770f5f4-e000-4014-aa7f-5bfffa4c5541'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32870 AND linked.composer_id = 280), 'musicbrainz:be5e84a4-7166-444d-b3c2-c96c9764e979', 5, NULL, 'Wheelbarrow Walk', 'Wheelbarrow Walk', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:be5e84a4-7166-444d-b3c2-c96c9764e979'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18364 AND linked.composer_id = 280), 'musicbrainz:90140f0b-9869-4cec-87e1-2ed63a546814', 6, NULL, 'Dead Man''s Catch', 'Dead Man''s Catch', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:90140f0b-9869-4cec-87e1-2ed63a546814'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32848 AND linked.composer_id = 280), 'musicbrainz:d2400f4e-9a0d-452b-86bf-5cda8f5b349b', 7, NULL, 'Drowning by Number 2', 'Drowning by Number 2', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d2400f4e-9a0d-452b-86bf-5cda8f5b349b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16281 AND linked.composer_id = 280), 'musicbrainz:10e539c1-5ab2-4ff7-b12f-0317c6dfb428', 8, NULL, 'Bees in Trees', 'Bees in Trees', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:10e539c1-5ab2-4ff7-b12f-0317c6dfb428'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:eb555d88-9cd2-4ac7-89a8-843f81d22249', 9, NULL, 'Fish Beach', 'Fish Beach', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:eb555d88-9cd2-4ac7-89a8-843f81d22249'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19465 AND linked.composer_id = 280), 'musicbrainz:d6ecf5c3-27e8-445c-b8f5-f8c73a15c32f', 10, NULL, 'Wedding Tango', 'Wedding Tango', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d6ecf5c3-27e8-445c-b8f5-f8c73a15c32f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18247 AND linked.composer_id = 280), 'musicbrainz:8a122f68-d51a-464a-a735-7692e8135e6f', 11, NULL, 'Crematorium Conspiracy', 'Crematorium Conspiracy', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8a122f68-d51a-464a-a735-7692e8135e6f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 15894 AND linked.composer_id = 280), 'musicbrainz:debd2c25-b259-427b-a710-553dfc5c7554', 12, NULL, 'Knowing the Ropes', 'Knowing the Ropes', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:debd2c25-b259-427b-a710-553dfc5c7554'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 15895 AND linked.composer_id = 280), 'musicbrainz:d4f4693d-a00c-4774-a6e7-7f387026112a', 13, NULL, 'Endgame', 'Endgame', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <차례로 익사시키기> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d4f4693d-a00c-4774-a6e7-7f387026112a'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (15893, 15894, 15895, 16117, 16281, 17971, 18247, 18364, 19465, 26020, 32848, 32870) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · The Commissar Vanishes / The Fall of Icarus
-- 음반: The Commissar Vanishes / The Fall of Icarus (https://musicbrainz.org/release-group/8ff2c773-0b03-3360-af8a-887a2a6f75d4)
-- MB 사운드트랙 음반(IMDb tt0104223), 위키데이터 영화 항목 없어 음반 원제
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, 'The Commissar Vanishes / The Fall of Icarus', 'The Commissar Vanishes / The Fall of Icarus (Original Soundtrack)', 'album', 'screen', 'soundtrack', NULL, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = 'The Commissar Vanishes / The Fall of Icarus'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16613 AND linked.composer_id = 280), 'musicbrainz:2540bae9-4abb-4f0d-ba9e-aacdb720224a', 1, NULL, 'Earth in Turmoil', 'Earth in Turmoil', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2540bae9-4abb-4f0d-ba9e-aacdb720224a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18694 AND linked.composer_id = 280), 'musicbrainz:a508dbc3-0b58-45e7-8ffa-0bf6102d802d', 2, NULL, 'Jealousy and Revenge', 'Jealousy and Revenge', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a508dbc3-0b58-45e7-8ffa-0bf6102d802d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16382 AND linked.composer_id = 280), 'musicbrainz:16830dd4-fe93-4687-8834-0496d88a0c92', 3, NULL, 'Look for an Enemy!', 'Look for an Enemy!', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:16830dd4-fe93-4687-8834-0496d88a0c92'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18198 AND linked.composer_id = 280), 'musicbrainz:86a0197f-25f5-4332-96fc-dcd0e11a7ac4', 4, NULL, 'Ordinary Citizens', 'Ordinary Citizens', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:86a0197f-25f5-4332-96fc-dcd0e11a7ac4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16979 AND linked.composer_id = 280), 'musicbrainz:3b6620b8-02f2-43f6-83d3-e2bafc2bde83', 5, NULL, 'A Swift Exit', 'A Swift Exit', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3b6620b8-02f2-43f6-83d3-e2bafc2bde83'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17719 AND linked.composer_id = 280), 'musicbrainz:680ae92a-674e-417a-9480-fd146f980354', 6, NULL, 'Disaster', 'Disaster', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:680ae92a-674e-417a-9480-fd146f980354'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18698 AND linked.composer_id = 280), 'musicbrainz:a545cabb-7184-4bd0-9b9f-2018ad5c2c71', 7, NULL, 'Wings', 'Wings', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a545cabb-7184-4bd0-9b9f-2018ad5c2c71'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16533 AND linked.composer_id = 280), 'musicbrainz:1fbc6455-ed46-401b-8f7e-d403b59939ed', 8, NULL, 'Walls', 'Walls', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1fbc6455-ed46-401b-8f7e-d403b59939ed'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17947 AND linked.composer_id = 280), 'musicbrainz:75763c56-b72a-4b20-b3b4-520156bb89e7', 9, NULL, 'Water', 'Water', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:75763c56-b72a-4b20-b3b4-520156bb89e7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32869 AND linked.composer_id = 280), 'musicbrainz:be35f937-b75e-49a5-8735-37ab23239eac', 10, NULL, 'Utopia', 'Utopia', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = 'The Commissar Vanishes / The Fall of Icarus' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:be35f937-b75e-49a5-8735-37ab23239eac'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16382, 16533, 16613, 16979, 17719, 17947, 18198, 18694, 18698, 32869) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <The Ogre> 사운드트랙
-- 음반: The Ogre (https://musicbrainz.org/release-group/e9b84708-632a-33a8-aae9-3f0d3b0c8912)
-- 폴커 슐뢴도르프 「Der Unhold」, 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <The Ogre> 사운드트랙', 'The Ogre (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1996, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <The Ogre> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32852 AND linked.composer_id = 280), 'musicbrainz:3a7e24eb-51ca-4013-924d-ac9edc206a2d', 1, NULL, 'Knights at School', 'Knights at School', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3a7e24eb-51ca-4013-924d-ac9edc206a2d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32847 AND linked.composer_id = 280), 'musicbrainz:0ec9f2bf-2415-414f-b8a2-b757db3faf89', 2, NULL, 'Child Bearer', 'Child Bearer', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0ec9f2bf-2415-414f-b8a2-b757db3faf89'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:7f51911a-5a2d-4671-aa5c-c43c222ef7d5', 3, NULL, 'Abel''s Fate', 'Abel''s Fate', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7f51911a-5a2d-4671-aa5c-c43c222ef7d5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32855 AND linked.composer_id = 280), 'musicbrainz:ad099f43-2f43-4cf1-8648-4a621ef7f2bc', 4, NULL, 'Meeting the Moose', 'Meeting the Moose', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ad099f43-2f43-4cf1-8648-4a621ef7f2bc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32853 AND linked.composer_id = 280), 'musicbrainz:91753406-d20c-41f8-8b0e-564d011b07df', 5, NULL, 'Magic Forest', 'Magic Forest', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:91753406-d20c-41f8-8b0e-564d011b07df'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32851 AND linked.composer_id = 280), 'musicbrainz:3d486153-d109-40e3-8617-aee851e14f88', 6, NULL, 'Into the Woods', 'Into the Woods', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3d486153-d109-40e3-8617-aee851e14f88'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:6beec252-d863-4e83-939e-6ee38301cad5', 7, NULL, 'Goering''s Hunting Party', 'Goering''s Hunting Party', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6beec252-d863-4e83-939e-6ee38301cad5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:09b6e528-693c-491d-8e10-cb708b5504c1', 8, NULL, 'Goering''s Gotterdammerung', 'Goering''s Gotterdammerung', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:09b6e528-693c-491d-8e10-cb708b5504c1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:0f865c39-3e90-4961-9609-4a09311473b0', 9, NULL, 'Masuria', 'Masuria', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0f865c39-3e90-4961-9609-4a09311473b0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:c7d0cd1a-fb49-4b1c-8eac-8296f42944e4', 10, NULL, 'Abel''s List', 'Abel''s List', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c7d0cd1a-fb49-4b1c-8eac-8296f42944e4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:0ee5cf25-76d1-4674-a163-44f695ccc033', 11, NULL, 'Beware of the Ogre', 'Beware of the Ogre', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0ee5cf25-76d1-4674-a163-44f695ccc033'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:25af85a2-d046-446f-be17-751c92261bdf', 12, NULL, 'Death Marches', 'Death Marches', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:25af85a2-d046-446f-be17-751c92261bdf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:318e87e6-14fd-4f9f-86f7-5e4e0136dee2', 13, NULL, 'Night Moves', 'Night Moves', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:318e87e6-14fd-4f9f-86f7-5e4e0136dee2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:5c937ba8-dc76-43d6-a9c8-637bd19b1cd0', 14, NULL, 'Adel''s Revolt', 'Adel''s Revolt', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5c937ba8-dc76-43d6-a9c8-637bd19b1cd0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32844 AND linked.composer_id = 280), 'musicbrainz:c27eff51-3eb9-47d7-ad3a-a2b56d34b2f8', 15, NULL, 'Abel Carries Ephraim', 'Abel Carries Ephraim', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c27eff51-3eb9-47d7-ad3a-a2b56d34b2f8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:428e304c-eed4-43c2-98f6-1c20ca90ceac', 16, NULL, 'End Titles', 'End Titles', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <The Ogre> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:428e304c-eed4-43c2-98f6-1c20ca90ceac'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (32844, 32847, 32851, 32852, 32853, 32855) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화음악 <The Draughtman’s Contract>
-- 음반: The Draughtsman’s Contract (https://musicbrainz.org/release-group/86fd1b5f-5711-3949-b178-521c8ae8eccb)
-- 이미 있는 「영화음악 <The Draughtman’s Contract>」(part 1개)에 잇기, 모음집이 아닌 1982 원래 음반
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 19093 AND piece.composer_id = 280 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE pieces piece SET piece.composition_year = 1982
WHERE piece.id = 19093 AND piece.composer_id = 280 AND piece.composition_year IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32858 AND linked.composer_id = 280), 'piece:32858', 2, NULL, 'Queen of the Night', 'Queen of the Night', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19093 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:32858'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32865 AND linked.composer_id = 280), 'piece:32865', 3, NULL, 'The Disposition of the Linen', 'The Disposition of the Linen', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19093 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:32865'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17838 AND linked.composer_id = 280), 'piece:17838', 4, NULL, 'A Watery Death', 'A Watery Death', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19093 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:17838'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17042 AND linked.composer_id = 280), 'piece:17042', 5, NULL, 'The Garden Is Becoming a Robe Room', 'The Garden Is Becoming a Robe Room', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19093 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:17042'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18173 AND linked.composer_id = 280), 'piece:18173', 6, NULL, 'Bravura in the Face of Grief', 'Bravura in the Face of Grief', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19093 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:18173'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (17042, 17838, 18173, 32858, 32865) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화음악 <The Cook, The Thief, His Wife and Her Lover>
-- 음반: The Cook the Thief His Wife & Her Lover (https://musicbrainz.org/release-group/104e176c-d2ee-396b-9f21-2f602fc17a3b)
-- 이미 있는 「영화음악 <The Cook, The Thief, His Wife and Her Lover>」(part 1개)에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 18496 AND piece.composer_id = 280 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE pieces piece SET piece.composition_year = 1989
WHERE piece.id = 18496 AND piece.composer_id = 280 AND piece.composition_year IS NULL;

UPDATE piece_parts part
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 32856 AND linked.composer_id = 280)
WHERE part.id = 54551 AND part.piece_id = 18496 AND part.linked_piece_id IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17998 AND linked.composer_id = 280), 'piece:17998', 2, NULL, 'Miserere Paraphrase', 'Miserere Paraphrase', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 18496 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:17998'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19513 AND linked.composer_id = 280), 'piece:19513', 3, NULL, 'Miserere', 'Miserere', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 18496 AND p.composer_id = 280
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:19513'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (17998, 19513, 32856) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <동물원> 사운드트랙
-- 음반: A Zed and Two Noughts (https://musicbrainz.org/release-group/bc1c666e-5d8a-3904-a3ac-1d5343875f4e)
-- 한국어 위키백과 「동물원 (영화)」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <동물원> 사운드트랙', 'A Zed & Two Noughts (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1985, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <동물원> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17253 AND linked.composer_id = 280), 'musicbrainz:4afcf58f-3907-4b09-a77d-ef53bf9a5022', 1, NULL, 'Time Lapse', 'Time Lapse', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <동물원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4afcf58f-3907-4b09-a77d-ef53bf9a5022'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18202 AND linked.composer_id = 280), 'piece:18202', 2, NULL, 'Vermeer''s Wife', 'Vermeer''s Wife', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <동물원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'piece:18202'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (17253, 18202) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <사랑의 슬픔 애수> 사운드트랙
-- 음반: The End of the Affair (https://musicbrainz.org/release-group/d75f49b2-752a-3c95-a0e8-2fd6dc97dace)
-- 한국어 위키백과 「사랑의 슬픔 애수」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <사랑의 슬픔 애수> 사운드트랙', 'The End of the Affair (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1999, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <사랑의 슬픔 애수> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 15901 AND linked.composer_id = 280), 'musicbrainz:53fd8d89-8bba-4a9e-b524-501de526b5f8', 1, NULL, 'Diary of Hate', 'Diary of Hate', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <사랑의 슬픔 애수> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:53fd8d89-8bba-4a9e-b524-501de526b5f8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16202 AND linked.composer_id = 280), 'musicbrainz:0c9e0a87-24b6-4522-a512-ee735189f7ad', 2, NULL, 'Diary of Love', 'Diary of Love', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <사랑의 슬픔 애수> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0c9e0a87-24b6-4522-a512-ee735189f7ad'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (15901, 16202) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 영화 <Practical Magic> 사운드트랙
-- 음반: Practical Magic: Music From the Motion Picture (https://musicbrainz.org/release-group/3837b592-d7ab-3120-9d75-74f8780089c0)
-- 여러 작곡가 음반에서 나이먼 곡 두 곡(나이먼이 처음 맡았다가 바뀐 영화), 한국어 문서 근거 못 찾음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Practical Magic> 사운드트랙', 'Practical Magic: Music From the Motion Picture', 'album', 'screen', 'soundtrack', 1998, 'manual', 1
FROM composers c
WHERE c.id = 280
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Practical Magic> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18281 AND linked.composer_id = 280), 'musicbrainz:8c2cecef-a0b5-4d5a-8c1a-6fd77590ae9f', 1, NULL, 'Convening the Coven', 'Convening the Coven', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <Practical Magic> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8c2cecef-a0b5-4d5a-8c1a-6fd77590ae9f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18335 AND linked.composer_id = 280), 'musicbrainz:8edfe574-ef49-4721-a760-5957b418a4e5', 2, NULL, 'Maria Owens', 'Maria Owens', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 280 AND p.title = '영화 <Practical Magic> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8edfe574-ef49-4721-a760-5957b418a4e5'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (18281, 18335) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · Prospero’s Books
-- 음반: Prospero’s Books (https://musicbrainz.org/release-group/5e5d0e85-7aa0-3981-b0bb-7b85489c1460)
-- 이미 있는 「Prospero’s Books」(part 14개)에서 같은 이름 part 에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 17627 AND piece.composer_id = 280 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE piece_parts part
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 19697 AND linked.composer_id = 280)
WHERE part.id = 28827 AND part.piece_id = 17627 AND part.linked_piece_id IS NULL;

UPDATE piece_parts part
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 19544 AND linked.composer_id = 280)
WHERE part.id = 31058 AND part.piece_id = 17627 AND part.linked_piece_id IS NULL;

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (19544, 19697) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 마이클 나이먼 · 묶지 않음(곡 하나): The Claim (https://musicbrainz.org/release-group/df0a4e7d-8979-3182-bf1f-be9ffda075bc)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (19120) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화음악 <Le roi et l'oiseau>
-- 음반: Le Roi et l'Oiseau (https://musicbrainz.org/release-group/b4f44ebf-1ac4-3dc3-8088-80ca9334a2eb)
-- 이미 있는 「영화음악 <Le roi et l'oiseau>」(part 1개) 뒤에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 19166 AND piece.composer_id = 290 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE pieces piece SET piece.composition_year = 1980
WHERE piece.id = 19166 AND piece.composer_id = 290 AND piece.composition_year IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16694 AND linked.composer_id = 290), 'musicbrainz:2a1365bf-db45-4119-b458-a551adb97da6', 2, NULL, 'Les Appartements secrets', 'Les Appartements secrets', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2a1365bf-db45-4119-b458-a551adb97da6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16669 AND linked.composer_id = 290), 'musicbrainz:2872b992-383d-429b-af69-9aebd156731d', 3, NULL, 'La Chasse à l''oiseau', 'La Chasse à l''oiseau', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2872b992-383d-429b-af69-9aebd156731d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17030 AND linked.composer_id = 290), 'musicbrainz:3de44eb0-77cc-40d5-8da2-49ac126a58b3', 4, NULL, 'Le Petit Clown', 'Le Petit Clown', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3de44eb0-77cc-40d5-8da2-49ac126a58b3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19347 AND linked.composer_id = 290), 'musicbrainz:cf69bda6-24a1-4dad-843c-3094152363b7', 5, NULL, 'Les deux Rois', 'Les deux Rois', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cf69bda6-24a1-4dad-843c-3094152363b7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19647 AND linked.composer_id = 290), 'musicbrainz:e2abb28c-e9a1-45ec-94a3-77831bb4e548', 6, NULL, 'Les Grands Ateliers du Roi', 'Les Grands Ateliers du Roi', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e2abb28c-e9a1-45ec-94a3-77831bb4e548'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16008 AND linked.composer_id = 290), 'musicbrainz:017f0067-d20a-49e4-9308-4c0f169b51a1', 7, NULL, 'La Bergère et le ramoneur', 'La Bergère et le ramoneur', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:017f0067-d20a-49e4-9308-4c0f169b51a1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16312 AND linked.composer_id = 290), 'musicbrainz:1289638f-adc9-4dd7-aadd-9905da76c4a2', 8, NULL, 'Le Portrait du Roi', 'Le Portrait du Roi', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1289638f-adc9-4dd7-aadd-9905da76c4a2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17348 AND linked.composer_id = 290), 'musicbrainz:52145883-2bc5-4559-a856-4eb8ce396068', 9, NULL, 'L''Escalier aux cent-mille marches', 'L''Escalier aux cent-mille marches', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:52145883-2bc5-4559-a856-4eb8ce396068'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19207 AND linked.composer_id = 290), 'musicbrainz:c5c172b3-b77b-4304-b3e8-f83fe0862690', 10, NULL, 'La Marche nuptiale', 'La Marche nuptiale', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c5c172b3-b77b-4304-b3e8-f83fe0862690'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19069 AND linked.composer_id = 290), 'musicbrainz:bd6e82b8-f389-4895-9084-7e6eb9ec6e81', 11, NULL, 'Carillon', 'Carillon', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bd6e82b8-f389-4895-9084-7e6eb9ec6e81'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17004 AND linked.composer_id = 290), 'musicbrainz:3cac9cb3-aa20-4875-a476-67e7d4ce768c', 12, NULL, 'La Complainte de l''aveugle', 'La Complainte de l''aveugle', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3cac9cb3-aa20-4875-a476-67e7d4ce768c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19542 AND linked.composer_id = 290), 'musicbrainz:dc234c9d-a95b-45ad-87b7-4fb28bf61dc8', 13, NULL, 'La Révolte des fauves', 'La Révolte des fauves', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dc234c9d-a95b-45ad-87b7-4fb28bf61dc8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18764 AND linked.composer_id = 290), 'musicbrainz:a9537337-4250-469a-b150-dd3dd27c4df2', 14, NULL, 'La Fin du grand automate', 'La Fin du grand automate', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a9537337-4250-469a-b150-dd3dd27c4df2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33237 AND linked.composer_id = 290), 'musicbrainz:323090d0-9777-460b-b8cb-8c59a58c1622', 15, NULL, 'Épilogue', 'Épilogue', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:323090d0-9777-460b-b8cb-8c59a58c1622'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17203 AND linked.composer_id = 290), 'musicbrainz:47f05144-5ac2-4152-b511-0380fb21d89f', 16, NULL, 'Générique fin', 'Générique fin', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:47f05144-5ac2-4152-b511-0380fb21d89f'
);

UPDATE piece_parts part
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 33239 AND linked.composer_id = 290)
WHERE part.id = 30899 AND part.piece_id = 19166 AND part.linked_piece_id IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17380 AND linked.composer_id = 290), 'musicbrainz:53c887a8-f67b-4de0-beac-54dd109cb0f2', 17, NULL, 'La Table tournante', 'La Table tournante', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:53c887a8-f67b-4de0-beac-54dd109cb0f2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18097 AND linked.composer_id = 290), 'musicbrainz:7e9f8242-123d-452c-b36f-1f55028b1d33', 18, NULL, 'Le Fou du Roi', 'Le Fou du Roi', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 19166 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7e9f8242-123d-452c-b36f-1f55028b1d33'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16008, 16312, 16669, 16694, 17004, 17030, 17203, 17348, 17380, 18097, 18764, 19069, 19207, 19347, 19542, 19647, 33237, 33239) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화 <나인스 게이트> 사운드트랙
-- 음반: The Ninth Gate (https://musicbrainz.org/release-group/8454f6e1-d6f8-3f97-b4c0-4ba1c98164d5)
-- 한국어 위키백과 「나인스 게이트」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <나인스 게이트> 사운드트랙', 'The Ninth Gate (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1999, 'manual', 1
FROM composers c
WHERE c.id = 290
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <나인스 게이트> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:27ae5443-3383-423b-b5a3-35319cb09acc', 1, NULL, 'Vocalise – Theme From the Ninth Gate', 'Vocalise – Theme From the Ninth Gate', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:27ae5443-3383-423b-b5a3-35319cb09acc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33241 AND linked.composer_id = 290), 'musicbrainz:9dd2d3fd-f945-48f3-9e18-2262a668fcc9', 2, NULL, 'Opening Titles', 'Opening Titles', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9dd2d3fd-f945-48f3-9e18-2262a668fcc9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19637 AND linked.composer_id = 290), 'musicbrainz:e22f891c-238f-4d3f-90b2-779944a42278', 3, NULL, 'Corso', 'Corso', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e22f891c-238f-4d3f-90b2-779944a42278'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20039 AND linked.composer_id = 290), 'musicbrainz:fbe6dc9e-73d3-4ccb-bf1d-889f8ca6c3b2', 4, NULL, 'Bernie Is Dead', 'Bernie Is Dead', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fbe6dc9e-73d3-4ccb-bf1d-889f8ca6c3b2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19407 AND linked.composer_id = 290), 'musicbrainz:d2f43ddb-5a0d-4745-9af6-1a8d78b7b705', 5, NULL, 'Liana', 'Liana', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d2f43ddb-5a0d-4745-9af6-1a8d78b7b705'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16078 AND linked.composer_id = 290), 'musicbrainz:0529b6b2-b822-4174-a63f-bebf6cd3b509', 6, NULL, 'Plane to Spain', 'Plane to Spain', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0529b6b2-b822-4174-a63f-bebf6cd3b509'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19396 AND linked.composer_id = 290), 'musicbrainz:d26a66a7-234b-4467-954d-dadd521c2a43', 7, NULL, 'The Motorbike', 'The Motorbike', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d26a66a7-234b-4467-954d-dadd521c2a43'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20033 AND linked.composer_id = 290), 'musicbrainz:fbaaa584-a37f-489e-9898-5b14dc0a0df3', 8, NULL, 'Missing Book / Stalking Corso', 'Missing Book / Stalking Corso', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fbaaa584-a37f-489e-9898-5b14dc0a0df3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16828 AND linked.composer_id = 290), 'musicbrainz:3268c0e5-31a2-4ef7-936f-2528bf1d55dd', 9, NULL, 'Blood on His Face', 'Blood on His Face', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3268c0e5-31a2-4ef7-936f-2528bf1d55dd'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19300 AND linked.composer_id = 290), 'musicbrainz:cbc25489-440f-483d-9fe5-1d30ef6b69be', 10, NULL, 'Chateau Saint Martin', 'Chateau Saint Martin', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cbc25489-440f-483d-9fe5-1d30ef6b69be'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18822 AND linked.composer_id = 290), 'musicbrainz:ad0903c1-db18-41ce-bae5-9f056068f285', 11, NULL, 'Liana’s Death', 'Liana’s Death', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ad0903c1-db18-41ce-bae5-9f056068f285'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19690 AND linked.composer_id = 290), 'musicbrainz:e699d3ca-0c43-4e25-a6b7-735c3efb8ae5', 12, NULL, '“BOO!” / The Chase', '“BOO!” / The Chase', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e699d3ca-0c43-4e25-a6b7-735c3efb8ae5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19889 AND linked.composer_id = 290), 'musicbrainz:f3b26d14-0353-4727-8ccb-9dec8c75e412', 13, NULL, 'Balkan’s Death', 'Balkan’s Death', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f3b26d14-0353-4727-8ccb-9dec8c75e412'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18433 AND linked.composer_id = 290), 'musicbrainz:9493f6f6-3013-4c75-a32f-8383bf2d4cd7', 14, NULL, 'The Ninth Gate', 'The Ninth Gate', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9493f6f6-3013-4c75-a32f-8383bf2d4cd7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17472 AND linked.composer_id = 290), 'musicbrainz:58a81be3-1c80-4424-afe8-a2ac95f15e68', 15, NULL, 'Corso and the Girl', 'Corso and the Girl', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:58a81be3-1c80-4424-afe8-a2ac95f15e68'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16286 AND linked.composer_id = 290), 'musicbrainz:11228a7d-020b-444e-a784-c9264827bae4', 16, NULL, 'Vocalise – Theme From the Ninth Gate (reprise)', 'Vocalise – Theme From the Ninth Gate (reprise)', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <나인스 게이트> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:11228a7d-020b-444e-a784-c9264827bae4'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16078, 16286, 16828, 17472, 18433, 18822, 19300, 19396, 19407, 19637, 19690, 19889, 20033, 20039, 33241) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화 <König der letzten Tage> 사운드트랙
-- 음반: König der letzten Tage (https://musicbrainz.org/release-group/fc1d535e-96f7-3021-8099-46d878cdf425)
-- MB 유형 Album 뿐이지만 위키데이터에서 킬라르가 음악을 맡은 영화와 이름이 같음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <König der letzten Tage> 사운드트랙', 'König der letzten Tage (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1993, 'manual', 1
FROM composers c
WHERE c.id = 290
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <König der letzten Tage> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19955 AND linked.composer_id = 290), 'musicbrainz:f70b080e-b656-4db0-9eb1-0e4fc71f15bf', 1, NULL, 'Gloria - Die Wiedertäufer', 'Gloria - Die Wiedertäufer', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f70b080e-b656-4db0-9eb1-0e4fc71f15bf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16756 AND linked.composer_id = 290), 'musicbrainz:2e3869a0-d54c-4b68-8529-9a1472541ab6', 2, NULL, 'Miserere - Die Büßer', 'Miserere - Die Büßer', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2e3869a0-d54c-4b68-8529-9a1472541ab6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:129786a6-6577-455b-bdbd-f33ad7e94852', 3, NULL, 'Engele - Melodie', 'Engele - Melodie', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:129786a6-6577-455b-bdbd-f33ad7e94852'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19822 AND linked.composer_id = 290), 'musicbrainz:f027b90a-874e-4a7d-87f0-8061ee7d0a17', 4, NULL, 'Sanctus - Der Prophet', 'Sanctus - Der Prophet', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f027b90a-874e-4a7d-87f0-8061ee7d0a17'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18055 AND linked.composer_id = 290), 'musicbrainz:7c191be7-c086-4f33-be48-0d61d916aa1c', 5, NULL, 'Der falsche Engel', 'Der falsche Engel', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7c191be7-c086-4f33-be48-0d61d916aa1c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18054 AND linked.composer_id = 290), 'musicbrainz:7c03f624-95ba-4f8a-a2e5-8b45ebe1a978', 6, NULL, 'Die unmögliche Liebe', 'Die unmögliche Liebe', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7c03f624-95ba-4f8a-a2e5-8b45ebe1a978'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17013 AND linked.composer_id = 290), 'musicbrainz:3d0b904c-47f2-4e65-a366-90d79cf3cbcf', 7, NULL, 'Die Belagerung', 'Die Belagerung', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3d0b904c-47f2-4e65-a366-90d79cf3cbcf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:6937056c-2f1f-4bc0-96da-795692989380', 8, NULL, 'Agnus Dei - Clarissas Thema', 'Agnus Dei - Clarissas Thema', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6937056c-2f1f-4bc0-96da-795692989380'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18115 AND linked.composer_id = 290), 'musicbrainz:7fdbc5ac-0179-4c23-8208-31f993fd7df0', 9, NULL, 'Knipperdollings Tanz', 'Knipperdollings Tanz', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7fdbc5ac-0179-4c23-8208-31f993fd7df0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19740 AND linked.composer_id = 290), 'musicbrainz:eabde9f8-a29a-42c1-ac60-d486acc1a211', 10, NULL, 'Clarissas Tod', 'Clarissas Tod', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:eabde9f8-a29a-42c1-ac60-d486acc1a211'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33234 AND linked.composer_id = 290), 'musicbrainz:3f7710c3-d499-4365-b055-8c3d30f46601', 11, NULL, 'Die Nacht', 'Die Nacht', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3f7710c3-d499-4365-b055-8c3d30f46601'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18448 AND linked.composer_id = 290), 'musicbrainz:954e5a9a-dcb6-463a-837a-0e83eab82d87', 12, NULL, 'Die Eroberung', 'Die Eroberung', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:954e5a9a-dcb6-463a-837a-0e83eab82d87'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17714 AND linked.composer_id = 290), 'musicbrainz:67bbf8fa-141a-44cc-a13d-8b996ab081b2', 13, NULL, 'Engeles Traum', 'Engeles Traum', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:67bbf8fa-141a-44cc-a13d-8b996ab081b2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16161 AND linked.composer_id = 290), 'musicbrainz:0a2179e0-3897-4963-8d8c-2ccbee26bb2e', 14, NULL, 'Die Hinrichtung', 'Die Hinrichtung', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0a2179e0-3897-4963-8d8c-2ccbee26bb2e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19685 AND linked.composer_id = 290), 'musicbrainz:e62dccda-40bf-4f89-9b0e-38c8c3d0962a', 15, NULL, 'Miserere - Engeles Kind', 'Miserere - Engeles Kind', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e62dccda-40bf-4f89-9b0e-38c8c3d0962a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16878 AND linked.composer_id = 290), 'musicbrainz:34cd8ce6-0b8f-4605-a149-d340365ddb11', 16, NULL, 'Gloria (Schluß)', 'Gloria (Schluß)', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <König der letzten Tage> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:34cd8ce6-0b8f-4605-a149-d340365ddb11'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16161, 16756, 16878, 17013, 17714, 18054, 18055, 18115, 18448, 19685, 19740, 19822, 19955, 33234) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화음악 <The Portrait of a Lady>
-- 음반: The Portrait of a Lady (https://musicbrainz.org/release-group/bc9feb50-eec5-32f6-8da5-557707f92a34)
-- 이미 있는 「영화음악 <The Portrait of a Lady>」(part 1개) 뒤에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 33247 AND piece.composer_id = 290 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE pieces piece SET piece.composition_year = 1996
WHERE piece.id = 33247 AND piece.composer_id = 290 AND piece.composition_year IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17324 AND linked.composer_id = 290), 'musicbrainz:503127f1-246f-486b-b157-8b971e533e53', 2, NULL, 'Prologue: My Life Before Me', 'Prologue: My Life Before Me', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:503127f1-246f-486b-b157-8b971e533e53'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18709 AND linked.composer_id = 290), 'musicbrainz:a5e71ec9-2aaa-4a56-802e-dee5c7c8cd65', 3, NULL, 'Flowers of Firenze', 'Flowers of Firenze', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a5e71ec9-2aaa-4a56-802e-dee5c7c8cd65'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17847 AND linked.composer_id = 290), 'musicbrainz:6f591149-0453-49e4-9ee9-2544da75e3ca', 4, NULL, 'Twilight Cellos', 'Twilight Cellos', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6f591149-0453-49e4-9ee9-2544da75e3ca'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19060 AND linked.composer_id = 290), 'musicbrainz:bcc0c079-5c62-4344-8000-761b95532edf', 5, NULL, 'A Certain Light', 'A Certain Light', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bcc0c079-5c62-4344-8000-761b95532edf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16178 AND linked.composer_id = 290), 'musicbrainz:0b10e55c-f5ac-4601-8148-f648c1a5519a', 6, NULL, 'Cypresses', 'Cypresses', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0b10e55c-f5ac-4601-8148-f648c1a5519a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20024 AND linked.composer_id = 290), 'musicbrainz:fb03c045-f662-4f5e-b818-ad1c0850b5c6', 7, NULL, 'Epilogue: The Portrait of a Lady', 'Epilogue: The Portrait of a Lady', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fb03c045-f662-4f5e-b818-ad1c0850b5c6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17553 AND linked.composer_id = 290), 'musicbrainz:5e40b57f-eb63-4c9c-b27b-450c3089f984', 8, NULL, 'Phantasms of Love', 'Phantasms of Love', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5e40b57f-eb63-4c9c-b27b-450c3089f984'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18037 AND linked.composer_id = 290), 'musicbrainz:7b464430-8df8-4f3b-b86b-6bbee168fa42', 9, NULL, 'The Kiss', 'The Kiss', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7b464430-8df8-4f3b-b86b-6bbee168fa42'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20074 AND linked.composer_id = 290), 'musicbrainz:fe8015e2-90be-4c6d-bbba-e3119232909d', 10, NULL, 'Love Remains', 'Love Remains', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fe8015e2-90be-4c6d-bbba-e3119232909d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33235 AND linked.composer_id = 290), 'musicbrainz:8ab1ef36-0521-4372-b103-d93b23822d68', 11, NULL, 'End Credits', 'End Credits', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 33247 AND p.composer_id = 290
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8ab1ef36-0521-4372-b103-d93b23822d68'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16178, 17324, 17553, 17847, 18037, 18709, 19060, 20024, 20074, 33235) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화 <Fantôme avec chauffeur> 사운드트랙
-- 음반: Fantôme avec chauffeur (https://musicbrainz.org/release-group/fd87d2f0-d025-47c6-9a0b-0998d19ee41f)
-- 위키데이터 Q3066650(1996년 영화)
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Fantôme avec chauffeur> 사운드트랙', 'Fantôme avec chauffeur (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1996, 'manual', 1
FROM composers c
WHERE c.id = 290
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Fantôme avec chauffeur> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18355 AND linked.composer_id = 290), 'musicbrainz:8fd9d002-daec-4335-8b2e-12aa9f75e6d7', 1, NULL, 'Le Fantôme, son Fils, son Chauffeur et sa Voiture', 'Le Fantôme, son Fils, son Chauffeur et sa Voiture', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8fd9d002-daec-4335-8b2e-12aa9f75e6d7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:5eb5e80c-9df6-425e-8d4e-a776ac20d0f0', 2, NULL, 'Valse des Fantômes', 'Valse des Fantômes', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5eb5e80c-9df6-425e-8d4e-a776ac20d0f0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16970 AND linked.composer_id = 290), 'musicbrainz:3a8df42d-b109-4c41-8d96-03eed2e3d39c', 3, NULL, 'La course du fils à travers les puces', 'La course du fils à travers les puces', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3a8df42d-b109-4c41-8d96-03eed2e3d39c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16783 AND linked.composer_id = 290), 'musicbrainz:2fd9a5ae-d12d-4606-9fed-571353ee0622', 4, NULL, 'Que la vie était belle', 'Que la vie était belle', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2fd9a5ae-d12d-4606-9fed-571353ee0622'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17837 AND linked.composer_id = 290), 'musicbrainz:6ed65fb4-a580-4ad1-95cb-ec4a028d3a08', 5, NULL, 'Une Française à New-York', 'Une Française à New-York', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6ed65fb4-a580-4ad1-95cb-ec4a028d3a08'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19445 AND linked.composer_id = 290), 'musicbrainz:d54200c2-650d-4d90-a5f8-9060556a24b1', 6, NULL, 'Papa, tu es toujours là ?', 'Papa, tu es toujours là ?', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d54200c2-650d-4d90-a5f8-9060556a24b1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19491 AND linked.composer_id = 290), 'musicbrainz:d8826dde-7cee-42d5-8237-f7b769db3acc', 7, NULL, 'Le Cardinal', 'Le Cardinal', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d8826dde-7cee-42d5-8237-f7b769db3acc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17836 AND linked.composer_id = 290), 'musicbrainz:6ed4869a-a29f-495f-85d5-06cb7b24b66b', 8, NULL, 'L’Envol', 'L’Envol', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6ed4869a-a29f-495f-85d5-06cb7b24b66b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19967 AND linked.composer_id = 290), 'musicbrainz:f7769266-2842-40e7-bf72-dc2cfefbaa6f', 9, NULL, 'Chez Toutankhamon', 'Chez Toutankhamon', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f7769266-2842-40e7-bf72-dc2cfefbaa6f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17572 AND linked.composer_id = 290), 'musicbrainz:5f14396c-c8ae-48b5-90fb-82f24d419cf3', 10, NULL, 'À Biarritz, au Casino un soir d''été', 'À Biarritz, au Casino un soir d''été', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5f14396c-c8ae-48b5-90fb-82f24d419cf3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18434 AND linked.composer_id = 290), 'musicbrainz:949e6454-bc3d-4be6-bdd4-3d3223b892ac', 11, NULL, 'Deux fantômes au paradis', 'Deux fantômes au paradis', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Fantôme avec chauffeur> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:949e6454-bc3d-4be6-bdd4-3d3223b892ac'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16783, 16970, 17572, 17836, 17837, 18355, 18434, 19445, 19491, 19967) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화 <진실> 사운드트랙
-- 음반: Death and the Maiden (https://musicbrainz.org/release-group/abb4febb-2de2-38eb-82ba-fb09e8a8960d)
-- 한국어 위키백과 「진실 (1994년 영화)」(시고니 위버의 진실)
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <진실> 사운드트랙', 'Death and the Maiden (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1994, 'manual', 1
FROM composers c
WHERE c.id = 290
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <진실> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17065 AND linked.composer_id = 290), 'musicbrainz:40460ce0-7b77-4e0b-b04d-88d98db8c45d', 1, NULL, 'Paulina''s Vigil', 'Paulina''s Vigil', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:40460ce0-7b77-4e0b-b04d-88d98db8c45d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18591 AND linked.composer_id = 290), 'musicbrainz:9ebcbc42-b498-4a9f-8f35-e37fb9ea23b5', 2, NULL, 'Paulina''s Theme', 'Paulina''s Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9ebcbc42-b498-4a9f-8f35-e37fb9ea23b5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17972 AND linked.composer_id = 290), 'musicbrainz:777a9fbe-c687-4013-a92a-2f6ba11f85f7', 3, NULL, 'Paulina''s Escape', 'Paulina''s Escape', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:777a9fbe-c687-4013-a92a-2f6ba11f85f7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19936 AND linked.composer_id = 290), 'musicbrainz:f63baa62-16dc-48bb-a8c4-86cb5dbc3ae0', 4, NULL, 'Roberto Trapped', 'Roberto Trapped', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f63baa62-16dc-48bb-a8c4-86cb5dbc3ae0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18428 AND linked.composer_id = 290), 'musicbrainz:942fa700-b024-418c-8d63-c13ec2a1f652', 5, NULL, 'Paulina''s Revenge', 'Paulina''s Revenge', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:942fa700-b024-418c-8d63-c13ec2a1f652'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18881 AND linked.composer_id = 290), 'musicbrainz:b140da1f-f0b4-4655-b0c0-ce94198f3728', 6, NULL, 'Paulina In Charge', 'Paulina In Charge', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b140da1f-f0b4-4655-b0c0-ce94198f3728'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19827 AND linked.composer_id = 290), 'musicbrainz:f06a3e20-8990-488b-a035-e221b27f5b77', 7, NULL, 'Paulina''s Secret', 'Paulina''s Secret', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f06a3e20-8990-488b-a035-e221b27f5b77'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20032 AND linked.composer_id = 290), 'musicbrainz:fb7f8049-33f8-48d4-a914-17828ccf2683', 8, NULL, 'Roberto''s Last Chance', 'Roberto''s Last Chance', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fb7f8049-33f8-48d4-a914-17828ccf2683'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19512 AND linked.composer_id = 290), 'musicbrainz:da4127af-ff75-438f-920b-374326bca675', 9, NULL, 'The Confession', 'The Confession', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <진실> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:da4127af-ff75-438f-920b-374326bca675'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (17065, 17972, 18428, 18591, 18881, 19512, 19827, 19936, 20032) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화 <Il sole nero> 사운드트랙
-- 음반: Il Sole Nero (Original Motion Picture Soundtrack) (https://musicbrainz.org/release-group/ac136660-166f-402a-918f-a51b4781b4cb)
-- 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Il sole nero> 사운드트랙', 'Il Sole Nero (Original Motion Picture Soundtrack)', 'album', 'screen', 'soundtrack', 2007, 'manual', 1
FROM composers c
WHERE c.id = 290
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Il sole nero> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19938 AND linked.composer_id = 290), 'musicbrainz:f64df67b-0cd6-4449-9afc-2155ef5c9a9d', 1, NULL, 'The Black Sun', 'The Black Sun', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f64df67b-0cd6-4449-9afc-2155ef5c9a9d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16996 AND linked.composer_id = 290), 'musicbrainz:3c344ffc-cd31-46b9-90e5-2bbe3f30ed5b', 2, NULL, 'The Black Sun - Version 1', 'The Black Sun - Version 1', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3c344ffc-cd31-46b9-90e5-2bbe3f30ed5b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20056 AND linked.composer_id = 290), 'musicbrainz:fd3c8d3a-88c1-4956-8f9b-4d413dd9b0cf', 3, NULL, 'Manfredi''s Death', 'Manfredi''s Death', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fd3c8d3a-88c1-4956-8f9b-4d413dd9b0cf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18412 AND linked.composer_id = 290), 'musicbrainz:93482cc3-94f7-46fd-ba40-3132abcfed13', 4, NULL, 'The Funeral', 'The Funeral', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:93482cc3-94f7-46fd-ba40-3132abcfed13'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17438 AND linked.composer_id = 290), 'musicbrainz:56eae70d-53c5-4120-a2d5-b7ef618a7e29', 5, NULL, 'Agata''s Theme', 'Agata''s Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:56eae70d-53c5-4120-a2d5-b7ef618a7e29'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17104 AND linked.composer_id = 290), 'musicbrainz:42c7ada2-c501-497a-b839-609e64c651f9', 6, NULL, 'Salvo''s Theme', 'Salvo''s Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:42c7ada2-c501-497a-b839-609e64c651f9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33245 AND linked.composer_id = 290), 'musicbrainz:fc2de52f-74f2-4a78-b050-a57115fc15dc', 7, NULL, 'The Fall', 'The Fall', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fc2de52f-74f2-4a78-b050-a57115fc15dc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17470 AND linked.composer_id = 290), 'musicbrainz:589413e3-a18f-48a6-bd60-00b99fd0d4cd', 8, NULL, 'Agata''s Theme - Version 1', 'Agata''s Theme - Version 1', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <Il sole nero> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:589413e3-a18f-48a6-bd60-00b99fd0d4cd'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16996, 17104, 17438, 17470, 18412, 19938, 20056, 33245) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 영화 <From a Far Country> 사운드트랙
-- 음반: From a Far Country (Pope John Paul II) (https://musicbrainz.org/release-group/fd2b79fe-5215-4ae5-a70c-6f0b11283b03)
-- 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <From a Far Country> 사운드트랙', 'From a Far Country (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1981, 'manual', 1
FROM composers c
WHERE c.id = 290
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <From a Far Country> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16361 AND linked.composer_id = 290), 'musicbrainz:155f72cc-961d-4ca9-9afe-e4a757104450', 1, NULL, 'From a Far Countrty', 'From a Far Countrty', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:155f72cc-961d-4ca9-9afe-e4a757104450'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19184 AND linked.composer_id = 290), 'musicbrainz:c475c659-54c9-446a-80ae-b9c55c879fd9', 2, NULL, 'Kalwaria', 'Kalwaria', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c475c659-54c9-446a-80ae-b9c55c879fd9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:dcb853c3-30b9-4140-b8f0-3fd01a3e23a7', 3, NULL, 'Piano Solo', 'Piano Solo', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dcb853c3-30b9-4140-b8f0-3fd01a3e23a7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33248 AND linked.composer_id = 290), 'musicbrainz:112f8f8a-ecc0-4fdd-8cdc-6f601c96c368', 4, NULL, 'Theme', 'Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:112f8f8a-ecc0-4fdd-8cdc-6f601c96c368'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19351 AND linked.composer_id = 290), 'musicbrainz:cf8d71bf-4c60-47b2-aee7-7ce41630a6e5', 5, NULL, 'Nowa Huta', 'Nowa Huta', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cf8d71bf-4c60-47b2-aee7-7ce41630a6e5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:800eba0a-2f26-4388-bede-e782fb0a41b4', 6, NULL, 'Oboe Solo', 'Oboe Solo', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:800eba0a-2f26-4388-bede-e782fb0a41b4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19011 AND linked.composer_id = 290), 'musicbrainz:b99a28c2-8483-4b4b-acb8-2022e2a30f5a', 7, NULL, 'Ghetto', 'Ghetto', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b99a28c2-8483-4b4b-acb8-2022e2a30f5a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:855c6a39-d5fb-4c5b-8687-f0c4388faf97', 8, NULL, 'Theme for Oboe and Orchestra', 'Theme for Oboe and Orchestra', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:855c6a39-d5fb-4c5b-8687-f0c4388faf97'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19325 AND linked.composer_id = 290), 'musicbrainz:cda08151-6969-478a-8607-5c8a3f94fdec', 9, NULL, 'Meditation', 'Meditation', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cda08151-6969-478a-8607-5c8a3f94fdec'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 33236 AND linked.composer_id = 290), 'musicbrainz:f6f3830c-11a5-43da-b29b-42c51eb21a11', 10, NULL, 'End Titles', 'End Titles', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 290 AND p.title = '영화 <From a Far Country> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f6f3830c-11a5-43da-b29b-42c51eb21a11'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16361, 19011, 19184, 19325, 19351, 33236, 33248) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 묶지 않음(곡 하나): The Truman Show: Music From the Motion Picture (https://musicbrainz.org/release-group/3388313b-87e9-3f3c-875b-0c892633fe90)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (33238) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 보이치에흐 킬라르 · 묶지 않음(곡 하나): The Pianist (https://musicbrainz.org/release-group/b8a7d1bf-2b45-374a-8414-c4469e1792bb)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (20095) AND piece.composer_id = 290
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 니코 멀리 · 드라마 <파친코> 시즌 1 사운드트랙
-- 음반: Pachinko: Season 1 (Apple TV+ Original Series Soundtrack) (https://musicbrainz.org/release-group/11b3dc4f-13f6-4ba2-b153-86b22d68e3f7)
-- 한국어 위키백과 「파친코 (드라마)」, TV 라서 「드라마」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '드라마 <파친코> 시즌 1 사운드트랙', 'Pachinko: Season 1 (Apple TV+ Original Series Soundtrack)', 'album', 'screen', 'soundtrack', 2022, 'manual', 1
FROM composers c
WHERE c.id = 293
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '드라마 <파친코> 시즌 1 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16113 AND linked.composer_id = 293), 'musicbrainz:073487b0-6aa4-4ede-909f-6e818da21938', 1, NULL, 'Hansu Sees Sunja', 'Hansu Sees Sunja', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:073487b0-6aa4-4ede-909f-6e818da21938'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19113 AND linked.composer_id = 293), 'musicbrainz:bfc48663-0793-4503-a250-a22542452833', 2, NULL, 'The Mudang', 'The Mudang', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bfc48663-0793-4503-a250-a22542452833'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17322 AND linked.composer_id = 293), 'musicbrainz:50225fdb-4cd8-4f33-86c9-f2fb41d41eb2', 3, NULL, 'Young Sunja', 'Young Sunja', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:50225fdb-4cd8-4f33-86c9-f2fb41d41eb2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18937 AND linked.composer_id = 293), 'musicbrainz:b46ec909-6292-4f5e-b690-752486f2fe45', 4, NULL, 'Abalone Dive', 'Abalone Dive', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b46ec909-6292-4f5e-b690-752486f2fe45'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18843 AND linked.composer_id = 293), 'musicbrainz:ae1bd3b1-a059-4725-9287-324f93548d97', 5, NULL, 'The Fishermen', 'The Fishermen', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ae1bd3b1-a059-4725-9287-324f93548d97'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19071 AND linked.composer_id = 293), 'musicbrainz:bd9aef10-f703-4587-abb8-2de71299df8a', 6, NULL, 'The Cove', 'The Cove', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bd9aef10-f703-4587-abb8-2de71299df8a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18653 AND linked.composer_id = 293), 'musicbrainz:a2e4dafd-25f3-4ee6-89b6-8a3c1e81211a', 7, NULL, 'Fourteen Years', 'Fourteen Years', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a2e4dafd-25f3-4ee6-89b6-8a3c1e81211a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19519 AND linked.composer_id = 293), 'musicbrainz:da990ed7-6f64-4bdc-8c9d-5c9a324074e5', 8, NULL, 'Hana Calls', 'Hana Calls', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:da990ed7-6f64-4bdc-8c9d-5c9a324074e5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17475 AND linked.composer_id = 293), 'musicbrainz:58da51d2-25c6-4cf6-b6d0-4d48f6051a61', 9, NULL, 'This Reminds Me', 'This Reminds Me', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:58da51d2-25c6-4cf6-b6d0-4d48f6051a61'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18102 AND linked.composer_id = 293), 'musicbrainz:7f12ad07-93d3-47c9-9811-71f50359a7b2', 10, NULL, 'You Haven’t Changed', 'You Haven’t Changed', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7f12ad07-93d3-47c9-9811-71f50359a7b2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17153 AND linked.composer_id = 293), 'musicbrainz:4560084a-198b-4b21-affc-f50365c1d643', 11, NULL, 'A Man Who Doesn’t Matter', 'A Man Who Doesn’t Matter', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4560084a-198b-4b21-affc-f50365c1d643'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32920 AND linked.composer_id = 293), 'musicbrainz:c1361ff8-12ec-4527-b815-08ba2d3074c3', 12, NULL, 'The Wedding', 'The Wedding', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c1361ff8-12ec-4527-b815-08ba2d3074c3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18760 AND linked.composer_id = 293), 'musicbrainz:a9223116-b96e-417e-925d-c2a34fc3960d', 13, NULL, 'Packing', 'Packing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a9223116-b96e-417e-925d-c2a34fc3960d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17545 AND linked.composer_id = 293), 'musicbrainz:5d912408-df5b-42f3-90a5-a2825c398596', 14, NULL, 'Final Call', 'Final Call', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5d912408-df5b-42f3-90a5-a2825c398596'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19860 AND linked.composer_id = 293), 'musicbrainz:f2306af3-cb54-4bd6-87f9-1c85066cb4e3', 15, NULL, 'Train', 'Train', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f2306af3-cb54-4bd6-87f9-1c85066cb4e3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17429 AND linked.composer_id = 293), 'musicbrainz:564563d8-c5e8-48c2-98f6-8c6df87fe7d6', 16, NULL, 'Sentimental Reasons', 'Sentimental Reasons', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:564563d8-c5e8-48c2-98f6-8c6df87fe7d6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16139 AND linked.composer_id = 293), 'musicbrainz:08a94781-4855-41f2-b6d2-87705a56c9b6', 17, NULL, 'Osaka 1931 / Busan 1989', 'Osaka 1931 / Busan 1989', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:08a94781-4855-41f2-b6d2-87705a56c9b6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18705 AND linked.composer_id = 293), 'musicbrainz:a582d915-7125-4915-85bd-4270ee7504ff', 18, NULL, 'Bridge of Tears', 'Bridge of Tears', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a582d915-7125-4915-85bd-4270ee7504ff'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16693 AND linked.composer_id = 293), 'musicbrainz:2a12575b-af6d-4c35-adfb-aec2fe72af1a', 19, NULL, 'A Thief', 'A Thief', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2a12575b-af6d-4c35-adfb-aec2fe72af1a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18825 AND linked.composer_id = 293), 'musicbrainz:ad613d02-981f-477a-8f5f-9319edd1c337', 20, NULL, 'Without a Body', 'Without a Body', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ad613d02-981f-477a-8f5f-9319edd1c337'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19646 AND linked.composer_id = 293), 'musicbrainz:e29a9cf3-eced-488a-a4dd-8c59ab7ea1bf', 21, NULL, 'Let’s Call Him Noa', 'Let’s Call Him Noa', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e29a9cf3-eced-488a-a4dd-8c59ab7ea1bf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18235 AND linked.composer_id = 293), 'musicbrainz:8969d2ea-c4c6-4158-9754-af7df77df0d8', 22, NULL, 'Stampede', 'Stampede', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8969d2ea-c4c6-4158-9754-af7df77df0d8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17943 AND linked.composer_id = 293), 'musicbrainz:74bab3be-e73a-4ce4-9db3-25234c31fa93', 23, NULL, 'Isak Arrested', 'Isak Arrested', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:74bab3be-e73a-4ce4-9db3-25234c31fa93'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16121 AND linked.composer_id = 293), 'musicbrainz:0798de49-68ef-4bae-be1a-5b3bdb4f7829', 24, NULL, 'A Communist', 'A Communist', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0798de49-68ef-4bae-be1a-5b3bdb4f7829'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19554 AND linked.composer_id = 293), 'musicbrainz:dc7f8670-8e15-4bde-a36e-7408090c75d3', 25, NULL, 'Isak Taken', 'Isak Taken', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dc7f8670-8e15-4bde-a36e-7408090c75d3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19334 AND linked.composer_id = 293), 'musicbrainz:ce3dd253-776f-4fb5-853e-b08169938ac1', 26, NULL, 'White Rice', 'White Rice', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ce3dd253-776f-4fb5-853e-b08169938ac1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16034 AND linked.composer_id = 293), 'musicbrainz:02a38d00-d866-4ee7-a14c-3eaf433ccb87', 27, NULL, 'Proposal', 'Proposal', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:02a38d00-d866-4ee7-a14c-3eaf433ccb87'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16345 AND linked.composer_id = 293), 'musicbrainz:1467a61a-283c-41ad-aa48-d299f2420458', 28, NULL, 'Mushrooms', 'Mushrooms', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1467a61a-283c-41ad-aa48-d299f2420458'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18315 AND linked.composer_id = 293), 'musicbrainz:8db5a8a2-ba09-4e3b-9661-e3176b240f2f', 29, NULL, 'Kimchi', 'Kimchi', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '드라마 <파친코> 시즌 1 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8db5a8a2-ba09-4e3b-9661-e3176b240f2f'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16034, 16113, 16121, 16139, 16345, 16693, 17153, 17322, 17429, 17475, 17545, 17943, 18102, 18235, 18315, 18653, 18705, 18760, 18825, 18843, 18937, 19071, 19113, 19334, 19519, 19554, 19646, 19860, 32920) AND piece.composer_id = 293
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 니코 멀리 · Howards End: Original Series Soundtrack
-- 음반: Howards End: Original Series Soundtrack (https://musicbrainz.org/release-group/6cb43f88-c008-4d96-a65b-dc555461a2a1)
-- 2017년 TV 미니시리즈, 한국어 문서 없어 음반 원제(6차 TV 규칙)
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, 'Howards End: Original Series Soundtrack', 'Howards End: Original Series Soundtrack', 'album', 'screen', 'soundtrack', 2017, 'manual', 1
FROM composers c
WHERE c.id = 293
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = 'Howards End: Original Series Soundtrack'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17362 AND linked.composer_id = 293), 'musicbrainz:52f9299a-1c3b-478f-8c32-05e653ffe702', 1, NULL, 'Funeral', 'Funeral', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:52f9299a-1c3b-478f-8c32-05e653ffe702'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18389 AND linked.composer_id = 293), 'musicbrainz:91cd19ae-bbfb-48e3-86f8-2fc902573bb1', 2, NULL, 'Opening', 'Opening', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:91cd19ae-bbfb-48e3-86f8-2fc902573bb1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19111 AND linked.composer_id = 293), 'musicbrainz:bfc427f6-ae9d-4221-a205-78988e297868', 3, NULL, 'Sea Side', 'Sea Side', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bfc427f6-ae9d-4221-a205-78988e297868'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17310 AND linked.composer_id = 293), 'musicbrainz:4f853bac-b8d2-4e2e-a54d-6cb65347e0dd', 4, NULL, 'They''re Starving', 'They''re Starving', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4f853bac-b8d2-4e2e-a54d-6cb65347e0dd'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18888 AND linked.composer_id = 293), 'musicbrainz:b1990045-f135-4ee7-bb34-296d93c5912c', 5, NULL, 'Appalling Umbrella', 'Appalling Umbrella', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b1990045-f135-4ee7-bb34-296d93c5912c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20072 AND linked.composer_id = 293), 'musicbrainz:fe66caff-0623-4689-9b0b-403d9964f64d', 6, NULL, 'Night Walk', 'Night Walk', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fe66caff-0623-4689-9b0b-403d9964f64d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18663 AND linked.composer_id = 293), 'musicbrainz:a3ba2b7a-0f54-4a0a-8e6a-21b4988cf4b1', 7, NULL, 'She''s Made a Mistake', 'She''s Made a Mistake', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a3ba2b7a-0f54-4a0a-8e6a-21b4988cf4b1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17985 AND linked.composer_id = 293), 'musicbrainz:781d11c4-29d4-4f50-afcc-9908e35a29cd', 8, NULL, 'Mistress', 'Mistress', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:781d11c4-29d4-4f50-afcc-9908e35a29cd'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16257 AND linked.composer_id = 293), 'musicbrainz:0f8ff8de-bf92-4942-a14f-a6123d0c35a7', 9, NULL, 'Innsbruck', 'Innsbruck', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0f8ff8de-bf92-4942-a14f-a6123d0c35a7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19222 AND linked.composer_id = 293), 'musicbrainz:c66cbef0-c417-4a4f-a058-18f4a2d6f357', 10, NULL, 'Empty House', 'Empty House', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c66cbef0-c417-4a4f-a058-18f4a2d6f357'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17643 AND linked.composer_id = 293), 'musicbrainz:63420b38-616a-4df0-a4f8-167b119919a7', 11, NULL, 'Miscommunication', 'Miscommunication', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:63420b38-616a-4df0-a4f8-167b119919a7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16793 AND linked.composer_id = 293), 'musicbrainz:306a80a5-d38e-46d2-bbdf-1c9148e38573', 12, NULL, 'Bast Appears', 'Bast Appears', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:306a80a5-d38e-46d2-bbdf-1c9148e38573'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16440 AND linked.composer_id = 293), 'musicbrainz:19b3aa12-9372-4652-b453-f0051185bba4', 13, NULL, 'Abyss', 'Abyss', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:19b3aa12-9372-4652-b453-f0051185bba4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19178 AND linked.composer_id = 293), 'musicbrainz:c3bf4138-71b2-4206-b72c-a01c256eb6fe', 14, NULL, 'Christmas Shopping', 'Christmas Shopping', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c3bf4138-71b2-4206-b72c-a01c256eb6fe'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19816 AND linked.composer_id = 293), 'musicbrainz:efcdaeb1-c1cb-4c15-9873-7ae069fbbef2', 15, NULL, 'I Know', 'I Know', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:efcdaeb1-c1cb-4c15-9873-7ae069fbbef2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16148 AND linked.composer_id = 293), 'musicbrainz:093c5f7e-b56c-4ac2-82d0-a6683c7a11ea', 16, NULL, 'That''s Decided', 'That''s Decided', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:093c5f7e-b56c-4ac2-82d0-a6683c7a11ea'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19944 AND linked.composer_id = 293), 'musicbrainz:f6997235-61fd-4494-8e5b-920e34a586c1', 17, NULL, 'Bast''s Death', 'Bast''s Death', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f6997235-61fd-4494-8e5b-920e34a586c1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17405 AND linked.composer_id = 293), 'musicbrainz:54d17b70-64ff-4863-9b3b-d4956bcbbc99', 18, NULL, 'In a Mist', 'In a Mist', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:54d17b70-64ff-4863-9b3b-d4956bcbbc99'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18740 AND linked.composer_id = 293), 'musicbrainz:a781aed2-fefe-45f3-bdda-a5220bbadcb1', 19, NULL, 'It''s Delightful', 'It''s Delightful', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a781aed2-fefe-45f3-bdda-a5220bbadcb1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19682 AND linked.composer_id = 293), 'musicbrainz:e60694f6-3db1-41ee-a5b6-569eb0766ded', 20, NULL, 'My Dearest Boy', 'My Dearest Boy', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e60694f6-3db1-41ee-a5b6-569eb0766ded'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18060 AND linked.composer_id = 293), 'musicbrainz:7c76eed7-56d6-4a1e-b78d-82e5b792bc5b', 21, NULL, 'Scruples', 'Scruples', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7c76eed7-56d6-4a1e-b78d-82e5b792bc5b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18594 AND linked.composer_id = 293), 'musicbrainz:9ed4ba4e-977b-4c36-9909-310b9a6060b2', 22, NULL, 'Books', 'Books', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = 'Howards End: Original Series Soundtrack' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9ed4ba4e-977b-4c36-9909-310b9a6060b2'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16148, 16257, 16440, 16793, 17310, 17362, 17405, 17643, 17985, 18060, 18389, 18594, 18663, 18740, 18888, 19111, 19178, 19222, 19682, 19816, 19944, 20072) AND piece.composer_id = 293
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 니코 멀리 · 영화 <Gift of Fire> 사운드트랙
-- 음반: Gift Of Fire (https://musicbrainz.org/release-group/fc57016b-258b-47d9-9f22-933fa966aacc)
-- 구로사키 히로시 「太陽の子」(위키데이터 Q97220301), 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Gift of Fire> 사운드트랙', 'Gift of Fire (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2021, 'manual', 1
FROM composers c
WHERE c.id = 293
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Gift of Fire> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17410 AND linked.composer_id = 293), 'musicbrainz:551e00c3-1e9e-459e-8164-86d6518c4974', 1, NULL, 'Opening Cards', 'Opening Cards', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:551e00c3-1e9e-459e-8164-86d6518c4974'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16026 AND linked.composer_id = 293), 'musicbrainz:0228ebb5-f3ba-4725-8ab5-6b157dd35e6b', 2, NULL, 'Pottery Studio', 'Pottery Studio', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0228ebb5-f3ba-4725-8ab5-6b157dd35e6b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19617 AND linked.composer_id = 293), 'musicbrainz:e13d8909-d8fe-4492-9552-b6ac542a7f07', 3, NULL, 'Yellow, Fission & Title', 'Yellow, Fission & Title', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e13d8909-d8fe-4492-9552-b6ac542a7f07'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17318 AND linked.composer_id = 293), 'musicbrainz:4fea04d7-6684-4f88-8c2d-ced763ddd20c', 4, NULL, 'Genshikaku Bakudan', 'Genshikaku Bakudan', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4fea04d7-6684-4f88-8c2d-ced763ddd20c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19773 AND linked.composer_id = 293), 'musicbrainz:ed0892b1-9d37-4a62-a5e5-3562b9641d8f', 5, NULL, 'Demolished House', 'Demolished House', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ed0892b1-9d37-4a62-a5e5-3562b9641d8f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19090 AND linked.composer_id = 293), 'musicbrainz:be941116-eaf9-4c89-94bb-41149d52479e', 6, NULL, 'Americans', 'Americans', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:be941116-eaf9-4c89-94bb-41149d52479e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17003 AND linked.composer_id = 293), 'musicbrainz:3c9a9bf9-a7e9-4572-950d-af49a6291fa1', 7, NULL, 'Okinawa Footage', 'Okinawa Footage', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3c9a9bf9-a7e9-4572-950d-af49a6291fa1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17099 AND linked.composer_id = 293), 'musicbrainz:428cf91b-4b54-4a54-92a3-4e3634abf912', 8, NULL, 'I’m Home', 'I’m Home', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:428cf91b-4b54-4a54-92a3-4e3634abf912'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16053 AND linked.composer_id = 293), 'musicbrainz:03fb0ab1-4238-482b-97db-9fb84f8fbb5d', 9, NULL, 'Tops', 'Tops', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:03fb0ab1-4238-482b-97db-9fb84f8fbb5d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17739 AND linked.composer_id = 293), 'musicbrainz:6907a8e6-e45c-475e-b982-40ed76f1c80f', 10, NULL, 'Meeting', 'Meeting', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6907a8e6-e45c-475e-b982-40ed76f1c80f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18052 AND linked.composer_id = 293), 'musicbrainz:7bf1694e-bf9e-4a10-bb57-2b9bf9b87ebf', 11, NULL, 'Fairy Tales', 'Fairy Tales', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7bf1694e-bf9e-4a10-bb57-2b9bf9b87ebf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18522 AND linked.composer_id = 293), 'musicbrainz:9a075df1-57cd-4a9a-80b8-367fad45d858', 12, NULL, 'Shu In The Water', 'Shu In The Water', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9a075df1-57cd-4a9a-80b8-367fad45d858'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18796 AND linked.composer_id = 293), 'musicbrainz:ab250656-ea4c-4a4f-9ee9-0c61286bde7f', 13, NULL, 'I Have To Die', 'I Have To Die', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ab250656-ea4c-4a4f-9ee9-0c61286bde7f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17732 AND linked.composer_id = 293), 'musicbrainz:68bb15dd-abcb-40f6-acb0-9d2acb1036d4', 14, NULL, 'Come Back Safe', 'Come Back Safe', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:68bb15dd-abcb-40f6-acb0-9d2acb1036d4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20014 AND linked.composer_id = 293), 'musicbrainz:fa5f6da2-ae0b-4755-8f0c-1149c399b302', 15, NULL, 'All a Front', 'All a Front', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fa5f6da2-ae0b-4755-8f0c-1149c399b302'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19232 AND linked.composer_id = 293), 'musicbrainz:c6e68e73-6c53-46b6-bc86-f7e3d7d3a4a3', 16, NULL, 'Rubble', 'Rubble', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c6e68e73-6c53-46b6-bc86-f7e3d7d3a4a3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16160 AND linked.composer_id = 293), 'musicbrainz:0a13baa4-2dc0-49ab-9bcc-3490996e15a4', 17, NULL, 'Irredeemable', 'Irredeemable', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0a13baa4-2dc0-49ab-9bcc-3490996e15a4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16242 AND linked.composer_id = 293), 'musicbrainz:0eee0453-db14-4f3b-94be-85380ef98e9b', 18, NULL, 'Your Words are Terrifying', 'Your Words are Terrifying', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0eee0453-db14-4f3b-94be-85380ef98e9b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18266 AND linked.composer_id = 293), 'musicbrainz:8b2be1d0-e38d-41ab-a4a2-337b913b7264', 19, NULL, 'Mount Hiei Crazy Version', 'Mount Hiei Crazy Version', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8b2be1d0-e38d-41ab-a4a2-337b913b7264'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17076 AND linked.composer_id = 293), 'musicbrainz:40be7b96-6846-4bd5-8f88-ded75dbace9d', 20, NULL, 'Mount Hiei Rhythm Version', 'Mount Hiei Rhythm Version', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:40be7b96-6846-4bd5-8f88-ded75dbace9d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16898 AND linked.composer_id = 293), 'musicbrainz:35fee816-61df-44e6-9d8d-d5b6dc760b08', 21, NULL, 'Runs to Setsu', 'Runs to Setsu', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:35fee816-61df-44e6-9d8d-d5b6dc760b08'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18425 AND linked.composer_id = 293), 'musicbrainz:93e6c459-070b-4202-bc04-aae3d680fcf9', 22, NULL, 'Credits', 'Credits', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Gift of Fire> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:93e6c459-070b-4202-bc04-aae3d680fcf9'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16026, 16053, 16160, 16242, 16898, 17003, 17076, 17099, 17318, 17410, 17732, 17739, 18052, 18266, 18425, 18522, 18796, 19090, 19232, 19617, 19773, 20014) AND piece.composer_id = 293
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 니코 멀리 · 영화 <더 리더: 책 읽어주는 남자> 사운드트랙
-- 음반: The Reader (https://musicbrainz.org/release-group/8bc2faec-9350-3eb4-949b-c00cf0eb7f33)
-- 한국어 위키백과 「더 리더: 책 읽어주는 남자 (영화)」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <더 리더: 책 읽어주는 남자> 사운드트랙', 'The Reader (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2008, 'manual', 1
FROM composers c
WHERE c.id = 293
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16309 AND linked.composer_id = 293), 'musicbrainz:12758a30-4e02-3937-8eb3-def457744777', 1, NULL, 'The Egg', 'The Egg', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:12758a30-4e02-3937-8eb3-def457744777'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17012 AND linked.composer_id = 293), 'musicbrainz:3d07478a-cf20-3411-8550-fdceadcdaae9', 2, NULL, 'Spying', 'Spying', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3d07478a-cf20-3411-8550-fdceadcdaae9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19320 AND linked.composer_id = 293), 'musicbrainz:cd6df2a2-062f-366f-b98c-d5b1cc143933', 3, NULL, 'The First Bath', 'The First Bath', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cd6df2a2-062f-366f-b98c-d5b1cc143933'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18359 AND linked.composer_id = 293), 'musicbrainz:8fee650a-da11-342f-a526-d02c05c8b345', 4, NULL, 'It''s Not Just About You', 'It''s Not Just About You', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8fee650a-da11-342f-a526-d02c05c8b345'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17894 AND linked.composer_id = 293), 'musicbrainz:72005b88-bf87-3726-8bf6-413e96a33691', 5, NULL, 'Tram at Dawn', 'Tram at Dawn', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:72005b88-bf87-3726-8bf6-413e96a33691'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17832 AND linked.composer_id = 293), 'musicbrainz:6e9a7e95-14a6-3a61-b189-bfb40c18ddcc', 6, NULL, 'You Don''t Matter', 'You Don''t Matter', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6e9a7e95-14a6-3a61-b189-bfb40c18ddcc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18762 AND linked.composer_id = 293), 'musicbrainz:a946f1c2-7b94-3107-ae25-12bfb26ee940', 7, NULL, 'Reading', 'Reading', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a946f1c2-7b94-3107-ae25-12bfb26ee940'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19550 AND linked.composer_id = 293), 'musicbrainz:dc6ce58f-58d1-32d5-97f5-a3d2bbe5f82c', 8, NULL, 'Cycling Holiday', 'Cycling Holiday', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dc6ce58f-58d1-32d5-97f5-a3d2bbe5f82c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18656 AND linked.composer_id = 293), 'musicbrainz:a2feb842-2215-3dbd-af7e-700c3d0265da', 9, NULL, 'Sophie / The Lady With the Little Dog', 'Sophie / The Lady With the Little Dog', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a2feb842-2215-3dbd-af7e-700c3d0265da'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17178 AND linked.composer_id = 293), 'musicbrainz:46776e19-f571-34e0-9e94-9ed1ff597fa7', 10, NULL, 'Go Back to Your Friends', 'Go Back to Your Friends', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:46776e19-f571-34e0-9e94-9ed1ff597fa7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18175 AND linked.composer_id = 293), 'musicbrainz:84af6ec8-73d6-3f12-acd2-07c2dad2810c', 11, NULL, 'Not What I Expected', 'Not What I Expected', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:84af6ec8-73d6-3f12-acd2-07c2dad2810c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16122 AND linked.composer_id = 293), 'musicbrainz:07a940ca-2b15-36f2-9b54-7b444657269a', 12, NULL, 'Handwriting', 'Handwriting', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:07a940ca-2b15-36f2-9b54-7b444657269a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18057 AND linked.composer_id = 293), 'musicbrainz:7c55e443-75b3-3401-98ed-4108fc9890a3', 13, NULL, 'The Failed Visit', 'The Failed Visit', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7c55e443-75b3-3401-98ed-4108fc9890a3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32921 AND linked.composer_id = 293), 'musicbrainz:cd93e509-566d-3d2f-9dc4-b5becdb2c20f', 14, NULL, 'Verdict', 'Verdict', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cd93e509-566d-3d2f-9dc4-b5becdb2c20f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17692 AND linked.composer_id = 293), 'musicbrainz:66a17812-c41b-3365-a428-2c83f8503ef2', 15, NULL, 'Mail', 'Mail', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:66a17812-c41b-3365-a428-2c83f8503ef2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16534 AND linked.composer_id = 293), 'musicbrainz:1fc18be9-e806-3601-92e6-770cb7d66e46', 16, NULL, 'Letters', 'Letters', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1fc18be9-e806-3601-92e6-770cb7d66e46'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18419 AND linked.composer_id = 293), 'musicbrainz:93a3718c-83ad-3207-b622-d94992c1929d', 17, NULL, 'I Have No One Else to Ask', 'I Have No One Else to Ask', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:93a3718c-83ad-3207-b622-d94992c1929d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18305 AND linked.composer_id = 293), 'musicbrainz:8d4a9d18-3c26-301a-9ff9-fbc516fc8145', 18, NULL, 'Piles of Books', 'Piles of Books', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8d4a9d18-3c26-301a-9ff9-fbc516fc8145'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16318 AND linked.composer_id = 293), 'musicbrainz:12ee6d48-b85b-3cb7-b682-0653b2ca6436', 19, NULL, 'Who Was She?', 'Who Was She?', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:12ee6d48-b85b-3cb7-b682-0653b2ca6436'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16122, 16309, 16318, 16534, 17012, 17178, 17692, 17832, 17894, 18057, 18175, 18305, 18359, 18419, 18656, 18762, 19320, 19550, 32921) AND piece.composer_id = 293
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 니코 멀리 · 영화 <Joshua> 사운드트랙
-- 음반: Joshua (https://musicbrainz.org/release-group/e48320a0-dd4c-3bc7-865d-97fd0ff89785)
-- 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Joshua> 사운드트랙', 'Joshua (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2007, 'manual', 1
FROM composers c
WHERE c.id = 293
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Joshua> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18838 AND linked.composer_id = 293), 'musicbrainz:adf7d641-7d99-48ec-845f-dc733315da0f', 1, NULL, 'New Baby', 'New Baby', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:adf7d641-7d99-48ec-845f-dc733315da0f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17587 AND linked.composer_id = 293), 'musicbrainz:60531832-1e12-46e9-a9ce-f747b78d40d8', 2, NULL, 'Choking', 'Choking', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:60531832-1e12-46e9-a9ce-f747b78d40d8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18242 AND linked.composer_id = 293), 'musicbrainz:89a5bb2f-bf5b-4519-927a-954a629f7507', 3, NULL, 'A Lot to Say', 'A Lot to Say', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:89a5bb2f-bf5b-4519-927a-954a629f7507'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19261 AND linked.composer_id = 293), 'musicbrainz:c95460c6-6556-4f5b-b1ae-cc60b96bd671', 4, NULL, 'Mummification', 'Mummification', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c95460c6-6556-4f5b-b1ae-cc60b96bd671'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16969 AND linked.composer_id = 293), 'musicbrainz:3a7fe468-2a25-4328-8b84-349aacc69306', 5, NULL, '47 Days Old', '47 Days Old', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3a7fe468-2a25-4328-8b84-349aacc69306'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17480 AND linked.composer_id = 293), 'musicbrainz:59138cd3-bd59-4d83-91a3-4101e9fa0a88', 6, NULL, 'The Park', 'The Park', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:59138cd3-bd59-4d83-91a3-4101e9fa0a88'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16909 AND linked.composer_id = 293), 'musicbrainz:3692bd3c-eba2-46cc-9e70-f4c0e1c92183', 7, NULL, 'Buster', 'Buster', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3692bd3c-eba2-46cc-9e70-f4c0e1c92183'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18468 AND linked.composer_id = 293), 'musicbrainz:96ca9416-3775-49f1-b063-2a7ffc4cc88a', 8, NULL, 'Through the Ceiling', 'Through the Ceiling', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:96ca9416-3775-49f1-b063-2a7ffc4cc88a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32917 AND linked.composer_id = 293), 'musicbrainz:3334b148-96e2-48c6-a3d8-3dee0f2e1882', 9, NULL, 'Hide and Seek', 'Hide and Seek', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3334b148-96e2-48c6-a3d8-3dee0f2e1882'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:60bf9439-04a5-45c3-bb1d-25bfb5e24bc9', 10, NULL, '63 Days Old', '63 Days Old', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:60bf9439-04a5-45c3-bb1d-25bfb5e24bc9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 20044 AND linked.composer_id = 293), 'musicbrainz:fc481b5c-7388-4ed7-990f-b930c643f4fe', 11, NULL, 'Seth and Apep', 'Seth and Apep', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fc481b5c-7388-4ed7-990f-b930c643f4fe'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17133 AND linked.composer_id = 293), 'musicbrainz:44b6a2af-8fc2-4f6a-8571-b508d20e730c', 12, NULL, 'Home Video', 'Home Video', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:44b6a2af-8fc2-4f6a-8571-b508d20e730c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18351 AND linked.composer_id = 293), 'musicbrainz:8fb7d8fd-20b6-4a2f-83fb-9ed18aa2959b', 13, NULL, 'Formula', 'Formula', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8fb7d8fd-20b6-4a2f-83fb-9ed18aa2959b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18624 AND linked.composer_id = 293), 'musicbrainz:a102b9a0-3362-418d-9cd6-20109bbde87c', 14, NULL, 'Textbook Abuse', 'Textbook Abuse', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a102b9a0-3362-418d-9cd6-20109bbde87c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 16099 AND linked.composer_id = 293), 'musicbrainz:066e86af-5358-449a-90c0-2e03f68e3275', 15, NULL, 'Joshua Hiding', 'Joshua Hiding', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:066e86af-5358-449a-90c0-2e03f68e3275'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19681 AND linked.composer_id = 293), 'musicbrainz:e6032d30-276c-4f2d-b009-fba9e84d6abe', 16, NULL, 'Nobody Will Ever Love You', 'Nobody Will Ever Love You', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <Joshua> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e6032d30-276c-4f2d-b009-fba9e84d6abe'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16099, 16909, 16969, 17133, 17480, 17587, 18242, 18351, 18468, 18624, 18838, 19261, 19681, 20044, 32917) AND piece.composer_id = 293
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 니코 멀리 · 영화 <킬 유어 달링> 사운드트랙
-- 음반: Kill Your Darlings (https://musicbrainz.org/release-group/1b252ee9-6d7a-4225-b991-6e37d770b967)
-- 한국어 위키백과 「킬 유어 달링」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <킬 유어 달링> 사운드트랙', 'Kill Your Darlings (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2013, 'manual', 1
FROM composers c
WHERE c.id = 293
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <킬 유어 달링> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 17982 AND linked.composer_id = 293), 'musicbrainz:77f478b5-c61a-43bb-ac04-ad6a965b8013', 1, NULL, 'Body in Water', 'Body in Water', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:77f478b5-c61a-43bb-ac04-ad6a965b8013'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18376 AND linked.composer_id = 293), 'musicbrainz:91594e55-e285-4162-86f0-54765ad872d3', 2, NULL, 'Columbia', 'Columbia', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:91594e55-e285-4162-86f0-54765ad872d3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19358 AND linked.composer_id = 293), 'musicbrainz:cfd1cce9-4532-49e8-a751-8b2effef0689', 3, NULL, 'Typing', 'Typing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cfd1cce9-4532-49e8-a751-8b2effef0689'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18267 AND linked.composer_id = 293), 'musicbrainz:8b2c1c91-f25a-43d2-a323-2a6bcc57dee4', 4, NULL, 'The Murder', 'The Murder', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8b2c1c91-f25a-43d2-a323-2a6bcc57dee4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18388 AND linked.composer_id = 293), 'musicbrainz:91c85208-7d3a-4347-8e59-c040fb366288', 5, NULL, 'Allen & Lucien', 'Allen & Lucien', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:91c85208-7d3a-4347-8e59-c040fb366288'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19349 AND linked.composer_id = 293), 'musicbrainz:cf7c23bd-8531-4d00-9bdd-bc5d835e3e92', 6, NULL, 'Letter', 'Letter', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cf7c23bd-8531-4d00-9bdd-bc5d835e3e92'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 15991 AND linked.composer_id = 293), 'musicbrainz:0022e55e-5ff8-48e8-aa4e-dd6e3b2cd05c', 7, NULL, 'Plan on a Boat', 'Plan on a Boat', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0022e55e-5ff8-48e8-aa4e-dd6e3b2cd05c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 19980 AND linked.composer_id = 293), 'musicbrainz:f840c9c6-de66-4058-b6dd-0633a022f73b', 8, NULL, 'The Library', 'The Library', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f840c9c6-de66-4058-b6dd-0633a022f73b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 18755 AND linked.composer_id = 293), 'musicbrainz:a8b1ec89-0928-4395-8d2b-668fa0caec11', 9, NULL, 'Self-Defense', 'Self-Defense', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 293 AND p.title = '영화 <킬 유어 달링> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a8b1ec89-0928-4395-8d2b-668fa0caec11'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (15991, 17982, 18267, 18376, 18388, 18755, 19349, 19358, 19980) AND piece.composer_id = 293
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <전쟁의 안개> 사운드트랙
-- 음반: The Fog of War (https://musicbrainz.org/release-group/cc3b8675-f16e-3a1c-910d-d2b943c852e5)
-- 한국어 위키백과 「전쟁의 안개 (영화)」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <전쟁의 안개> 사운드트랙', 'The Fog of War (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2003, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <전쟁의 안개> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32799 AND linked.composer_id = 93), 'musicbrainz:89aef528-9932-4de8-932b-cb63dd741247', 1, NULL, '100,000 People', '100,000 People', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:89aef528-9932-4de8-932b-cb63dd741247'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11228 AND linked.composer_id = 93), 'musicbrainz:fc1bf91e-7f5a-4d9b-9624-2c7f2bb982b2', 2, NULL, 'Target Destruction', 'Target Destruction', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fc1bf91e-7f5a-4d9b-9624-2c7f2bb982b2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:70f16bf8-df8b-4418-b69c-29c37ccc999c', 3, NULL, 'Revolution in the Pentagon', 'Revolution in the Pentagon', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:70f16bf8-df8b-4418-b69c-29c37ccc999c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9303 AND linked.composer_id = 93), 'musicbrainz:6fafe0d6-1f1f-444e-85dc-9b8ee6fbaaff', 4, NULL, 'Low Evil', 'Low Evil', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6fafe0d6-1f1f-444e-85dc-9b8ee6fbaaff'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10224 AND linked.composer_id = 93), 'musicbrainz:b1005133-7317-4c21-a814-5f96ef8dad34', 5, NULL, 'Blind Moles', 'Blind Moles', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b1005133-7317-4c21-a814-5f96ef8dad34'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11024 AND linked.composer_id = 93), 'musicbrainz:ed2df71d-1be6-4f04-9aa0-985d200c985f', 6, NULL, 'Behind the Moon', 'Behind the Moon', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ed2df71d-1be6-4f04-9aa0-985d200c985f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8289 AND linked.composer_id = 93), 'musicbrainz:288db5c6-c42b-48f8-9c48-3b228106a152', 7, NULL, 'November 1, 1967', 'November 1, 1967', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:288db5c6-c42b-48f8-9c48-3b228106a152'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8663 AND linked.composer_id = 93), 'musicbrainz:43369432-792d-424c-b8f0-b2879db0b7b3', 8, NULL, 'IBM Punch Cards', 'IBM Punch Cards', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:43369432-792d-424c-b8f0-b2879db0b7b3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10808 AND linked.composer_id = 93), 'musicbrainz:dd389297-4051-4609-93a7-80bae09c7bd6', 9, NULL, 'The War to End All Wars', 'The War to End All Wars', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dd389297-4051-4609-93a7-80bae09c7bd6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7816 AND linked.composer_id = 93), 'musicbrainz:05a272e7-39c1-45db-bcec-dc4b2d861403', 10, NULL, 'Statistical Control', 'Statistical Control', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:05a272e7-39c1-45db-bcec-dc4b2d861403'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9237 AND linked.composer_id = 93), 'musicbrainz:6b5d6197-faed-4f22-a3b3-5b6aef531108', 11, NULL, 'A New Weapon', 'A New Weapon', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6b5d6197-faed-4f22-a3b3-5b6aef531108'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10844 AND linked.composer_id = 93), 'musicbrainz:dfc65848-4a6f-42b3-be21-ddcc4a01ff1f', 12, NULL, 'Damned If I Don’t', 'Damned If I Don’t', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dfc65848-4a6f-42b3-be21-ddcc4a01ff1f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:a73c5b39-2e60-459f-a4a1-d12f4013e866', 13, NULL, 'The Family', 'The Family', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a73c5b39-2e60-459f-a4a1-d12f4013e866'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:9c5e28d9-2b3d-410a-b283-504d272bbcaf', 14, NULL, 'Chengtu', 'Chengtu', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9c5e28d9-2b3d-410a-b283-504d272bbcaf'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9623 AND linked.composer_id = 93), 'musicbrainz:85e8b60c-811f-47d8-8cad-d1ca9a8c9602', 15, NULL, 'Dominoes', 'Dominoes', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:85e8b60c-811f-47d8-8cad-d1ca9a8c9602'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7970 AND linked.composer_id = 93), 'musicbrainz:1050d2c9-3f8a-4a18-8315-4765158a4fe2', 16, NULL, '67 Cities', '67 Cities', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1050d2c9-3f8a-4a18-8315-4765158a4fe2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9115 AND linked.composer_id = 93), 'musicbrainz:61d96e22-e9bb-4c94-a31a-d92f549b76ca', 17, NULL, 'Rolling Thunder', 'Rolling Thunder', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:61d96e22-e9bb-4c94-a31a-d92f549b76ca'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:fa685153-2bce-45dd-b813-8938d69552ce', 18, NULL, 'Invitation', 'Invitation', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fa685153-2bce-45dd-b813-8938d69552ce'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11021 AND linked.composer_id = 93), 'musicbrainz:ecda2c02-3863-4f07-bfff-593bf9427700', 19, NULL, 'Success', 'Success', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ecda2c02-3863-4f07-bfff-593bf9427700'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9675 AND linked.composer_id = 93), 'musicbrainz:8a015726-3c1f-462b-a3f3-b39deef5c293', 20, NULL, 'Data', 'Data', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8a015726-3c1f-462b-a3f3-b39deef5c293'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7897 AND linked.composer_id = 93), 'musicbrainz:0ae870f2-df1b-451b-be60-9552d08e157b', 21, NULL, 'Across the World', 'Across the World', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0ae870f2-df1b-451b-be60-9552d08e157b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10140 AND linked.composer_id = 93), 'musicbrainz:ab1c0c15-7a38-495a-9213-2f1ce67c2ca2', 22, NULL, '5 Weeks', '5 Weeks', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ab1c0c15-7a38-495a-9213-2f1ce67c2ca2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8293 AND linked.composer_id = 93), 'musicbrainz:28ccb959-0b7a-410a-9429-656488132455', 23, NULL, 'Norman Morrison', 'Norman Morrison', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:28ccb959-0b7a-410a-9429-656488132455'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11239 AND linked.composer_id = 93), 'musicbrainz:fd0e71f8-c14d-4186-af12-7ffeb752e955', 24, NULL, 'Snowing', 'Snowing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fd0e71f8-c14d-4186-af12-7ffeb752e955'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10935 AND linked.composer_id = 93), 'musicbrainz:e70f92e9-5764-47f0-9915-97568526b98a', 25, NULL, 'Gulf of Tonkin', 'Gulf of Tonkin', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e70f92e9-5764-47f0-9915-97568526b98a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8808 AND linked.composer_id = 93), 'musicbrainz:4d671e76-a93d-431a-ac5e-7d8eef619056', 26, NULL, 'Return From Vietnam', 'Return From Vietnam', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4d671e76-a93d-431a-ac5e-7d8eef619056'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8160 AND linked.composer_id = 93), 'musicbrainz:1d66e449-26c8-4f39-bede-d92165035990', 27, NULL, 'Private and Public', 'Private and Public', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1d66e449-26c8-4f39-bede-d92165035990'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8566 AND linked.composer_id = 93), 'musicbrainz:3b15e258-1eef-4f4f-8dbc-bd740ec5f7eb', 28, NULL, 'Unilateralism', 'Unilateralism', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3b15e258-1eef-4f4f-8dbc-bd740ec5f7eb'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10650 AND linked.composer_id = 93), 'musicbrainz:d186270a-28ed-4df2-89a0-67c1ef4e1ff9', 29, NULL, 'Why Are We Here?', 'Why Are We Here?', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d186270a-28ed-4df2-89a0-67c1ef4e1ff9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10345 AND linked.composer_id = 93), 'musicbrainz:ba724409-52c1-4f13-9bbc-113726f87b27', 30, NULL, 'Body Count', 'Body Count', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ba724409-52c1-4f13-9bbc-113726f87b27'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9622 AND linked.composer_id = 93), 'musicbrainz:85e680e4-5377-4af6-951a-41888b5b86e8', 31, NULL, 'The Light That Failed', 'The Light That Failed', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:85e680e4-5377-4af6-951a-41888b5b86e8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10141 AND linked.composer_id = 93), 'musicbrainz:ab324a2b-1da9-42e5-aac5-68e38c43047e', 32, NULL, 'No Second Chance', 'No Second Chance', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ab324a2b-1da9-42e5-aac5-68e38c43047e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9569 AND linked.composer_id = 93), 'musicbrainz:823d09a4-5e4c-4363-bc39-d3ad9aebc3d0', 33, NULL, 'The Fog of War', 'The Fog of War', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <전쟁의 안개> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:823d09a4-5e4c-4363-bc39-d3ad9aebc3d0'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7816, 7897, 7970, 8160, 8289, 8293, 8566, 8663, 8808, 9115, 9237, 9303, 9569, 9622, 9623, 9675, 10140, 10141, 10224, 10345, 10650, 10808, 10844, 10935, 11021, 11024, 11228, 11239, 32799) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <노트 온 스캔들> 사운드트랙
-- 음반: Notes on a Scandal: Original Motion Picture Soundtrack (https://musicbrainz.org/release-group/99dee06c-b763-3fd5-b16f-d7f78c00a9bd)
-- 한국어 위키백과 「노트 온 스캔들」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <노트 온 스캔들> 사운드트랙', 'Notes on a Scandal: Original Motion Picture Soundtrack', 'album', 'screen', 'soundtrack', 2006, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <노트 온 스캔들> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10496 AND linked.composer_id = 93), 'musicbrainz:c5eecbf2-40de-4cde-a91b-7da0c57b9e9b', 1, NULL, 'First Day of School', 'First Day of School', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c5eecbf2-40de-4cde-a91b-7da0c57b9e9b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10677 AND linked.composer_id = 93), 'musicbrainz:d3641cd0-91b8-4eed-b128-50e8ab7f8ce1', 2, NULL, 'The History', 'The History', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d3641cd0-91b8-4eed-b128-50e8ab7f8ce1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32810 AND linked.composer_id = 93), 'musicbrainz:2fb5b08b-5c68-4209-9447-9e2245b5530c', 3, NULL, 'Invitation', 'Invitation', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2fb5b08b-5c68-4209-9447-9e2245b5530c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9216 AND linked.composer_id = 93), 'musicbrainz:6a26b783-d21e-429f-b4c7-01e954527804', 4, NULL, 'The Harts', 'The Harts', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6a26b783-d21e-429f-b4c7-01e954527804'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32806 AND linked.composer_id = 93), 'musicbrainz:765f69c1-f732-4a3b-8b5d-9f695b57b9cb', 5, NULL, 'Discovery', 'Discovery', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:765f69c1-f732-4a3b-8b5d-9f695b57b9cb'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32805 AND linked.composer_id = 93), 'musicbrainz:969e30b0-957a-4b9e-b29b-cb46755bd4b3', 6, NULL, 'Confession', 'Confession', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:969e30b0-957a-4b9e-b29b-cb46755bd4b3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11201 AND linked.composer_id = 93), 'musicbrainz:fa47ec50-4039-44c6-9663-b94664faa6d1', 7, NULL, 'Stalking', 'Stalking', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fa47ec50-4039-44c6-9663-b94664faa6d1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10670 AND linked.composer_id = 93), 'musicbrainz:d29d0443-cb15-4b88-801c-16a32bc6092d', 8, NULL, 'Courage', 'Courage', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d29d0443-cb15-4b88-801c-16a32bc6092d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10176 AND linked.composer_id = 93), 'musicbrainz:add0c05c-d877-4c89-ba98-ba995a5fcd47', 9, NULL, 'Sheba & Steven', 'Sheba & Steven', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:add0c05c-d877-4c89-ba98-ba995a5fcd47'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9509 AND linked.composer_id = 93), 'musicbrainz:7dae2462-9e49-47e3-8334-2a12c319b634', 10, NULL, 'The Promise', 'The Promise', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7dae2462-9e49-47e3-8334-2a12c319b634'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8575 AND linked.composer_id = 93), 'musicbrainz:3c6d9a84-0c74-4a4e-ba14-53142bb19723', 11, NULL, 'Good Girl', 'Good Girl', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3c6d9a84-0c74-4a4e-ba14-53142bb19723'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8969 AND linked.composer_id = 93), 'musicbrainz:580edbb8-3dce-4ccf-b469-551e239b611b', 12, NULL, 'Sheba’s Longing', 'Sheba’s Longing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:580edbb8-3dce-4ccf-b469-551e239b611b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8972 AND linked.composer_id = 93), 'musicbrainz:583f49bc-7d09-41f1-9b88-d274fbc66121', 13, NULL, 'Someone in Your Garden', 'Someone in Your Garden', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:583f49bc-7d09-41f1-9b88-d274fbc66121'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7744 AND linked.composer_id = 93), 'musicbrainz:012c3edf-fa7b-4bb7-949b-9d8788f68b31', 14, NULL, 'A Life Lived Together', 'A Life Lived Together', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:012c3edf-fa7b-4bb7-949b-9d8788f68b31'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10186 AND linked.composer_id = 93), 'musicbrainz:ae6671db-e510-4937-89c0-56d5f78c110d', 15, NULL, 'Someone Has Died', 'Someone Has Died', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ae6671db-e510-4937-89c0-56d5f78c110d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32802 AND linked.composer_id = 93), 'musicbrainz:dd217905-36b4-466e-b92f-66f86edd8d77', 16, NULL, 'Betrayal', 'Betrayal', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:dd217905-36b4-466e-b92f-66f86edd8d77'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11274 AND linked.composer_id = 93), 'musicbrainz:fe98605b-27e7-48f6-83ff-8239c43b22b0', 17, NULL, 'It’s Your Choice', 'It’s Your Choice', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fe98605b-27e7-48f6-83ff-8239c43b22b0'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10632 AND linked.composer_id = 93), 'musicbrainz:d0199c39-8698-4990-b9ff-2e0130ce1f22', 18, NULL, 'Barbara’s House', 'Barbara’s House', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d0199c39-8698-4990-b9ff-2e0130ce1f22'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10348 AND linked.composer_id = 93), 'musicbrainz:bab38aa3-72c9-4b8b-83a6-dcbc8f2abb99', 19, NULL, 'Going Home', 'Going Home', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bab38aa3-72c9-4b8b-83a6-dcbc8f2abb99'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10057 AND linked.composer_id = 93), 'musicbrainz:a51ac254-0334-491c-8009-4eff9873255b', 20, NULL, 'I Knew Her', 'I Knew Her', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <노트 온 스캔들> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a51ac254-0334-491c-8009-4eff9873255b'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7744, 8575, 8969, 8972, 9216, 9509, 10057, 10176, 10186, 10348, 10496, 10632, 10670, 10677, 11201, 11274, 32802, 32805, 32806, 32810) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <Jenipapo> 사운드트랙
-- 음반: From the Philip Glass Recording Archive, Volume III: Film Scores: Jenipapo (https://musicbrainz.org/release-group/03593d51-4ace-4706-96c2-6d69b39d56ee)
-- 음반 「From the Philip Glass Recording Archive, Volume III: Film Scores: Jenipapo」, 위키데이터 Q10306639(1995년 영화)
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Jenipapo> 사운드트랙', 'Jenipapo (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1995, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Jenipapo> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8604 AND linked.composer_id = 93), 'musicbrainz:3fa91c8d-d9c5-4132-8c4f-a79d66a3c417', 1, NULL, 'Jenipapo', 'Jenipapo', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3fa91c8d-d9c5-4132-8c4f-a79d66a3c417'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7804 AND linked.composer_id = 93), 'musicbrainz:04c61c6d-0bd9-4580-953a-70d4e38dea91', 2, NULL, 'Coleman’s Theme', 'Coleman’s Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:04c61c6d-0bd9-4580-953a-70d4e38dea91'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11270 AND linked.composer_id = 93), 'musicbrainz:fe26de98-2ec6-4fb4-992b-7f0295d72c19', 3, NULL, 'Political Connections', 'Political Connections', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fe26de98-2ec6-4fb4-992b-7f0295d72c19'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11042 AND linked.composer_id = 93), 'musicbrainz:eeb0ab03-19b1-4907-b5fd-989a1ef5815c', 4, NULL, 'Father Stephen Lewis', 'Father Stephen Lewis', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:eeb0ab03-19b1-4907-b5fd-989a1ef5815c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11170 AND linked.composer_id = 93), 'musicbrainz:f85ce92d-46b1-4930-a000-0790cb7d203d', 5, NULL, 'Disappearance', 'Disappearance', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f85ce92d-46b1-4930-a000-0790cb7d203d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8235 AND linked.composer_id = 93), 'musicbrainz:247da6bb-ff51-4695-b953-26e37bbae96a', 6, NULL, 'Land‐Grab', 'Land‐Grab', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:247da6bb-ff51-4695-b953-26e37bbae96a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9010 AND linked.composer_id = 93), 'musicbrainz:5a73e8bf-0f71-4559-bbca-01b787ba7d66', 7, NULL, 'Remaining Silent Now', 'Remaining Silent Now', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5a73e8bf-0f71-4559-bbca-01b787ba7d66'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10457 AND linked.composer_id = 93), 'musicbrainz:c375b091-9a62-480e-94e3-e8f273054a01', 8, NULL, 'Connected Politically', 'Connected Politically', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c375b091-9a62-480e-94e3-e8f273054a01'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10423 AND linked.composer_id = 93), 'musicbrainz:c0602095-5c2d-4b41-92d0-5569b95d16e1', 9, NULL, 'Coleman’s Dilemma', 'Coleman’s Dilemma', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c0602095-5c2d-4b41-92d0-5569b95d16e1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9967 AND linked.composer_id = 93), 'musicbrainz:9f37c3e1-c29a-4326-8628-d0507dcb4af1', 10, NULL, 'The Reclamation Bill', 'The Reclamation Bill', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9f37c3e1-c29a-4326-8628-d0507dcb4af1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11125 AND linked.composer_id = 93), 'musicbrainz:f534f6c9-e609-446c-8db3-9050950f94d1', 11, NULL, 'Journalism 101', 'Journalism 101', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f534f6c9-e609-446c-8db3-9050950f94d1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10253 AND linked.composer_id = 93), 'musicbrainz:b37f0993-f608-4996-ab69-a26d199ce1d1', 12, NULL, 'Bahia', 'Bahia', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b37f0993-f608-4996-ab69-a26d199ce1d1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8690 AND linked.composer_id = 93), 'musicbrainz:45529cef-e672-49c9-9ae6-99df4fca49a1', 13, NULL, 'Coleman’s Consequences', 'Coleman’s Consequences', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:45529cef-e672-49c9-9ae6-99df4fca49a1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11222 AND linked.composer_id = 93), 'musicbrainz:fbba9da2-d0d7-41ef-afcf-6fdf0d1741d8', 14, NULL, 'The Interview', 'The Interview', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fbba9da2-d0d7-41ef-afcf-6fdf0d1741d8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8149 AND linked.composer_id = 93), 'musicbrainz:1c88ab65-30ee-43df-b6d5-d9c6d9e7950a', 15, NULL, 'Where We Go', 'Where We Go', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1c88ab65-30ee-43df-b6d5-d9c6d9e7950a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8029 AND linked.composer_id = 93), 'musicbrainz:139b64d4-a659-48f7-834d-eca335b8a96b', 16, NULL, 'Jenipapo Finale', 'Jenipapo Finale', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:139b64d4-a659-48f7-834d-eca335b8a96b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9257 AND linked.composer_id = 93), 'musicbrainz:6c9ee6a3-ca67-42f6-b75b-d856a38ea08b', 17, NULL, 'Ignorant Sky', 'Ignorant Sky', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Jenipapo> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6c9ee6a3-ca67-42f6-b75b-d856a38ea08b'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7804, 8029, 8149, 8235, 8604, 8690, 9010, 9257, 9967, 10253, 10423, 10457, 11042, 11125, 11170, 11222, 11270) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <비밀요원> 사운드트랙
-- 음반: The Secret Agent: Music From the Original Soundtrack (https://musicbrainz.org/release-group/1ac20882-5c82-32c1-852a-9c388e4ae4ea)
-- 한국어 위키백과 「비밀요원 (영화)」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <비밀요원> 사운드트랙', 'The Secret Agent: Music From the Original Soundtrack', 'album', 'screen', 'soundtrack', 1996, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <비밀요원> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9581 AND linked.composer_id = 93), 'musicbrainz:833f68ed-3340-4529-bce2-59f628b695bc', 1, NULL, 'Secret Agent', 'Secret Agent', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:833f68ed-3340-4529-bce2-59f628b695bc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9390 AND linked.composer_id = 93), 'musicbrainz:756403a0-ee86-4a4a-b24b-cd9942f2c2b8', 2, NULL, 'Winnie Remembers', 'Winnie Remembers', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:756403a0-ee86-4a4a-b24b-cd9942f2c2b8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9250 AND linked.composer_id = 93), 'musicbrainz:6c61affe-e2c1-4d2d-977e-e0d2e1eae515', 3, NULL, 'Verloc and the Russian Embassy', 'Verloc and the Russian Embassy', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6c61affe-e2c1-4d2d-977e-e0d2e1eae515'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8427 AND linked.composer_id = 93), 'musicbrainz:32091d64-8aaf-4bf1-bcd6-b15324ade610', 4, NULL, 'Blood on the Stairs', 'Blood on the Stairs', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:32091d64-8aaf-4bf1-bcd6-b15324ade610'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7862 AND linked.composer_id = 93), 'musicbrainz:08bc8221-dcec-4a57-b38d-c2aa3e6f170e', 5, NULL, 'The First Meridian', 'The First Meridian', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:08bc8221-dcec-4a57-b38d-c2aa3e6f170e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10339 AND linked.composer_id = 93), 'musicbrainz:ba0bcb2a-b240-4298-9a5b-e0b6dde0e305', 6, NULL, 'Emigration', 'Emigration', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ba0bcb2a-b240-4298-9a5b-e0b6dde0e305'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9061 AND linked.composer_id = 93), 'musicbrainz:5e02ad44-3b05-405b-b961-cff27364d171', 7, NULL, 'Trust', 'Trust', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5e02ad44-3b05-405b-b961-cff27364d171'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8234 AND linked.composer_id = 93), 'musicbrainz:244975fc-6c9f-4f1d-9fa4-21cab5936f8a', 8, NULL, 'Winnie?', 'Winnie?', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:244975fc-6c9f-4f1d-9fa4-21cab5936f8a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9779 AND linked.composer_id = 93), 'musicbrainz:91a06216-b0b4-4f41-b0f1-8e93dfd306ff', 9, NULL, 'Explosives', 'Explosives', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:91a06216-b0b4-4f41-b0f1-8e93dfd306ff'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10656 AND linked.composer_id = 93), 'musicbrainz:d1e27a4b-ad6b-4232-8a6f-0fed0ede1b32', 10, NULL, 'All the Money', 'All the Money', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d1e27a4b-ad6b-4232-8a6f-0fed0ede1b32'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11079 AND linked.composer_id = 93), 'musicbrainz:f1c40a11-aa43-4e5f-8053-5cc5f7298749', 11, NULL, 'Simple', 'Simple', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f1c40a11-aa43-4e5f-8053-5cc5f7298749'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8288 AND linked.composer_id = 93), 'musicbrainz:2854a3ba-d690-4bae-9c04-21ef8f0ca2a8', 12, NULL, 'Roast Beef', 'Roast Beef', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2854a3ba-d690-4bae-9c04-21ef8f0ca2a8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8499 AND linked.composer_id = 93), 'musicbrainz:36cefd00-b8de-42b5-a27c-d689a14531c5', 13, NULL, 'Safe Journey', 'Safe Journey', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:36cefd00-b8de-42b5-a27c-d689a14531c5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9016 AND linked.composer_id = 93), 'musicbrainz:5ab6f648-c7ba-4e9a-91b3-bd9cffc40aa1', 14, NULL, 'Ossipon Is Tempted', 'Ossipon Is Tempted', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5ab6f648-c7ba-4e9a-91b3-bd9cffc40aa1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8374 AND linked.composer_id = 93), 'musicbrainz:2e828bf4-3314-43eb-9d95-6ec9e4d3519c', 15, NULL, 'Winnie Goes to the Sea', 'Winnie Goes to the Sea', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2e828bf4-3314-43eb-9d95-6ec9e4d3519c'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8208 AND linked.composer_id = 93), 'musicbrainz:20ea0d46-9dd1-43a6-8772-fa85d4f3152d', 16, NULL, 'Secret Agent Ending', 'Secret Agent Ending', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <비밀요원> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:20ea0d46-9dd1-43a6-8772-fa85d4f3152d'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7862, 8208, 8234, 8288, 8374, 8427, 8499, 9016, 9061, 9250, 9390, 9581, 9779, 10339, 10656, 11079) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <Les Animaux amoureux> 사운드트랙
-- 음반: Les Animaux amoureux (https://musicbrainz.org/release-group/0d885855-0a6d-4413-ab1c-c38d8e2ebc98)
-- 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Les Animaux amoureux> 사운드트랙', 'Les Animaux amoureux (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2007, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Les Animaux amoureux> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9637 AND linked.composer_id = 93), 'musicbrainz:86b18b03-e2f6-467d-8eef-0f710bd4832d', 1, NULL, 'L''Envol des cygnes', 'L''Envol des cygnes', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:86b18b03-e2f6-467d-8eef-0f710bd4832d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8932 AND linked.composer_id = 93), 'musicbrainz:55c47473-414c-4c0a-a05b-9f7808042c10', 2, NULL, 'La Toilette', 'La Toilette', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:55c47473-414c-4c0a-a05b-9f7808042c10'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8365 AND linked.composer_id = 93), 'musicbrainz:2e1bb249-74f6-4850-8415-de1fb7e83790', 3, NULL, 'Les Regards des flairs', 'Les Regards des flairs', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2e1bb249-74f6-4850-8415-de1fb7e83790'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9632 AND linked.composer_id = 93), 'musicbrainz:864cc23a-fb6d-4318-847d-eeae2924cfc6', 4, NULL, 'Les Combats', 'Les Combats', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:864cc23a-fb6d-4318-847d-eeae2924cfc6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9941 AND linked.composer_id = 93), 'musicbrainz:9c7778c6-ad9e-4c27-a78d-37c573ec6fd7', 5, NULL, 'Le Ballet des oiseaux', 'Le Ballet des oiseaux', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9c7778c6-ad9e-4c27-a78d-37c573ec6fd7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9103 AND linked.composer_id = 93), 'musicbrainz:6114a98d-eb1e-47fb-8446-f9594db3ff58', 6, NULL, 'La Naissance du faon', 'La Naissance du faon', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6114a98d-eb1e-47fb-8446-f9594db3ff58'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10033 AND linked.composer_id = 93), 'musicbrainz:a384d7e4-7f26-493d-b37d-586d54e0fee3', 7, NULL, 'Le Paon et les Grues japonaises', 'Le Paon et les Grues japonaises', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a384d7e4-7f26-493d-b37d-586d54e0fee3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10902 AND linked.composer_id = 93), 'musicbrainz:e515ac4b-bf0c-4fdd-83d6-4c2f49b5979d', 8, NULL, 'La Course sur l''eau des grèbes', 'La Course sur l''eau des grèbes', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e515ac4b-bf0c-4fdd-83d6-4c2f49b5979d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9671 AND linked.composer_id = 93), 'musicbrainz:898e5c8e-02a1-4731-acfe-3599aacc591b', 9, NULL, 'Les Kangourous', 'Les Kangourous', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:898e5c8e-02a1-4731-acfe-3599aacc591b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9684 AND linked.composer_id = 93), 'musicbrainz:8a8d73bd-5f40-4758-bb34-1766ae4fd71f', 10, NULL, 'Des insectes aux baleines', 'Des insectes aux baleines', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8a8d73bd-5f40-4758-bb34-1766ae4fd71f'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10340 AND linked.composer_id = 93), 'musicbrainz:ba204612-c01a-412b-84df-700b8c2ecd87', 11, NULL, 'Les Couples heureux', 'Les Couples heureux', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ba204612-c01a-412b-84df-700b8c2ecd87'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8666 AND linked.composer_id = 93), 'musicbrainz:435ae272-4951-4125-9782-bd6a7463e0b1', 12, NULL, 'Les Orangs outans et les Petits Canards', 'Les Orangs outans et les Petits Canards', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:435ae272-4951-4125-9782-bd6a7463e0b1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11167 AND linked.composer_id = 93), 'musicbrainz:f82c5b7d-17c7-4302-a461-8bd96c34cca7', 13, NULL, 'Des gazelles aux kangourous', 'Des gazelles aux kangourous', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:f82c5b7d-17c7-4302-a461-8bd96c34cca7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8524 AND linked.composer_id = 93), 'musicbrainz:386a1cd3-01b5-4edb-b9de-aba6f0431498', 14, NULL, 'Le Retour des animaux', 'Le Retour des animaux', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:386a1cd3-01b5-4edb-b9de-aba6f0431498'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8754 AND linked.composer_id = 93), 'musicbrainz:49c83478-05a9-44cd-b86e-28bfed5de832', 15, NULL, 'Les cygnes reviennent', 'Les cygnes reviennent', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Animaux amoureux> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:49c83478-05a9-44cd-b86e-28bfed5de832'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (8365, 8524, 8666, 8754, 8932, 9103, 9632, 9637, 9671, 9684, 9941, 10033, 10340, 10902, 11167) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <Roving Mars> 사운드트랙
-- 음반: Roving Mars (https://musicbrainz.org/release-group/55563a8f-b437-3a23-b5e2-1a7e8d18107e)
-- 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Roving Mars> 사운드트랙', 'Roving Mars (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2006, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Roving Mars> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8928 AND linked.composer_id = 93), 'musicbrainz:5597b1b3-db80-4325-838e-9bb48282a3cc', 1, NULL, 'Opening Titles', 'Opening Titles', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5597b1b3-db80-4325-838e-9bb48282a3cc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8068 AND linked.composer_id = 93), 'musicbrainz:16a27706-a8c2-4e70-ad00-4cd0d0c939c5', 2, NULL, 'Robot Geologist', 'Robot Geologist', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:16a27706-a8c2-4e70-ad00-4cd0d0c939c5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9231 AND linked.composer_id = 93), 'musicbrainz:6b2a4664-f3d3-4ca7-b3fd-0b893233e534', 3, NULL, 'Origami Spacekraft', 'Origami Spacekraft', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6b2a4664-f3d3-4ca7-b3fd-0b893233e534'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9929 AND linked.composer_id = 93), 'musicbrainz:9bb6777f-7fc3-4fbc-92ba-6363a62a9541', 4, NULL, 'Spirit and Opportunity', 'Spirit and Opportunity', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9bb6777f-7fc3-4fbc-92ba-6363a62a9541'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9588 AND linked.composer_id = 93), 'musicbrainz:837a0fb6-f2fa-429d-bb7e-f0d300aa6c4e', 5, NULL, 'Eyes, Hands, Wheels', 'Eyes, Hands, Wheels', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:837a0fb6-f2fa-429d-bb7e-f0d300aa6c4e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9261 AND linked.composer_id = 93), 'musicbrainz:6cbbb7f6-ca55-4fba-bd46-9ff9f7e8aaa1', 6, NULL, 'So Much of Our Hopes', 'So Much of Our Hopes', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:6cbbb7f6-ca55-4fba-bd46-9ff9f7e8aaa1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7837 AND linked.composer_id = 93), 'musicbrainz:06d5db73-9123-417f-9c08-e3cd7ae93af7', 7, NULL, '7 Months After Launch', '7 Months After Launch', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:06d5db73-9123-417f-9c08-e3cd7ae93af7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10360 AND linked.composer_id = 93), 'musicbrainz:bb8a21fe-6bfb-44d1-86c7-2105ae29c9ef', 8, NULL, 'Unfolding', 'Unfolding', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bb8a21fe-6bfb-44d1-86c7-2105ae29c9ef'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8794 AND linked.composer_id = 93), 'musicbrainz:4c90a1d7-e263-4f20-9115-810e8735df90', 9, NULL, 'Sediments', 'Sediments', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4c90a1d7-e263-4f20-9115-810e8735df90'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9933 AND linked.composer_id = 93), 'musicbrainz:9c0fe835-4ce1-4f0a-a099-208b674d9393', 10, NULL, 'Landing', 'Landing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9c0fe835-4ce1-4f0a-a099-208b674d9393'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7870 AND linked.composer_id = 93), 'musicbrainz:095480b7-0efb-404f-891a-15f1c5c76215', 11, NULL, 'Opportunity vs. Spirit', 'Opportunity vs. Spirit', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:095480b7-0efb-404f-891a-15f1c5c76215'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10762 AND linked.composer_id = 93), 'musicbrainz:d9b62f20-f318-4fc3-8372-a65bc3b374bd', 12, NULL, 'Floating in Space', 'Floating in Space', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d9b62f20-f318-4fc3-8372-a65bc3b374bd'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8727 AND linked.composer_id = 93), 'musicbrainz:478d9c81-b976-4e6f-b245-d72180babaf5', 13, NULL, 'Life Itself', 'Life Itself', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Roving Mars> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:478d9c81-b976-4e6f-b245-d72180babaf5'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7837, 7870, 8068, 8727, 8794, 8928, 9231, 9261, 9588, 9929, 9933, 10360, 10762) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <카산드라 드림> 사운드트랙
-- 음반: Cassandra’s Dream (https://musicbrainz.org/release-group/eda649f2-453e-3270-aa14-a4880aceab3f)
-- 한국어 위키백과 「카산드라 드림」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <카산드라 드림> 사운드트랙', 'Cassandra’s Dream (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2007, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <카산드라 드림> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9087 AND linked.composer_id = 93), 'musicbrainz:5fff0486-5fde-429f-85bb-f54a6fc5051d', 1, NULL, 'Cassandra’s Dream', 'Cassandra’s Dream', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5fff0486-5fde-429f-85bb-f54a6fc5051d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10133 AND linked.composer_id = 93), 'musicbrainz:aaa63cbf-b494-4e67-a1ee-15c0e068ead9', 2, NULL, 'Buying the Boat', 'Buying the Boat', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:aaa63cbf-b494-4e67-a1ee-15c0e068ead9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10774 AND linked.composer_id = 93), 'musicbrainz:da3dc732-f174-465e-a655-67b4d7cc2f2d', 3, NULL, 'Sailing', 'Sailing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:da3dc732-f174-465e-a655-67b4d7cc2f2d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9839 AND linked.composer_id = 93), 'musicbrainz:96510b0d-13dd-4df7-ad9f-9c6f3c1be5dc', 4, NULL, 'The Cockney Brothers', 'The Cockney Brothers', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:96510b0d-13dd-4df7-ad9f-9c6f3c1be5dc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32800 AND linked.composer_id = 93), 'musicbrainz:516b5ded-9207-4b1f-b4b4-f7e27b3f99d2', 5, NULL, 'A Drive in the Country', 'A Drive in the Country', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:516b5ded-9207-4b1f-b4b4-f7e27b3f99d2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10429 AND linked.composer_id = 93), 'musicbrainz:c0f8b140-16c8-42a5-9653-b82c9efc96fe', 6, NULL, 'Angela', 'Angela', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c0f8b140-16c8-42a5-9653-b82c9efc96fe'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8941 AND linked.composer_id = 93), 'musicbrainz:5677a819-faf5-4943-9679-e6d27e213c62', 7, NULL, 'Howard’s Request / In the Apt.', 'Howard’s Request / In the Apt.', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5677a819-faf5-4943-9679-e6d27e213c62'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11017 AND linked.composer_id = 93), 'musicbrainz:ec7f4af5-c24b-4a7f-8e55-d2a53041a253', 8, NULL, 'The Pursuit & Murder in the Park', 'The Pursuit & Murder in the Park', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ec7f4af5-c24b-4a7f-8e55-d2a53041a253'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32821 AND linked.composer_id = 93), 'musicbrainz:30bfdc95-59f4-4e73-a7e9-c093050c7687', 9, NULL, 'Suspicion', 'Suspicion', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:30bfdc95-59f4-4e73-a7e9-c093050c7687'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11202 AND linked.composer_id = 93), 'musicbrainz:fa4855aa-7148-409b-be3a-b714d81d56f4', 10, NULL, 'The Plot Unravels', 'The Plot Unravels', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fa4855aa-7148-409b-be3a-b714d81d56f4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7975 AND linked.composer_id = 93), 'musicbrainz:10d03123-0769-4fb5-aea5-a1d08d232547', 11, NULL, 'Death on the Boat', 'Death on the Boat', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:10d03123-0769-4fb5-aea5-a1d08d232547'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9938 AND linked.composer_id = 93), 'musicbrainz:9c53cc76-4668-4e6b-baaa-606f15d6c854', 12, NULL, 'Cassandra’s Dream Finale', 'Cassandra’s Dream Finale', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <카산드라 드림> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9c53cc76-4668-4e6b-baaa-606f15d6c854'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7975, 8941, 9087, 9839, 9938, 10133, 10429, 10774, 11017, 11202, 32800, 32821) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <Undertow> 사운드트랙
-- 음반: The Music of Undertow (https://musicbrainz.org/release-group/ed2eed57-0de9-38ea-82f6-f3234557ffdf)
-- 음반 「The Music of Undertow」, 위키데이터 Q571309(2004년 영화)
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Undertow> 사운드트랙', 'Undertow (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2004, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Undertow> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32831 AND linked.composer_id = 93), 'musicbrainz:2aa9f0e9-c38e-480d-bf9f-049b6970f1d1', 1, NULL, 'The Kiss', 'The Kiss', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:2aa9f0e9-c38e-480d-bf9f-049b6970f1d1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11284 AND linked.composer_id = 93), 'musicbrainz:ff874899-ed27-402e-ba8e-823685c907a7', 2, NULL, 'Car Ride', 'Car Ride', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ff874899-ed27-402e-ba8e-823685c907a7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:b44ad847-3bfa-4911-b1da-29d0d001fd7e', 3, NULL, 'The Chase', 'The Chase', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b44ad847-3bfa-4911-b1da-29d0d001fd7e'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:9ff6c7de-913b-4b21-97b1-eaed5b677dcb', 4, NULL, 'The Family', 'The Family', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9ff6c7de-913b-4b21-97b1-eaed5b677dcb'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9424 AND linked.composer_id = 93), 'musicbrainz:77dcacba-9b0b-498a-9ac6-51740577c6ab', 5, NULL, 'Chris and the Model Airplane', 'Chris and the Model Airplane', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:77dcacba-9b0b-498a-9ac6-51740577c6ab'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32825 AND linked.composer_id = 93), 'musicbrainz:b86420fc-e449-4f0e-a6ca-eadfa31cf3a3', 6, NULL, 'The Argument', 'The Argument', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b86420fc-e449-4f0e-a6ca-eadfa31cf3a3'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:1a325edb-ba42-4277-a4d5-77d042f8cbc7', 7, NULL, 'Deel’s Song', 'Deel’s Song', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1a325edb-ba42-4277-a4d5-77d042f8cbc7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10037 AND linked.composer_id = 93), 'musicbrainz:a3f7e3e1-8a84-4e9d-9654-dbf048585cef', 8, NULL, 'Golden Coins', 'Golden Coins', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a3f7e3e1-8a84-4e9d-9654-dbf048585cef'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8873 AND linked.composer_id = 93), 'musicbrainz:51a1f419-f3e3-47bd-9cce-f99b415198b7', 9, NULL, 'Running Away', 'Running Away', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:51a1f419-f3e3-47bd-9cce-f99b415198b7'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9456 AND linked.composer_id = 93), 'musicbrainz:7a8f2154-0997-4c75-98d4-a5b00428048a', 10, NULL, 'Through the Woods', 'Through the Woods', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7a8f2154-0997-4c75-98d4-a5b00428048a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9379 AND linked.composer_id = 93), 'musicbrainz:74da06f0-e854-4185-b22e-f3ce9d92520a', 11, NULL, 'Backwoods Couple', 'Backwoods Couple', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:74da06f0-e854-4185-b22e-f3ce9d92520a'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10587 AND linked.composer_id = 93), 'musicbrainz:cc820796-f311-493d-bd81-651e9e9893e8', 12, NULL, 'Shipyard', 'Shipyard', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:cc820796-f311-493d-bd81-651e9e9893e8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8449 AND linked.composer_id = 93), 'musicbrainz:330d8215-548c-425a-9397-85265fb3daf9', 13, NULL, 'Junkyard', 'Junkyard', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:330d8215-548c-425a-9397-85265fb3daf9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11058 AND linked.composer_id = 93), 'musicbrainz:ef9b4291-07f0-4bde-87b1-7201685e2adb', 14, NULL, 'Abandoned Factory', 'Abandoned Factory', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ef9b4291-07f0-4bde-87b1-7201685e2adb'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10328 AND linked.composer_id = 93), 'musicbrainz:b9489956-1cb2-4f50-838a-7f7a182baba8', 15, NULL, 'The Ending', 'The Ending', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Undertow> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b9489956-1cb2-4f50-838a-7f7a182baba8'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (8449, 8873, 9379, 9424, 9456, 10037, 10328, 10587, 11058, 11284, 32825, 32831) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <North Star> 사운드트랙
-- 음반: North Star (https://musicbrainz.org/release-group/e4b29074-0744-33ab-a47b-59a69df40ae6)
-- 마크 디 수베로 다큐멘터리 「North Star」(1977) 음악, 한국어 문서 없음
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <North Star> 사운드트랙', 'North Star (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1977, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <North Star> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10271 AND linked.composer_id = 93), 'musicbrainz:b4c533bc-721d-31f2-a65b-e2c52aa1e287', 1, NULL, 'Étoile polaire (North Star)', 'Étoile polaire (North Star)', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b4c533bc-721d-31f2-a65b-e2c52aa1e287'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10936 AND linked.composer_id = 93), 'musicbrainz:e711648a-62e0-3b72-b90b-ff99fd349d1b', 2, NULL, 'Victor’s Lament', 'Victor’s Lament', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e711648a-62e0-3b72-b90b-ff99fd349d1b'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10389 AND linked.composer_id = 93), 'musicbrainz:bdcc4f24-21c9-324b-8669-4a542bc336f5', 3, NULL, 'River Run', 'River Run', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bdcc4f24-21c9-324b-8669-4a542bc336f5'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9971 AND linked.composer_id = 93), 'musicbrainz:9f9af5df-facf-4897-955c-74324a9d0abc', 4, NULL, 'Mon père, mon père', 'Mon père, mon père', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9f9af5df-facf-4897-955c-74324a9d0abc'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10763 AND linked.composer_id = 93), 'musicbrainz:d9b6f690-75ff-40ec-990c-4a24e3ca7e27', 5, NULL, 'Are Years What? (For Marianne Moore)', 'Are Years What? (For Marianne Moore)', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:d9b6f690-75ff-40ec-990c-4a24e3ca7e27'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8867 AND linked.composer_id = 93), 'musicbrainz:517ee9a4-007f-4c49-a313-52258b978fdd', 6, NULL, 'Lady Day', 'Lady Day', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:517ee9a4-007f-4c49-a313-52258b978fdd'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7793 AND linked.composer_id = 93), 'musicbrainz:043d2316-25bd-4746-8a4b-1b14d64ca818', 7, NULL, 'Ange des orages', 'Ange des orages', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:043d2316-25bd-4746-8a4b-1b14d64ca818'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8606 AND linked.composer_id = 93), 'musicbrainz:3fbcc848-224d-3ecc-97ee-59ffe502ec73', 8, NULL, 'Ave', 'Ave', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:3fbcc848-224d-3ecc-97ee-59ffe502ec73'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10411 AND linked.composer_id = 93), 'musicbrainz:bfb0bc4a-8959-4743-a028-88eb62d8f7ae', 9, NULL, 'Ik‐Ook', 'Ik‐Ook', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:bfb0bc4a-8959-4743-a028-88eb62d8f7ae'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:b8a8517c-4d9b-4531-a4a0-6e25ee148252', 10, NULL, 'Montage', 'Montage', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <North Star> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b8a8517c-4d9b-4531-a4a0-6e25ee148252'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7793, 8606, 8867, 9971, 10271, 10389, 10411, 10763, 10936) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <Les Regrets> 사운드트랙
-- 음반: Les Regrets (https://musicbrainz.org/release-group/63c03e57-f33c-41d0-af96-e2f356bdb904)
-- 위키데이터 Q3235113(2009년 영화)
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <Les Regrets> 사운드트랙', 'Les Regrets (Original Soundtrack)', 'album', 'screen', 'soundtrack', 2009, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <Les Regrets> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9056 AND linked.composer_id = 93), 'musicbrainz:5da992ff-7c2f-4173-8caa-3444286fcce1', 1, NULL, 'Facades', 'Facades', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:5da992ff-7c2f-4173-8caa-3444286fcce1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10885 AND linked.composer_id = 93), 'musicbrainz:e38c9bd3-7095-43c5-b3f1-5fa3fc3bda80', 2, NULL, 'Love Divided By', 'Love Divided By', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e38c9bd3-7095-43c5-b3f1-5fa3fc3bda80'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:e3302ac7-afe3-4342-93cf-5e0ab1b1c976', 3, NULL, '12 Pieces for a Ballet: Variation No. 1', '12 Pieces for a Ballet: Variation No. 1', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e3302ac7-afe3-4342-93cf-5e0ab1b1c976'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9785 AND linked.composer_id = 93), 'musicbrainz:91fac579-c97f-49e0-bb8f-86daa27c70ef', 4, NULL, 'In the Upper Room, Pt. 1', 'In the Upper Room, Pt. 1', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:91fac579-c97f-49e0-bb8f-86daa27c70ef'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10257 AND linked.composer_id = 93), 'musicbrainz:b3a61d82-6b8a-4598-bf03-dd9d1e32cfd8', 5, NULL, 'Closing', 'Closing', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:b3a61d82-6b8a-4598-bf03-dd9d1e32cfd8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, NULL, 'musicbrainz:1c66085a-d67c-4004-9213-38c7505390f9', 6, NULL, '12 Pieces for a Ballet: Variation No. 2', '12 Pieces for a Ballet: Variation No. 2', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1c66085a-d67c-4004-9213-38c7505390f9'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9092 AND linked.composer_id = 93), 'musicbrainz:605a0884-fb9e-44a8-821a-e04b4a56e8e1', 7, NULL, 'In the Upper Room, Pt. 2', 'In the Upper Room, Pt. 2', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:605a0884-fb9e-44a8-821a-e04b4a56e8e1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10091 AND linked.composer_id = 93), 'musicbrainz:a757f72d-4d9c-451e-8e46-4a0b71727e6d', 8, NULL, 'In the Upper Room, Pt. 3', 'In the Upper Room, Pt. 3', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:a757f72d-4d9c-451e-8e46-4a0b71727e6d'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9433 AND linked.composer_id = 93), 'musicbrainz:78f255f0-9f76-4dae-80a2-5050ab26fa39', 9, NULL, 'Floe 87', 'Floe 87', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <Les Regrets> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:78f255f0-9f76-4dae-80a2-5050ab26fa39'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (9056, 9092, 9433, 9785, 10091, 10257, 10885) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <캔디맨 2> 사운드트랙
-- 음반: Candyman 2: Farewell To The Flesh (Original 1995 Motion Picture Soundtrack) (https://musicbrainz.org/release-group/042fcca7-e3b2-4df1-8aa4-846d4d535ee0)
-- 한국어 위키백과 「캔디맨 2」
INSERT INTO pieces
    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)
SELECT c.id, '영화 <캔디맨 2> 사운드트랙', 'Candyman: Farewell to the Flesh (Original Soundtrack)', 'album', 'screen', 'soundtrack', 1995, 'manual', 1
FROM composers c
WHERE c.id = 93
AND NOT EXISTS (
    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = '영화 <캔디맨 2> 사운드트랙'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10877 AND linked.composer_id = 93), 'musicbrainz:e2b48b4c-2542-433a-9534-7e810d0a8423', 1, NULL, 'Daniel''s Flashback', 'Daniel''s Flashback', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <캔디맨 2> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e2b48b4c-2542-433a-9534-7e810d0a8423'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10535 AND linked.composer_id = 93), 'musicbrainz:c8e95b45-e317-4190-bb83-493b4bc9c885', 2, NULL, 'The Slave Quarters', 'The Slave Quarters', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <캔디맨 2> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:c8e95b45-e317-4190-bb83-493b4bc9c885'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9158 AND linked.composer_id = 93), 'musicbrainz:64f4d732-9655-4b97-8171-58dff47258c1', 3, NULL, 'Annie''s Theme', 'Annie''s Theme', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <캔디맨 2> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:64f4d732-9655-4b97-8171-58dff47258c1'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8995 AND linked.composer_id = 93), 'musicbrainz:59a7bf65-6e65-4dca-a396-8f9f02baf6b4', 4, NULL, 'All Falls Apart', 'All Falls Apart', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <캔디맨 2> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:59a7bf65-6e65-4dca-a396-8f9f02baf6b4'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8173 AND linked.composer_id = 93), 'musicbrainz:1e8e96b5-705e-4623-8409-f847f4f1f4f2', 5, NULL, 'The Demise of Candyman', 'The Demise of Candyman', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <캔디맨 2> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:1e8e96b5-705e-4623-8409-f847f4f1f4f2'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7874 AND linked.composer_id = 93), 'musicbrainz:0996679d-d239-4942-9b1f-a92e34d221bd', 6, NULL, 'Reverend''s Walk', 'Reverend''s Walk', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.composer_id = 93 AND p.title = '영화 <캔디맨 2> 사운드트랙' AND p.origin = 'manual'
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0996679d-d239-4942-9b1f-a92e34d221bd'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7874, 8173, 8995, 9158, 10535, 10877) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화음악 <Visitors>
-- 음반: Visitors (https://musicbrainz.org/release-group/dcb20df9-1681-4246-8c11-689f6a22611f)
-- 이미 있는 「영화음악 <Visitors>」(part 0개)에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 9443 AND piece.composer_id = 93 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE pieces piece SET piece.composition_year = 2013
WHERE piece.id = 9443 AND piece.composer_id = 93 AND piece.composition_year IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8414 AND linked.composer_id = 93), 'musicbrainz:31731b67-0088-4f7b-8b88-ae3d932f4387', 1, NULL, 'Novus Ordo Seclorum', 'Novus Ordo Seclorum', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 9443 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:31731b67-0088-4f7b-8b88-ae3d932f4387'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9754 AND linked.composer_id = 93), 'musicbrainz:8f817a58-9099-4a03-b3ad-f65ed07c3dd6', 2, NULL, 'The Day Room', 'The Day Room', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 9443 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:8f817a58-9099-4a03-b3ad-f65ed07c3dd6'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 11022 AND linked.composer_id = 93), 'musicbrainz:ecfc7005-f902-4385-9c32-60bf7f99c4ef', 3, NULL, 'Off Planet, Part 1', 'Off Planet, Part 1', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 9443 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:ecfc7005-f902-4385-9c32-60bf7f99c4ef'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9616 AND linked.composer_id = 93), 'musicbrainz:85628d6a-448e-4d0d-8113-5ddae6ed38ed', 4, NULL, 'Off Planet, Part 2', 'Off Planet, Part 2', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 9443 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:85628d6a-448e-4d0d-8113-5ddae6ed38ed'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 32807 AND linked.composer_id = 93), 'musicbrainz:fc11bec5-d155-40d1-8111-2a2c51a083a8', 5, NULL, 'Gone', 'Gone', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 9443 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:fc11bec5-d155-40d1-8111-2a2c51a083a8'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9856 AND linked.composer_id = 93), 'musicbrainz:97a4e4c7-dbd8-4583-8f70-9f4d3478e33d', 6, NULL, 'The Reciprocal Gaze', 'The Reciprocal Gaze', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 9443 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:97a4e4c7-dbd8-4583-8f70-9f4d3478e33d'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (8414, 9616, 9754, 9856, 11022, 32807) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화음악 <Candyman>
-- 음반: Candyman (Original 1992 Motion Picture Soundtrack) (https://musicbrainz.org/release-group/109c2f2c-8db5-4431-af9a-13741a2e4316)
-- 이미 있는 「영화음악 <Candyman>」(part 1개)에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 32803 AND piece.composer_id = 93 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE pieces piece SET piece.composition_year = 1992
WHERE piece.id = 32803 AND piece.composer_id = 93 AND piece.composition_year IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8907 AND linked.composer_id = 93), 'musicbrainz:540f89bd-71ec-4e2f-bcd5-37bdfcfc3651', 2, NULL, 'Cabrini Green', 'Cabrini Green', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 32803 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:540f89bd-71ec-4e2f-bcd5-37bdfcfc3651'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8772 AND linked.composer_id = 93), 'musicbrainz:4ab78ab7-d95e-4e79-a70a-5477ffeeebca', 3, NULL, 'Floating Candyman', 'Floating Candyman', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 32803 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:4ab78ab7-d95e-4e79-a70a-5477ffeeebca'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 7853 AND linked.composer_id = 93), 'musicbrainz:0803aadd-2951-45f5-9f89-64dc54874984', 4, NULL, 'Return to Cabrini', 'Return to Cabrini', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 32803 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:0803aadd-2951-45f5-9f89-64dc54874984'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 8718 AND linked.composer_id = 93), 'musicbrainz:46dbbf10-8b4d-48f3-a411-d73f4b2d645c', 5, NULL, 'It Was Always You, Helen', 'It Was Always You, Helen', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 32803 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:46dbbf10-8b4d-48f3-a411-d73f4b2d645c'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7853, 8718, 8772, 8907) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화음악 <Candyman>
-- 음반: The Music of Candyman (https://musicbrainz.org/release-group/45d0d5d1-8cfb-3541-8844-05d3ccfeb53b)
-- 같은 영화(1992 「캔디맨」) 음악을 모은 2001 음반, 이미 있는 「영화음악 <Candyman>」에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 32803 AND piece.composer_id = 93 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE piece_parts part
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 32808 AND linked.composer_id = 93)
WHERE part.id = 54360 AND part.piece_id = 32803 AND part.linked_piece_id IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9895 AND linked.composer_id = 93), 'musicbrainz:9a0127a7-15da-419c-9bae-2ca7af78330b', 2, NULL, 'Candyman Suite: Face to Razor', 'Candyman Suite: Face to Razor', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 32803 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:9a0127a7-15da-419c-9bae-2ca7af78330b'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (9895, 32808) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화 <디 아워스> 사운드트랙
-- 음반: The Hours (https://musicbrainz.org/release-group/2383f95d-3452-31e9-83c9-c86b12edc7f1)
-- 이미 있는 「영화 <디 아워스> 사운드트랙」(part 12개) 뒤에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 355 AND piece.composer_id = 93 AND piece.genre IS NULL AND piece.form_key IS NULL;

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 9493 AND linked.composer_id = 93), 'musicbrainz:7c6d634b-9837-350f-a37f-55a3d4347c40', 13, NULL, '“For Your Own Benefit”', '“For Your Own Benefit”', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 355 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:7c6d634b-9837-350f-a37f-55a3d4347c40'
);

INSERT INTO piece_parts
    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)
SELECT p.id, NULL, (SELECT linked.id FROM pieces linked WHERE linked.id = 10977 AND linked.composer_id = 93), 'musicbrainz:e9d25acb-b474-3216-91d5-63b1000555cc', 14, NULL, 'Vanessa and the Changelings', 'Vanessa and the Changelings', 'EDITOR_REVIEWED', 'manual', 1
FROM pieces p
WHERE p.id = 355 AND p.composer_id = 93
AND NOT EXISTS (
    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = 'musicbrainz:e9d25acb-b474-3216-91d5-63b1000555cc'
);

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (9493, 10977) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 영화음악 <Dracula>
-- 음반: Dracula (https://musicbrainz.org/release-group/85f8acca-aec1-3910-9b9c-a8c883d6a2d3)
-- 이미 있는 「영화음악 <Dracula>」(part 26개)의 같은 이름 part 에 잇기
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id = 8152 AND piece.composer_id = 93 AND piece.genre IS NULL AND piece.form_key IS NULL;

UPDATE piece_parts part
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 32817 AND linked.composer_id = 93)
WHERE part.id = 54330 AND part.piece_id = 8152 AND part.linked_piece_id IS NULL;

UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (32817) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 필립 글래스 · 묶지 않음(곡 하나): From the Philip Glass Recording Archive, Volume IV: Film Scores: Neverwas (https://musicbrainz.org/release-group/80a34ccb-ac22-4b8f-be2d-5d74985a8f18)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (8761) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;


-- ===== 묶음과 따로: 영화 음악 작품과 그 안 곡의 빈 갈래
-- 33888 「McQueen」: 「McQueen」(2018 다큐멘터리 영화 음악, #86 음반 묶음) 갈래가 비어 있어 안 곡까지 사운드트랙으로
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (16051, 16331, 16369, 16388, 16501, 16579, 16706, 16707, 17060, 17268, 17294, 17746, 17774, 17915, 17980, 18125, 18241, 18546, 18604, 18654, 18882, 19016, 19044, 19061, 19182, 19688, 19705, 19766, 19906, 20017, 33888) AND piece.composer_id = 280
  AND piece.genre IS NULL AND piece.form_key IS NULL;

-- 33863 「A Brief History of Time」: 「A Brief History of Time」(1991 에롤 모리스 다큐멘터리 영화 음악, #86 이름 묶음)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (7846, 7932, 7964, 8063, 8185, 8766, 8939, 8957, 8964, 9212, 9460, 9514, 9538, 9584, 9762, 9911, 10282, 10485, 10516, 10971, 33863) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;

-- 8645 「Anima Mundi」: 「Anima Mundi」(1992 고드프리 레조 영화 음악, part 7개)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (8645) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;

-- 10353 「Truman Sleeps」: 「Truman Sleeps」: MB 상위 작품 「The Truman Show」(1998 영화 음악)
UPDATE pieces piece
SET piece.genre = 'screen', piece.form_key = 'soundtrack'
WHERE piece.id IN (10353) AND piece.composer_id = 93
  AND piece.genre IS NULL AND piece.form_key IS NULL;

