-- #111 사운드트랙 음반 안 곡의 제목을 6차 음반 묶음·#86 과 같은 꼴로 바꾼다(12/3 후속 ①).
-- 한국어 「<음반 제목> 중 "<트랙>"」, 영어 「<영화 원제>: <트랙>」(예: 「영화 <전쟁의 안개> 사운드트랙 중 "Abandonment"」).
-- 이 곡들의 잠금은 4·5차 자동 카탈로그가 건 것이라, 덤프 때 제목·영어 제목이 지금도 그대로이고 그 음반의 part 가
-- 이 작품을 가리킬 때만 바꾼다(사람이 그사이 고친 제목은 그대로 둔다). 잠금은 그대로 둔다.
-- 바꾸기 전 제목은 piece_aliases 별칭으로 남겨 「Abandonment」로도 검색된다. 다시 넣어도 같다.

-- 9493: “For Your Own Benefit” → 영화 <디 아워스> 사운드트랙 중 "For Your Own Benefit"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '“For Your Own Benefit”', '“for your own benefit”', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9493 AND piece.composer_id = 93 AND piece.title = '“For Your Own Benefit”' AND piece.title_en = '“For Your Own Benefit”'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 355 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '“for your own benefit”'
);
UPDATE pieces piece
SET piece.title = '영화 <디 아워스> 사운드트랙 중 "For Your Own Benefit"', piece.title_en = 'The Hours: For Your Own Benefit'
WHERE piece.id = 9493 AND piece.composer_id = 93 AND piece.title = '“For Your Own Benefit”' AND piece.title_en = '“For Your Own Benefit”'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 355 AND part.linked_piece_id = piece.id);

-- 10977: Vanessa and the Changelings → 영화 <디 아워스> 사운드트랙 중 "Vanessa and the Changelings"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Vanessa and the Changelings', 'vanessa and the changelings', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10977 AND piece.composer_id = 93 AND piece.title = 'Vanessa and the Changelings' AND piece.title_en = 'Vanessa and the Changelings'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 355 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'vanessa and the changelings'
);
UPDATE pieces piece
SET piece.title = '영화 <디 아워스> 사운드트랙 중 "Vanessa and the Changelings"', piece.title_en = 'The Hours: Vanessa and the Changelings'
WHERE piece.id = 10977 AND piece.composer_id = 93 AND piece.title = 'Vanessa and the Changelings' AND piece.title_en = 'Vanessa and the Changelings'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 355 AND part.linked_piece_id = piece.id);

-- 32817: Renfield → 영화음악 <Dracula> 중 "Renfield"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Renfield', 'renfield', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32817 AND piece.composer_id = 93 AND piece.title = 'Renfield' AND piece.title_en = 'Renfield'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 8152 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'renfield'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Dracula> 중 "Renfield"', piece.title_en = 'Dracula: Renfield'
WHERE piece.id = 32817 AND piece.composer_id = 93 AND piece.title = 'Renfield' AND piece.title_en = 'Renfield'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 8152 AND part.linked_piece_id = piece.id);

-- 8414: Novus Ordo Seclorum → 영화음악 <Visitors> 중 "Novus Ordo Seclorum"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Novus Ordo Seclorum', 'novus ordo seclorum', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8414 AND piece.composer_id = 93 AND piece.title = 'Novus Ordo Seclorum' AND piece.title_en = 'Novus Ordo Seclorum'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'novus ordo seclorum'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Visitors> 중 "Novus Ordo Seclorum"', piece.title_en = 'Visitors: Novus Ordo Seclorum'
WHERE piece.id = 8414 AND piece.composer_id = 93 AND piece.title = 'Novus Ordo Seclorum' AND piece.title_en = 'Novus Ordo Seclorum'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id);

-- 9754: The Day Room → 영화음악 <Visitors> 중 "The Day Room"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Day Room', 'the day room', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9754 AND piece.composer_id = 93 AND piece.title = 'The Day Room' AND piece.title_en = 'The Day Room'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the day room'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Visitors> 중 "The Day Room"', piece.title_en = 'Visitors: The Day Room'
WHERE piece.id = 9754 AND piece.composer_id = 93 AND piece.title = 'The Day Room' AND piece.title_en = 'The Day Room'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id);

-- 11022: Off Planet, Part 1 → 영화음악 <Visitors> 중 "Off Planet, Part 1"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Off Planet, Part 1', 'off planet, part 1', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11022 AND piece.composer_id = 93 AND piece.title = 'Off Planet, Part 1' AND piece.title_en = 'Off Planet, Part 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'off planet, part 1'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Visitors> 중 "Off Planet, Part 1"', piece.title_en = 'Visitors: Off Planet, Part 1'
WHERE piece.id = 11022 AND piece.composer_id = 93 AND piece.title = 'Off Planet, Part 1' AND piece.title_en = 'Off Planet, Part 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id);

-- 9616: Off Planet, Part 2 → 영화음악 <Visitors> 중 "Off Planet, Part 2"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Off Planet, Part 2', 'off planet, part 2', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9616 AND piece.composer_id = 93 AND piece.title = 'Off Planet, Part 2' AND piece.title_en = 'Off Planet, Part 2'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'off planet, part 2'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Visitors> 중 "Off Planet, Part 2"', piece.title_en = 'Visitors: Off Planet, Part 2'
WHERE piece.id = 9616 AND piece.composer_id = 93 AND piece.title = 'Off Planet, Part 2' AND piece.title_en = 'Off Planet, Part 2'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id);

-- 32807: Gone → 영화음악 <Visitors> 중 "Gone"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Gone', 'gone', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32807 AND piece.composer_id = 93 AND piece.title = 'Gone' AND piece.title_en = 'Gone'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'gone'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Visitors> 중 "Gone"', piece.title_en = 'Visitors: Gone'
WHERE piece.id = 32807 AND piece.composer_id = 93 AND piece.title = 'Gone' AND piece.title_en = 'Gone'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id);

-- 9856: The Reciprocal Gaze → 영화음악 <Visitors> 중 "The Reciprocal Gaze"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Reciprocal Gaze', 'the reciprocal gaze', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9856 AND piece.composer_id = 93 AND piece.title = 'The Reciprocal Gaze' AND piece.title_en = 'The Reciprocal Gaze'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the reciprocal gaze'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Visitors> 중 "The Reciprocal Gaze"', piece.title_en = 'Visitors: The Reciprocal Gaze'
WHERE piece.id = 9856 AND piece.composer_id = 93 AND piece.title = 'The Reciprocal Gaze' AND piece.title_en = 'The Reciprocal Gaze'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 9443 AND part.linked_piece_id = piece.id);

-- 19697: Miranda → Prospero’s Books 중 "Miranda"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Miranda', 'miranda', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19697 AND piece.composer_id = 280 AND piece.title = 'Miranda' AND piece.title_en = 'Miranda'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 17627 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'miranda'
);
UPDATE pieces piece
SET piece.title = 'Prospero’s Books 중 "Miranda"', piece.title_en = 'Prospero’s Books: Miranda'
WHERE piece.id = 19697 AND piece.composer_id = 280 AND piece.title = 'Miranda' AND piece.title_en = 'Miranda'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 17627 AND part.linked_piece_id = piece.id);

-- 19544: Come Unto These Yellow Sands → Prospero’s Books 중 "Come Unto These Yellow Sands"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Come Unto These Yellow Sands', 'come unto these yellow sands', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19544 AND piece.composer_id = 280 AND piece.title = 'Come Unto These Yellow Sands' AND piece.title_en = 'Come Unto These Yellow Sands'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 17627 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'come unto these yellow sands'
);
UPDATE pieces piece
SET piece.title = 'Prospero’s Books 중 "Come Unto These Yellow Sands"', piece.title_en = 'Prospero’s Books: Come Unto These Yellow Sands'
WHERE piece.id = 19544 AND piece.composer_id = 280 AND piece.title = 'Come Unto These Yellow Sands' AND piece.title_en = 'Come Unto These Yellow Sands'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 17627 AND part.linked_piece_id = piece.id);

-- 32856: Memorial → 영화음악 <The Cook, The Thief, His Wife and Her Lover> 중 "Memorial"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Memorial', 'memorial', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32856 AND piece.composer_id = 280 AND piece.title = 'Memorial' AND piece.title_en = 'Memorial'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 18496 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'memorial'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Cook, The Thief, His Wife and Her Lover> 중 "Memorial"', piece.title_en = 'The Cook, The Thief, His Wife and Her Lover: Memorial'
WHERE piece.id = 32856 AND piece.composer_id = 280 AND piece.title = 'Memorial' AND piece.title_en = 'Memorial'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 18496 AND part.linked_piece_id = piece.id);

-- 17998: Miserere Paraphrase → 영화음악 <The Cook, The Thief, His Wife and Her Lover> 중 "Miserere Paraphrase"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Miserere Paraphrase', 'miserere paraphrase', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17998 AND piece.composer_id = 280 AND piece.title = 'Miserere Paraphrase' AND piece.title_en = 'Miserere Paraphrase'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 18496 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'miserere paraphrase'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Cook, The Thief, His Wife and Her Lover> 중 "Miserere Paraphrase"', piece.title_en = 'The Cook, The Thief, His Wife and Her Lover: Miserere Paraphrase'
WHERE piece.id = 17998 AND piece.composer_id = 280 AND piece.title = 'Miserere Paraphrase' AND piece.title_en = 'Miserere Paraphrase'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 18496 AND part.linked_piece_id = piece.id);

-- 19513: Miserere (from The Cook, the Thief, his Wife and her Lover) → 영화음악 <The Cook, The Thief, His Wife and Her Lover> 중 "Miserere"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Miserere (from The Cook, the Thief, his Wife and her Lover)', 'miserere (from the cook, the thief, his wife and her lover)', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19513 AND piece.composer_id = 280 AND piece.title = 'Miserere (from The Cook, the Thief, his Wife and her Lover)' AND piece.title_en = 'Miserere (from The Cook, the Thief, his Wife and her Lover)'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 18496 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'miserere (from the cook, the thief, his wife and her lover)'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Cook, The Thief, His Wife and Her Lover> 중 "Miserere"', piece.title_en = 'The Cook, The Thief, His Wife and Her Lover: Miserere'
WHERE piece.id = 19513 AND piece.composer_id = 280 AND piece.title = 'Miserere (from The Cook, the Thief, his Wife and her Lover)' AND piece.title_en = 'Miserere (from The Cook, the Thief, his Wife and her Lover)'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 18496 AND part.linked_piece_id = piece.id);

-- 32858: Queen of the Night → 영화음악 <The Draughtman’s Contract> 중 "Queen of the Night"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Queen of the Night', 'queen of the night', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32858 AND piece.composer_id = 280 AND piece.title = 'Queen of the Night' AND piece.title_en = 'Queen of the Night'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'queen of the night'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Draughtman’s Contract> 중 "Queen of the Night"', piece.title_en = 'The Draughtman’s Contract: Queen of the Night'
WHERE piece.id = 32858 AND piece.composer_id = 280 AND piece.title = 'Queen of the Night' AND piece.title_en = 'Queen of the Night'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id);

-- 32865: The Disposition of the Linen → 영화음악 <The Draughtman’s Contract> 중 "The Disposition of the Linen"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Disposition of the Linen', 'the disposition of the linen', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32865 AND piece.composer_id = 280 AND piece.title = 'The Disposition of the Linen' AND piece.title_en = 'The Disposition of the Linen'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the disposition of the linen'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Draughtman’s Contract> 중 "The Disposition of the Linen"', piece.title_en = 'The Draughtman’s Contract: The Disposition of the Linen'
WHERE piece.id = 32865 AND piece.composer_id = 280 AND piece.title = 'The Disposition of the Linen' AND piece.title_en = 'The Disposition of the Linen'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id);

-- 17838: A Watery Death → 영화음악 <The Draughtman’s Contract> 중 "A Watery Death"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Watery Death', 'a watery death', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17838 AND piece.composer_id = 280 AND piece.title = 'A Watery Death' AND piece.title_en = 'A Watery Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a watery death'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Draughtman’s Contract> 중 "A Watery Death"', piece.title_en = 'The Draughtman’s Contract: A Watery Death'
WHERE piece.id = 17838 AND piece.composer_id = 280 AND piece.title = 'A Watery Death' AND piece.title_en = 'A Watery Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id);

-- 17042: The Garden Is Becoming a Robe Room → 영화음악 <The Draughtman’s Contract> 중 "The Garden Is Becoming a Robe Room"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Garden Is Becoming a Robe Room', 'the garden is becoming a robe room', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17042 AND piece.composer_id = 280 AND piece.title = 'The Garden Is Becoming a Robe Room' AND piece.title_en = 'The Garden Is Becoming a Robe Room'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the garden is becoming a robe room'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Draughtman’s Contract> 중 "The Garden Is Becoming a Robe Room"', piece.title_en = 'The Draughtman’s Contract: The Garden Is Becoming a Robe Room'
WHERE piece.id = 17042 AND piece.composer_id = 280 AND piece.title = 'The Garden Is Becoming a Robe Room' AND piece.title_en = 'The Garden Is Becoming a Robe Room'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id);

-- 18173: Bravura in the Face of Grief → 영화음악 <The Draughtman’s Contract> 중 "Bravura in the Face of Grief"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bravura in the Face of Grief', 'bravura in the face of grief', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18173 AND piece.composer_id = 280 AND piece.title = 'Bravura in the Face of Grief' AND piece.title_en = 'Bravura in the Face of Grief'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bravura in the face of grief'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Draughtman’s Contract> 중 "Bravura in the Face of Grief"', piece.title_en = 'The Draughtman’s Contract: Bravura in the Face of Grief'
WHERE piece.id = 18173 AND piece.composer_id = 280 AND piece.title = 'Bravura in the Face of Grief' AND piece.title_en = 'Bravura in the Face of Grief'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19093 AND part.linked_piece_id = piece.id);

-- 33239: Générique → 영화음악 <Le roi et l'oiseau> 중 "Générique"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Générique', 'générique', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33239 AND piece.composer_id = 290 AND piece.title = 'Générique' AND piece.title_en = 'Générique'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'générique'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Générique"', piece.title_en = 'Le roi et l''oiseau: Générique'
WHERE piece.id = 33239 AND piece.composer_id = 290 AND piece.title = 'Générique' AND piece.title_en = 'Générique'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 16694: Les Appartements Secrets → 영화음악 <Le roi et l'oiseau> 중 "Les Appartements Secrets"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Appartements Secrets', 'les appartements secrets', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16694 AND piece.composer_id = 290 AND piece.title = 'Les Appartements Secrets' AND piece.title_en = 'Les Appartements Secrets'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les appartements secrets'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Les Appartements Secrets"', piece.title_en = 'Le roi et l''oiseau: Les Appartements Secrets'
WHERE piece.id = 16694 AND piece.composer_id = 290 AND piece.title = 'Les Appartements Secrets' AND piece.title_en = 'Les Appartements Secrets'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 16669: La chasse à l'oiseau → 영화음악 <Le roi et l'oiseau> 중 "La chasse à l'oiseau"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La chasse à l''oiseau', 'la chasse à l''oiseau', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16669 AND piece.composer_id = 290 AND piece.title = 'La chasse à l''oiseau' AND piece.title_en = 'La chasse à l''oiseau'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la chasse à l''oiseau'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La chasse à l''oiseau"', piece.title_en = 'Le roi et l''oiseau: La chasse à l''oiseau'
WHERE piece.id = 16669 AND piece.composer_id = 290 AND piece.title = 'La chasse à l''oiseau' AND piece.title_en = 'La chasse à l''oiseau'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 17030: Le Petit Clown → 영화음악 <Le roi et l'oiseau> 중 "Le Petit Clown"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Petit Clown', 'le petit clown', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17030 AND piece.composer_id = 290 AND piece.title = 'Le Petit Clown' AND piece.title_en = 'Le Petit Clown'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le petit clown'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Le Petit Clown"', piece.title_en = 'Le roi et l''oiseau: Le Petit Clown'
WHERE piece.id = 17030 AND piece.composer_id = 290 AND piece.title = 'Le Petit Clown' AND piece.title_en = 'Le Petit Clown'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 19347: Les Deux Rois → 영화음악 <Le roi et l'oiseau> 중 "Les Deux Rois"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Deux Rois', 'les deux rois', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19347 AND piece.composer_id = 290 AND piece.title = 'Les Deux Rois' AND piece.title_en = 'Les Deux Rois'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les deux rois'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Les Deux Rois"', piece.title_en = 'Le roi et l''oiseau: Les Deux Rois'
WHERE piece.id = 19347 AND piece.composer_id = 290 AND piece.title = 'Les Deux Rois' AND piece.title_en = 'Les Deux Rois'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 19647: Les Grands Ateliers du Roi → 영화음악 <Le roi et l'oiseau> 중 "Les Grands Ateliers du Roi"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Grands Ateliers du Roi', 'les grands ateliers du roi', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19647 AND piece.composer_id = 290 AND piece.title = 'Les Grands Ateliers du Roi' AND piece.title_en = 'Les Grands Ateliers du Roi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les grands ateliers du roi'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Les Grands Ateliers du Roi"', piece.title_en = 'Le roi et l''oiseau: Les Grands Ateliers du Roi'
WHERE piece.id = 19647 AND piece.composer_id = 290 AND piece.title = 'Les Grands Ateliers du Roi' AND piece.title_en = 'Les Grands Ateliers du Roi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 16008: La Bergère et le Ramoneur → 영화음악 <Le roi et l'oiseau> 중 "La Bergère et le Ramoneur"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Bergère et le Ramoneur', 'la bergère et le ramoneur', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16008 AND piece.composer_id = 290 AND piece.title = 'La Bergère et le Ramoneur' AND piece.title_en = 'La Bergère et le Ramoneur'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la bergère et le ramoneur'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La Bergère et le Ramoneur"', piece.title_en = 'Le roi et l''oiseau: La Bergère et le Ramoneur'
WHERE piece.id = 16008 AND piece.composer_id = 290 AND piece.title = 'La Bergère et le Ramoneur' AND piece.title_en = 'La Bergère et le Ramoneur'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 16312: Le Portrait du Roi → 영화음악 <Le roi et l'oiseau> 중 "Le Portrait du Roi"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Portrait du Roi', 'le portrait du roi', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16312 AND piece.composer_id = 290 AND piece.title = 'Le Portrait du Roi' AND piece.title_en = 'Le Portrait du Roi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le portrait du roi'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Le Portrait du Roi"', piece.title_en = 'Le roi et l''oiseau: Le Portrait du Roi'
WHERE piece.id = 16312 AND piece.composer_id = 290 AND piece.title = 'Le Portrait du Roi' AND piece.title_en = 'Le Portrait du Roi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 17348: L'escalier Aux Cent-Mille Marches → 영화음악 <Le roi et l'oiseau> 중 "L'escalier Aux Cent-Mille Marches"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'L''escalier Aux Cent-Mille Marches', 'l''escalier aux cent-mille marches', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17348 AND piece.composer_id = 290 AND piece.title = 'L''escalier Aux Cent-Mille Marches' AND piece.title_en = 'L''escalier Aux Cent-Mille Marches'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'l''escalier aux cent-mille marches'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "L''escalier Aux Cent-Mille Marches"', piece.title_en = 'Le roi et l''oiseau: L''escalier Aux Cent-Mille Marches'
WHERE piece.id = 17348 AND piece.composer_id = 290 AND piece.title = 'L''escalier Aux Cent-Mille Marches' AND piece.title_en = 'L''escalier Aux Cent-Mille Marches'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 19207: La Marche Nuptiale → 영화음악 <Le roi et l'oiseau> 중 "La Marche Nuptiale"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Marche Nuptiale', 'la marche nuptiale', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19207 AND piece.composer_id = 290 AND piece.title = 'La Marche Nuptiale' AND piece.title_en = 'La Marche Nuptiale'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la marche nuptiale'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La Marche Nuptiale"', piece.title_en = 'Le roi et l''oiseau: La Marche Nuptiale'
WHERE piece.id = 19207 AND piece.composer_id = 290 AND piece.title = 'La Marche Nuptiale' AND piece.title_en = 'La Marche Nuptiale'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 19069: Carillon → 영화음악 <Le roi et l'oiseau> 중 "Carillon"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Carillon', 'carillon', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19069 AND piece.composer_id = 290 AND piece.title = 'Carillon' AND piece.title_en = 'Carillon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'carillon'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Carillon"', piece.title_en = 'Le roi et l''oiseau: Carillon'
WHERE piece.id = 19069 AND piece.composer_id = 290 AND piece.title = 'Carillon' AND piece.title_en = 'Carillon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 17004: La complainte de l'aveugle → 영화음악 <Le roi et l'oiseau> 중 "La complainte de l'aveugle"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La complainte de l''aveugle', 'la complainte de l''aveugle', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17004 AND piece.composer_id = 290 AND piece.title = 'La complainte de l''aveugle' AND piece.title_en = 'La complainte de l''aveugle'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la complainte de l''aveugle'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La complainte de l''aveugle"', piece.title_en = 'Le roi et l''oiseau: La complainte de l''aveugle'
WHERE piece.id = 17004 AND piece.composer_id = 290 AND piece.title = 'La complainte de l''aveugle' AND piece.title_en = 'La complainte de l''aveugle'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 19542: La Révolte Des Fauves → 영화음악 <Le roi et l'oiseau> 중 "La Révolte Des Fauves"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Révolte Des Fauves', 'la révolte des fauves', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19542 AND piece.composer_id = 290 AND piece.title = 'La Révolte Des Fauves' AND piece.title_en = 'La Révolte Des Fauves'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la révolte des fauves'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La Révolte Des Fauves"', piece.title_en = 'Le roi et l''oiseau: La Révolte Des Fauves'
WHERE piece.id = 19542 AND piece.composer_id = 290 AND piece.title = 'La Révolte Des Fauves' AND piece.title_en = 'La Révolte Des Fauves'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 18764: La Fin du Grand Automate → 영화음악 <Le roi et l'oiseau> 중 "La Fin du Grand Automate"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Fin du Grand Automate', 'la fin du grand automate', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18764 AND piece.composer_id = 290 AND piece.title = 'La Fin du Grand Automate' AND piece.title_en = 'La Fin du Grand Automate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la fin du grand automate'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La Fin du Grand Automate"', piece.title_en = 'Le roi et l''oiseau: La Fin du Grand Automate'
WHERE piece.id = 18764 AND piece.composer_id = 290 AND piece.title = 'La Fin du Grand Automate' AND piece.title_en = 'La Fin du Grand Automate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 33237: Epilogue → 영화음악 <Le roi et l'oiseau> 중 "Epilogue"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Epilogue', 'epilogue', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33237 AND piece.composer_id = 290 AND piece.title = 'Epilogue' AND piece.title_en = 'Epilogue'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'epilogue'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Epilogue"', piece.title_en = 'Le roi et l''oiseau: Epilogue'
WHERE piece.id = 33237 AND piece.composer_id = 290 AND piece.title = 'Epilogue' AND piece.title_en = 'Epilogue'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 17203: Générique Fin → 영화음악 <Le roi et l'oiseau> 중 "Générique Fin"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Générique Fin', 'générique fin', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17203 AND piece.composer_id = 290 AND piece.title = 'Générique Fin' AND piece.title_en = 'Générique Fin'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'générique fin'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Générique Fin"', piece.title_en = 'Le roi et l''oiseau: Générique Fin'
WHERE piece.id = 17203 AND piece.composer_id = 290 AND piece.title = 'Générique Fin' AND piece.title_en = 'Générique Fin'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 17380: La Table Tournante → 영화음악 <Le roi et l'oiseau> 중 "La Table Tournante"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Table Tournante', 'la table tournante', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17380 AND piece.composer_id = 290 AND piece.title = 'La Table Tournante' AND piece.title_en = 'La Table Tournante'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la table tournante'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "La Table Tournante"', piece.title_en = 'Le roi et l''oiseau: La Table Tournante'
WHERE piece.id = 17380 AND piece.composer_id = 290 AND piece.title = 'La Table Tournante' AND piece.title_en = 'La Table Tournante'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 18097: Le Fou du Roi → 영화음악 <Le roi et l'oiseau> 중 "Le Fou du Roi"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Fou du Roi', 'le fou du roi', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18097 AND piece.composer_id = 290 AND piece.title = 'Le Fou du Roi' AND piece.title_en = 'Le Fou du Roi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le fou du roi'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Le roi et l''oiseau> 중 "Le Fou du Roi"', piece.title_en = 'Le roi et l''oiseau: Le Fou du Roi'
WHERE piece.id = 18097 AND piece.composer_id = 290 AND piece.title = 'Le Fou du Roi' AND piece.title_en = 'Le Fou du Roi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 19166 AND part.linked_piece_id = piece.id);

-- 32808: Helen's Theme → 영화음악 <Candyman> 중 "Helen's Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Helen''s Theme', 'helen''s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32808 AND piece.composer_id = 93 AND piece.title = 'Helen''s Theme' AND piece.title_en = 'Helen''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'helen''s theme'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Candyman> 중 "Helen''s Theme"', piece.title_en = 'Candyman: Helen''s Theme'
WHERE piece.id = 32808 AND piece.composer_id = 93 AND piece.title = 'Helen''s Theme' AND piece.title_en = 'Helen''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id);

-- 8907: Cabrini Green → 영화음악 <Candyman> 중 "Cabrini Green"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Cabrini Green', 'cabrini green', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8907 AND piece.composer_id = 93 AND piece.title = 'Cabrini Green' AND piece.title_en = 'Cabrini Green'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'cabrini green'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Candyman> 중 "Cabrini Green"', piece.title_en = 'Candyman: Cabrini Green'
WHERE piece.id = 8907 AND piece.composer_id = 93 AND piece.title = 'Cabrini Green' AND piece.title_en = 'Cabrini Green'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id);

-- 8772: Floating Candyman → 영화음악 <Candyman> 중 "Floating Candyman"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Floating Candyman', 'floating candyman', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8772 AND piece.composer_id = 93 AND piece.title = 'Floating Candyman' AND piece.title_en = 'Floating Candyman'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'floating candyman'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Candyman> 중 "Floating Candyman"', piece.title_en = 'Candyman: Floating Candyman'
WHERE piece.id = 8772 AND piece.composer_id = 93 AND piece.title = 'Floating Candyman' AND piece.title_en = 'Floating Candyman'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id);

-- 7853: Return to Cabrini → 영화음악 <Candyman> 중 "Return to Cabrini"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Return to Cabrini', 'return to cabrini', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7853 AND piece.composer_id = 93 AND piece.title = 'Return to Cabrini' AND piece.title_en = 'Return to Cabrini'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'return to cabrini'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Candyman> 중 "Return to Cabrini"', piece.title_en = 'Candyman: Return to Cabrini'
WHERE piece.id = 7853 AND piece.composer_id = 93 AND piece.title = 'Return to Cabrini' AND piece.title_en = 'Return to Cabrini'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id);

-- 8718: It Was Always You, Helen → 영화음악 <Candyman> 중 "It Was Always You, Helen"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'It Was Always You, Helen', 'it was always you, helen', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8718 AND piece.composer_id = 93 AND piece.title = 'It Was Always You, Helen' AND piece.title_en = 'It Was Always You, Helen'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'it was always you, helen'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Candyman> 중 "It Was Always You, Helen"', piece.title_en = 'Candyman: It Was Always You, Helen'
WHERE piece.id = 8718 AND piece.composer_id = 93 AND piece.title = 'It Was Always You, Helen' AND piece.title_en = 'It Was Always You, Helen'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id);

-- 9895: Face to Razor → 영화음악 <Candyman> 중 "Face to Razor"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Face to Razor', 'face to razor', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9895 AND piece.composer_id = 93 AND piece.title = 'Face to Razor' AND piece.title_en = 'Face to Razor'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'face to razor'
);
UPDATE pieces piece
SET piece.title = '영화음악 <Candyman> 중 "Face to Razor"', piece.title_en = 'Candyman: Face to Razor'
WHERE piece.id = 9895 AND piece.composer_id = 93 AND piece.title = 'Face to Razor' AND piece.title_en = 'Face to Razor'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 32803 AND part.linked_piece_id = piece.id);

-- 17324: Prologue: My Life Before Me → 영화음악 <The Portrait of a Lady> 중 "Prologue: My Life Before Me"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Prologue: My Life Before Me', 'prologue: my life before me', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17324 AND piece.composer_id = 290 AND piece.title = 'Prologue: My Life Before Me' AND piece.title_en = 'Prologue: My Life Before Me'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'prologue: my life before me'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Prologue: My Life Before Me"', piece.title_en = 'The Portrait of a Lady: Prologue: My Life Before Me'
WHERE piece.id = 17324 AND piece.composer_id = 290 AND piece.title = 'Prologue: My Life Before Me' AND piece.title_en = 'Prologue: My Life Before Me'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 18709: Flowers of Firenze → 영화음악 <The Portrait of a Lady> 중 "Flowers of Firenze"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Flowers of Firenze', 'flowers of firenze', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18709 AND piece.composer_id = 290 AND piece.title = 'Flowers of Firenze' AND piece.title_en = 'Flowers of Firenze'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'flowers of firenze'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Flowers of Firenze"', piece.title_en = 'The Portrait of a Lady: Flowers of Firenze'
WHERE piece.id = 18709 AND piece.composer_id = 290 AND piece.title = 'Flowers of Firenze' AND piece.title_en = 'Flowers of Firenze'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 17847: Twilight Cellos → 영화음악 <The Portrait of a Lady> 중 "Twilight Cellos"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Twilight Cellos', 'twilight cellos', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17847 AND piece.composer_id = 290 AND piece.title = 'Twilight Cellos' AND piece.title_en = 'Twilight Cellos'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'twilight cellos'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Twilight Cellos"', piece.title_en = 'The Portrait of a Lady: Twilight Cellos'
WHERE piece.id = 17847 AND piece.composer_id = 290 AND piece.title = 'Twilight Cellos' AND piece.title_en = 'Twilight Cellos'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 19060: A Certain Light → 영화음악 <The Portrait of a Lady> 중 "A Certain Light"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Certain Light', 'a certain light', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19060 AND piece.composer_id = 290 AND piece.title = 'A Certain Light' AND piece.title_en = 'A Certain Light'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a certain light'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "A Certain Light"', piece.title_en = 'The Portrait of a Lady: A Certain Light'
WHERE piece.id = 19060 AND piece.composer_id = 290 AND piece.title = 'A Certain Light' AND piece.title_en = 'A Certain Light'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 16178: Cypresses → 영화음악 <The Portrait of a Lady> 중 "Cypresses"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Cypresses', 'cypresses', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16178 AND piece.composer_id = 290 AND piece.title = 'Cypresses' AND piece.title_en = 'Cypresses'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'cypresses'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Cypresses"', piece.title_en = 'The Portrait of a Lady: Cypresses'
WHERE piece.id = 16178 AND piece.composer_id = 290 AND piece.title = 'Cypresses' AND piece.title_en = 'Cypresses'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 20024: Epilogue: The Portrait of a Lady → 영화음악 <The Portrait of a Lady> 중 "Epilogue: The Portrait of a Lady"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Epilogue: The Portrait of a Lady', 'epilogue: the portrait of a lady', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20024 AND piece.composer_id = 290 AND piece.title = 'Epilogue: The Portrait of a Lady' AND piece.title_en = 'Epilogue: The Portrait of a Lady'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'epilogue: the portrait of a lady'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Epilogue: The Portrait of a Lady"', piece.title_en = 'The Portrait of a Lady: Epilogue: The Portrait of a Lady'
WHERE piece.id = 20024 AND piece.composer_id = 290 AND piece.title = 'Epilogue: The Portrait of a Lady' AND piece.title_en = 'Epilogue: The Portrait of a Lady'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 17553: Phantasms of Love → 영화음악 <The Portrait of a Lady> 중 "Phantasms of Love"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Phantasms of Love', 'phantasms of love', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17553 AND piece.composer_id = 290 AND piece.title = 'Phantasms of Love' AND piece.title_en = 'Phantasms of Love'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'phantasms of love'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Phantasms of Love"', piece.title_en = 'The Portrait of a Lady: Phantasms of Love'
WHERE piece.id = 17553 AND piece.composer_id = 290 AND piece.title = 'Phantasms of Love' AND piece.title_en = 'Phantasms of Love'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 18037: The Kiss → 영화음악 <The Portrait of a Lady> 중 "The Kiss"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Kiss', 'the kiss', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18037 AND piece.composer_id = 290 AND piece.title = 'The Kiss' AND piece.title_en = 'The Kiss'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the kiss'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "The Kiss"', piece.title_en = 'The Portrait of a Lady: The Kiss'
WHERE piece.id = 18037 AND piece.composer_id = 290 AND piece.title = 'The Kiss' AND piece.title_en = 'The Kiss'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 20074: Love Remains → 영화음악 <The Portrait of a Lady> 중 "Love Remains"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Love Remains', 'love remains', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20074 AND piece.composer_id = 290 AND piece.title = 'Love Remains' AND piece.title_en = 'Love Remains'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'love remains'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "Love Remains"', piece.title_en = 'The Portrait of a Lady: Love Remains'
WHERE piece.id = 20074 AND piece.composer_id = 290 AND piece.title = 'Love Remains' AND piece.title_en = 'Love Remains'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 33235: End Credits → 영화음악 <The Portrait of a Lady> 중 "End Credits"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'End Credits', 'end credits', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33235 AND piece.composer_id = 290 AND piece.title = 'End Credits' AND piece.title_en = 'End Credits'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'end credits'
);
UPDATE pieces piece
SET piece.title = '영화음악 <The Portrait of a Lady> 중 "End Credits"', piece.title_en = 'The Portrait of a Lady: End Credits'
WHERE piece.id = 33235 AND piece.composer_id = 290 AND piece.title = 'End Credits' AND piece.title_en = 'End Credits'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 33247 AND part.linked_piece_id = piece.id);

-- 18303: The Morrow → 영화 <가타카> 사운드트랙 중 "The Morrow"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Morrow', 'the morrow', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18303 AND piece.composer_id = 280 AND piece.title = 'The Morrow' AND piece.title_en = 'The Morrow'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the morrow'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The Morrow"', piece.title_en = 'Gattaca: The Morrow'
WHERE piece.id = 18303 AND piece.composer_id = 280 AND piece.title = 'The Morrow' AND piece.title_en = 'The Morrow'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18474: God's Hands → 영화 <가타카> 사운드트랙 중 "God's Hands"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'God''s Hands', 'god''s hands', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18474 AND piece.composer_id = 280 AND piece.title = 'God''s Hands' AND piece.title_en = 'God''s Hands'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'god''s hands'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "God''s Hands"', piece.title_en = 'Gattaca: God''s Hands'
WHERE piece.id = 18474 AND piece.composer_id = 280 AND piece.title = 'God''s Hands' AND piece.title_en = 'God''s Hands'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 19176: The One Moment → 영화 <가타카> 사운드트랙 중 "The One Moment"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The One Moment', 'the one moment', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19176 AND piece.composer_id = 280 AND piece.title = 'The One Moment' AND piece.title_en = 'The One Moment'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the one moment'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The One Moment"', piece.title_en = 'Gattaca: The One Moment'
WHERE piece.id = 19176 AND piece.composer_id = 280 AND piece.title = 'The One Moment' AND piece.title_en = 'The One Moment'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 17135: Traces → 영화 <가타카> 사운드트랙 중 "Traces"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Traces', 'traces', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17135 AND piece.composer_id = 280 AND piece.title = 'Traces' AND piece.title_en = 'Traces'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'traces'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Traces"', piece.title_en = 'Gattaca: Traces'
WHERE piece.id = 17135 AND piece.composer_id = 280 AND piece.title = 'Traces' AND piece.title_en = 'Traces'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18757: The Arrival → 영화 <가타카> 사운드트랙 중 "The Arrival"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Arrival', 'the arrival', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18757 AND piece.composer_id = 280 AND piece.title = 'The Arrival' AND piece.title_en = 'The Arrival'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the arrival'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The Arrival"', piece.title_en = 'Gattaca: The Arrival'
WHERE piece.id = 18757 AND piece.composer_id = 280 AND piece.title = 'The Arrival' AND piece.title_en = 'The Arrival'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 17687: Becoming Jerome → 영화 <가타카> 사운드트랙 중 "Becoming Jerome"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Becoming Jerome', 'becoming jerome', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17687 AND piece.composer_id = 280 AND piece.title = 'Becoming Jerome' AND piece.title_en = 'Becoming Jerome'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'becoming jerome'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Becoming Jerome"', piece.title_en = 'Gattaca: Becoming Jerome'
WHERE piece.id = 17687 AND piece.composer_id = 280 AND piece.title = 'Becoming Jerome' AND piece.title_en = 'Becoming Jerome'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 16462: Call Me Eugene → 영화 <가타카> 사운드트랙 중 "Call Me Eugene"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Call Me Eugene', 'call me eugene', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16462 AND piece.composer_id = 280 AND piece.title = 'Call Me Eugene' AND piece.title_en = 'Call Me Eugene'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'call me eugene'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Call Me Eugene"', piece.title_en = 'Gattaca: Call Me Eugene'
WHERE piece.id = 16462 AND piece.composer_id = 280 AND piece.title = 'Call Me Eugene' AND piece.title_en = 'Call Me Eugene'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 17960: A Borrowed Ladder → 영화 <가타카> 사운드트랙 중 "A Borrowed Ladder"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Borrowed Ladder', 'a borrowed ladder', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17960 AND piece.composer_id = 280 AND piece.title = 'A Borrowed Ladder' AND piece.title_en = 'A Borrowed Ladder'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a borrowed ladder'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "A Borrowed Ladder"', piece.title_en = 'Gattaca: A Borrowed Ladder'
WHERE piece.id = 17960 AND piece.composer_id = 280 AND piece.title = 'A Borrowed Ladder' AND piece.title_en = 'A Borrowed Ladder'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 19084: Further and Further → 영화 <가타카> 사운드트랙 중 "Further and Further"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Further and Further', 'further and further', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19084 AND piece.composer_id = 280 AND piece.title = 'Further and Further' AND piece.title_en = 'Further and Further'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'further and further'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Further and Further"', piece.title_en = 'Gattaca: Further and Further'
WHERE piece.id = 19084 AND piece.composer_id = 280 AND piece.title = 'Further and Further' AND piece.title_en = 'Further and Further'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 20082: Not the Only One → 영화 <가타카> 사운드트랙 중 "Not the Only One"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Not the Only One', 'not the only one', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20082 AND piece.composer_id = 280 AND piece.title = 'Not the Only One' AND piece.title_en = 'Not the Only One'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'not the only one'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Not the Only One"', piece.title_en = 'Gattaca: Not the Only One'
WHERE piece.id = 20082 AND piece.composer_id = 280 AND piece.title = 'Not the Only One' AND piece.title_en = 'Not the Only One'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18497: Second Morrow → 영화 <가타카> 사운드트랙 중 "Second Morrow"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Second Morrow', 'second morrow', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18497 AND piece.composer_id = 280 AND piece.title = 'Second Morrow' AND piece.title_en = 'Second Morrow'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'second morrow'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Second Morrow"', piece.title_en = 'Gattaca: Second Morrow'
WHERE piece.id = 18497 AND piece.composer_id = 280 AND piece.title = 'Second Morrow' AND piece.title_en = 'Second Morrow'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 16550: 즉흥곡 3번 G♭장조 "s" → 영화 <가타카> 사운드트랙 중 "Impromptu for 12 Fingers"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'ko', 'alias', '즉흥곡 3번 G♭장조 "s"', '즉흥곡 3번 g♭장조 "s"', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16550 AND piece.composer_id = 280 AND piece.title = '즉흥곡 3번 G♭장조 "s"' AND piece.title_en = 'Impromptu for 12 Fingers (From Schubert''s "Impromptu in G-flat major, op. 90 no. 3")'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'ko' AND alias.alias_kind = 'alias' AND alias.normalized_value = '즉흥곡 3번 g♭장조 "s"'
);
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Impromptu for 12 Fingers (From Schubert''s "Impromptu in G-flat major, op. 90 no. 3")', 'impromptu for 12 fingers (from schubert''s "impromptu in g-flat major, op. 90 no. 3")', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16550 AND piece.composer_id = 280 AND piece.title = '즉흥곡 3번 G♭장조 "s"' AND piece.title_en = 'Impromptu for 12 Fingers (From Schubert''s "Impromptu in G-flat major, op. 90 no. 3")'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'impromptu for 12 fingers (from schubert''s "impromptu in g-flat major, op. 90 no. 3")'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Impromptu for 12 Fingers"', piece.title_en = 'Gattaca: Impromptu for 12 Fingers'
WHERE piece.id = 16550 AND piece.composer_id = 280 AND piece.title = '즉흥곡 3번 G♭장조 "s"' AND piece.title_en = 'Impromptu for 12 Fingers (From Schubert''s "Impromptu in G-flat major, op. 90 no. 3")'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 19314: The Crossing → 영화 <가타카> 사운드트랙 중 "The Crossing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Crossing', 'the crossing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19314 AND piece.composer_id = 280 AND piece.title = 'The Crossing' AND piece.title_en = 'The Crossing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the crossing'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The Crossing"', piece.title_en = 'Gattaca: The Crossing'
WHERE piece.id = 19314 AND piece.composer_id = 280 AND piece.title = 'The Crossing' AND piece.title_en = 'The Crossing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18549: It Must Be the Light → 영화 <가타카> 사운드트랙 중 "It Must Be the Light"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'It Must Be the Light', 'it must be the light', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18549 AND piece.composer_id = 280 AND piece.title = 'It Must Be the Light' AND piece.title_en = 'It Must Be the Light'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'it must be the light'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "It Must Be the Light"', piece.title_en = 'Gattaca: It Must Be the Light'
WHERE piece.id = 18549 AND piece.composer_id = 280 AND piece.title = 'It Must Be the Light' AND piece.title_en = 'It Must Be the Light'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18410: Only a Matter of Time → 영화 <가타카> 사운드트랙 중 "Only a Matter of Time"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Only a Matter of Time', 'only a matter of time', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18410 AND piece.composer_id = 280 AND piece.title = 'Only a Matter of Time' AND piece.title_en = 'Only a Matter of Time'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'only a matter of time'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Only a Matter of Time"', piece.title_en = 'Gattaca: Only a Matter of Time'
WHERE piece.id = 18410 AND piece.composer_id = 280 AND piece.title = 'Only a Matter of Time' AND piece.title_en = 'Only a Matter of Time'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 20004: I Thought You Wanted to Dance → 영화 <가타카> 사운드트랙 중 "I Thought You Wanted to Dance"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'I Thought You Wanted to Dance', 'i thought you wanted to dance', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20004 AND piece.composer_id = 280 AND piece.title = 'I Thought You Wanted to Dance' AND piece.title_en = 'I Thought You Wanted to Dance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'i thought you wanted to dance'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "I Thought You Wanted to Dance"', piece.title_en = 'Gattaca: I Thought You Wanted to Dance'
WHERE piece.id = 20004 AND piece.composer_id = 280 AND piece.title = 'I Thought You Wanted to Dance' AND piece.title_en = 'I Thought You Wanted to Dance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 17467: Irene's Theme → 영화 <가타카> 사운드트랙 중 "Irene's Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Irene''s Theme', 'irene''s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17467 AND piece.composer_id = 280 AND piece.title = 'Irene''s Theme' AND piece.title_en = 'Irene''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'irene''s theme'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Irene''s Theme"', piece.title_en = 'Gattaca: Irene''s Theme'
WHERE piece.id = 17467 AND piece.composer_id = 280 AND piece.title = 'Irene''s Theme' AND piece.title_en = 'Irene''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18683: Yourself for the Day → 영화 <가타카> 사운드트랙 중 "Yourself for the Day"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Yourself for the Day', 'yourself for the day', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18683 AND piece.composer_id = 280 AND piece.title = 'Yourself for the Day' AND piece.title_en = 'Yourself for the Day'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'yourself for the day'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Yourself for the Day"', piece.title_en = 'Gattaca: Yourself for the Day'
WHERE piece.id = 18683 AND piece.composer_id = 280 AND piece.title = 'Yourself for the Day' AND piece.title_en = 'Yourself for the Day'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 16111: Up Stairs → 영화 <가타카> 사운드트랙 중 "Up Stairs"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Up Stairs', 'up stairs', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16111 AND piece.composer_id = 280 AND piece.title = 'Up Stairs' AND piece.title_en = 'Up Stairs'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'up stairs'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Up Stairs"', piece.title_en = 'Gattaca: Up Stairs'
WHERE piece.id = 16111 AND piece.composer_id = 280 AND piece.title = 'Up Stairs' AND piece.title_en = 'Up Stairs'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 17663: Now That You're Here → 영화 <가타카> 사운드트랙 중 "Now That You're Here"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Now That You''re Here', 'now that you''re here', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17663 AND piece.composer_id = 280 AND piece.title = 'Now That You''re Here' AND piece.title_en = 'Now That You''re Here'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'now that you''re here'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Now That You''re Here"', piece.title_en = 'Gattaca: Now That You''re Here'
WHERE piece.id = 17663 AND piece.composer_id = 280 AND piece.title = 'Now That You''re Here' AND piece.title_en = 'Now That You''re Here'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 19654: The Truth → 영화 <가타카> 사운드트랙 중 "The Truth"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Truth', 'the truth', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19654 AND piece.composer_id = 280 AND piece.title = 'The Truth' AND piece.title_en = 'The Truth'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the truth'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The Truth"', piece.title_en = 'Gattaca: The Truth'
WHERE piece.id = 19654 AND piece.composer_id = 280 AND piece.title = 'The Truth' AND piece.title_en = 'The Truth'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 32867: The Other Side → 영화 <가타카> 사운드트랙 중 "The Other Side"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Other Side', 'the other side', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32867 AND piece.composer_id = 280 AND piece.title = 'The Other Side' AND piece.title_en = 'The Other Side'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the other side'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The Other Side"', piece.title_en = 'Gattaca: The Other Side'
WHERE piece.id = 32867 AND piece.composer_id = 280 AND piece.title = 'The Other Side' AND piece.title_en = 'The Other Side'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 18319: The Departure → 영화 <가타카> 사운드트랙 중 "The Departure"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Departure', 'the departure', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18319 AND piece.composer_id = 280 AND piece.title = 'The Departure' AND piece.title_en = 'The Departure'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the departure'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "The Departure"', piece.title_en = 'Gattaca: The Departure'
WHERE piece.id = 18319 AND piece.composer_id = 280 AND piece.title = 'The Departure' AND piece.title_en = 'The Departure'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 16562: Irene / The Morrow → 영화 <가타카> 사운드트랙 중 "Irene / The Morrow"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Irene / The Morrow', 'irene / the morrow', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16562 AND piece.composer_id = 280 AND piece.title = 'Irene / The Morrow' AND piece.title_en = 'Irene / The Morrow'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'irene / the morrow'
);
UPDATE pieces piece
SET piece.title = '영화 <가타카> 사운드트랙 중 "Irene / The Morrow"', piece.title_en = 'Gattaca: Irene / The Morrow'
WHERE piece.id = 16562 AND piece.composer_id = 280 AND piece.title = 'Irene / The Morrow' AND piece.title_en = 'Irene / The Morrow'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34443 AND part.linked_piece_id = piece.id);

-- 32850: History of the Insipid → 영화 <리버틴> 사운드트랙 중 "History of the Insipid"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'History of the Insipid', 'history of the insipid', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32850 AND piece.composer_id = 280 AND piece.title = 'History of the Insipid' AND piece.title_en = 'History of the Insipid'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'history of the insipid'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "History of the Insipid"', piece.title_en = 'The Libertine: History of the Insipid'
WHERE piece.id = 32850 AND piece.composer_id = 280 AND piece.title = 'History of the Insipid' AND piece.title_en = 'History of the Insipid'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 19597: Upon Drinking in a Bowl → 영화 <리버틴> 사운드트랙 중 "Upon Drinking in a Bowl"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Upon Drinking in a Bowl', 'upon drinking in a bowl', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19597 AND piece.composer_id = 280 AND piece.title = 'Upon Drinking in a Bowl' AND piece.title_en = 'Upon Drinking in a Bowl'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'upon drinking in a bowl'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Upon Drinking in a Bowl"', piece.title_en = 'The Libertine: Upon Drinking in a Bowl'
WHERE piece.id = 19597 AND piece.composer_id = 280 AND piece.title = 'Upon Drinking in a Bowl' AND piece.title_en = 'Upon Drinking in a Bowl'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 19152: Impromptu on an English Court → 영화 <리버틴> 사운드트랙 중 "Impromptu on an English Court"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Impromptu on an English Court', 'impromptu on an english court', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19152 AND piece.composer_id = 280 AND piece.title = 'Impromptu on an English Court' AND piece.title_en = 'Impromptu on an English Court'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'impromptu on an english court'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Impromptu on an English Court"', piece.title_en = 'The Libertine: Impromptu on an English Court'
WHERE piece.id = 19152 AND piece.composer_id = 280 AND piece.title = 'Impromptu on an English Court' AND piece.title_en = 'Impromptu on an English Court'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32868: Upon Nothing → 영화 <리버틴> 사운드트랙 중 "Upon Nothing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Upon Nothing', 'upon nothing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32868 AND piece.composer_id = 280 AND piece.title = 'Upon Nothing' AND piece.title_en = 'Upon Nothing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'upon nothing'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Upon Nothing"', piece.title_en = 'The Libertine: Upon Nothing'
WHERE piece.id = 32868 AND piece.composer_id = 280 AND piece.title = 'Upon Nothing' AND piece.title_en = 'Upon Nothing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 17484: The Maimed Debauchee → 영화 <리버틴> 사운드트랙 중 "The Maimed Debauchee"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Maimed Debauchee', 'the maimed debauchee', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17484 AND piece.composer_id = 280 AND piece.title = 'The Maimed Debauchee' AND piece.title_en = 'The Maimed Debauchee'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the maimed debauchee'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "The Maimed Debauchee"', piece.title_en = 'The Libertine: The Maimed Debauchee'
WHERE piece.id = 17484 AND piece.composer_id = 280 AND piece.title = 'The Maimed Debauchee' AND piece.title_en = 'The Maimed Debauchee'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 16492: The Wish → 영화 <리버틴> 사운드트랙 중 "The Wish"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Wish', 'the wish', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16492 AND piece.composer_id = 280 AND piece.title = 'The Wish' AND piece.title_en = 'The Wish'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the wish'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "The Wish"', piece.title_en = 'The Libertine: The Wish'
WHERE piece.id = 16492 AND piece.composer_id = 280 AND piece.title = 'The Wish' AND piece.title_en = 'The Wish'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 19864: The Submission → 영화 <리버틴> 사운드트랙 중 "The Submission"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Submission', 'the submission', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19864 AND piece.composer_id = 280 AND piece.title = 'The Submission' AND piece.title_en = 'The Submission'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the submission'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "The Submission"', piece.title_en = 'The Libertine: The Submission'
WHERE piece.id = 19864 AND piece.composer_id = 280 AND piece.title = 'The Submission' AND piece.title_en = 'The Submission'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32841: A Ramble in St. James's Park → 영화 <리버틴> 사운드트랙 중 "A Ramble in St. James's Park"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Ramble in St. James''s Park', 'a ramble in st. james''s park', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32841 AND piece.composer_id = 280 AND piece.title = 'A Ramble in St. James''s Park' AND piece.title_en = 'A Ramble in St. James''s Park'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a ramble in st. james''s park'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "A Ramble in St. James''s Park"', piece.title_en = 'The Libertine: A Ramble in St. James''s Park'
WHERE piece.id = 32841 AND piece.composer_id = 280 AND piece.title = 'A Ramble in St. James''s Park' AND piece.title_en = 'A Ramble in St. James''s Park'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32866: The Mistress → 영화 <리버틴> 사운드트랙 중 "The Mistress"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Mistress', 'the mistress', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32866 AND piece.composer_id = 280 AND piece.title = 'The Mistress' AND piece.title_en = 'The Mistress'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the mistress'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "The Mistress"', piece.title_en = 'The Libertine: The Mistress'
WHERE piece.id = 32866 AND piece.composer_id = 280 AND piece.title = 'The Mistress' AND piece.title_en = 'The Mistress'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 19771: Signior Dildo → 영화 <리버틴> 사운드트랙 중 "Signior Dildo"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Signior Dildo', 'signior dildo', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19771 AND piece.composer_id = 280 AND piece.title = 'Signior Dildo' AND piece.title_en = 'Signior Dildo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'signior dildo'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Signior Dildo"', piece.title_en = 'The Libertine: Signior Dildo'
WHERE piece.id = 19771 AND piece.composer_id = 280 AND piece.title = 'Signior Dildo' AND piece.title_en = 'Signior Dildo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32845: Against Constancy → 영화 <리버틴> 사운드트랙 중 "Against Constancy"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Against Constancy', 'against constancy', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32845 AND piece.composer_id = 280 AND piece.title = 'Against Constancy' AND piece.title_en = 'Against Constancy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'against constancy'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Against Constancy"', piece.title_en = 'The Libertine: Against Constancy'
WHERE piece.id = 32845 AND piece.composer_id = 280 AND piece.title = 'Against Constancy' AND piece.title_en = 'Against Constancy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32857: My Lord All-Pride → 영화 <리버틴> 사운드트랙 중 "My Lord All-Pride"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'My Lord All-Pride', 'my lord all-pride', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32857 AND piece.composer_id = 280 AND piece.title = 'My Lord All-Pride' AND piece.title_en = 'My Lord All-Pride'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'my lord all-pride'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "My Lord All-Pride"', piece.title_en = 'The Libertine: My Lord All-Pride'
WHERE piece.id = 32857 AND piece.composer_id = 280 AND piece.title = 'My Lord All-Pride' AND piece.title_en = 'My Lord All-Pride'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 18128: The Imperfect Enjoyment → 영화 <리버틴> 사운드트랙 중 "The Imperfect Enjoyment"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Imperfect Enjoyment', 'the imperfect enjoyment', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18128 AND piece.composer_id = 280 AND piece.title = 'The Imperfect Enjoyment' AND piece.title_en = 'The Imperfect Enjoyment'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the imperfect enjoyment'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "The Imperfect Enjoyment"', piece.title_en = 'The Libertine: The Imperfect Enjoyment'
WHERE piece.id = 18128 AND piece.composer_id = 280 AND piece.title = 'The Imperfect Enjoyment' AND piece.title_en = 'The Imperfect Enjoyment'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32843: A Satire Against Reason → 영화 <리버틴> 사운드트랙 중 "A Satire Against Reason"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Satire Against Reason', 'a satire against reason', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32843 AND piece.composer_id = 280 AND piece.title = 'A Satire Against Reason' AND piece.title_en = 'A Satire Against Reason'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a satire against reason'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "A Satire Against Reason"', piece.title_en = 'The Libertine: A Satire Against Reason'
WHERE piece.id = 32843 AND piece.composer_id = 280 AND piece.title = 'A Satire Against Reason' AND piece.title_en = 'A Satire Against Reason'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 16094: Rochester's Farewell → 영화 <리버틴> 사운드트랙 중 "Rochester's Farewell"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Rochester''s Farewell', 'rochester''s farewell', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16094 AND piece.composer_id = 280 AND piece.title = 'Rochester''s Farewell' AND piece.title_en = 'Rochester''s Farewell'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'rochester''s farewell'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Rochester''s Farewell"', piece.title_en = 'The Libertine: Rochester''s Farewell'
WHERE piece.id = 16094 AND piece.composer_id = 280 AND piece.title = 'Rochester''s Farewell' AND piece.title_en = 'Rochester''s Farewell'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32842: A Satire Against Mankind → 영화 <리버틴> 사운드트랙 중 "A Satire Against Mankind"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Satire Against Mankind', 'a satire against mankind', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32842 AND piece.composer_id = 280 AND piece.title = 'A Satire Against Mankind' AND piece.title_en = 'A Satire Against Mankind'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a satire against mankind'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "A Satire Against Mankind"', piece.title_en = 'The Libertine: A Satire Against Mankind'
WHERE piece.id = 32842 AND piece.composer_id = 280 AND piece.title = 'A Satire Against Mankind' AND piece.title_en = 'A Satire Against Mankind'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 17191: Upon Leaving His Mistress → 영화 <리버틴> 사운드트랙 중 "Upon Leaving His Mistress"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Upon Leaving His Mistress', 'upon leaving his mistress', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17191 AND piece.composer_id = 280 AND piece.title = 'Upon Leaving His Mistress' AND piece.title_en = 'Upon Leaving His Mistress'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'upon leaving his mistress'
);
UPDATE pieces piece
SET piece.title = '영화 <리버틴> 사운드트랙 중 "Upon Leaving His Mistress"', piece.title_en = 'The Libertine: Upon Leaving His Mistress'
WHERE piece.id = 17191 AND piece.composer_id = 280 AND piece.title = 'Upon Leaving His Mistress' AND piece.title_en = 'Upon Leaving His Mistress'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34444 AND part.linked_piece_id = piece.id);

-- 32854: Main Theme → 영화 <The Cold Room> 사운드트랙 중 "Main Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Main Theme', 'main theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32854 AND piece.composer_id = 280 AND piece.title = 'Main Theme' AND piece.title_en = 'Main Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'main theme'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Main Theme"', piece.title_en = 'The Cold Room: Main Theme'
WHERE piece.id = 32854 AND piece.composer_id = 280 AND piece.title = 'Main Theme' AND piece.title_en = 'Main Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 19643: The Nightmare Begins → 영화 <The Cold Room> 사운드트랙 중 "The Nightmare Begins"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Nightmare Begins', 'the nightmare begins', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19643 AND piece.composer_id = 280 AND piece.title = 'The Nightmare Begins' AND piece.title_en = 'The Nightmare Begins'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the nightmare begins'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Nightmare Begins"', piece.title_en = 'The Cold Room: The Nightmare Begins'
WHERE piece.id = 19643 AND piece.composer_id = 280 AND piece.title = 'The Nightmare Begins' AND piece.title_en = 'The Nightmare Begins'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 16063: The Closet → 영화 <The Cold Room> 사운드트랙 중 "The Closet"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Closet', 'the closet', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16063 AND piece.composer_id = 280 AND piece.title = 'The Closet' AND piece.title_en = 'The Closet'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the closet'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Closet"', piece.title_en = 'The Cold Room: The Closet'
WHERE piece.id = 16063 AND piece.composer_id = 280 AND piece.title = 'The Closet' AND piece.title_en = 'The Closet'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 19503: The Sorcerer, the Warlock, His Wife & Her Troll → 영화 <The Cold Room> 사운드트랙 중 "The Sorcerer, the Warlock, His Wife & Her Troll"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Sorcerer, the Warlock, His Wife & Her Troll', 'the sorcerer, the warlock, his wife & her troll', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19503 AND piece.composer_id = 280 AND piece.title = 'The Sorcerer, the Warlock, His Wife & Her Troll' AND piece.title_en = 'The Sorcerer, the Warlock, His Wife & Her Troll'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the sorcerer, the warlock, his wife & her troll'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Sorcerer, the Warlock, His Wife & Her Troll"', piece.title_en = 'The Cold Room: The Sorcerer, the Warlock, His Wife & Her Troll'
WHERE piece.id = 19503 AND piece.composer_id = 280 AND piece.title = 'The Sorcerer, the Warlock, His Wife & Her Troll' AND piece.title_en = 'The Sorcerer, the Warlock, His Wife & Her Troll'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 19572: Sounds of the Night → 영화 <The Cold Room> 사운드트랙 중 "Sounds of the Night"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sounds of the Night', 'sounds of the night', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19572 AND piece.composer_id = 280 AND piece.title = 'Sounds of the Night' AND piece.title_en = 'Sounds of the Night'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sounds of the night'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Sounds of the Night"', piece.title_en = 'The Cold Room: Sounds of the Night'
WHERE piece.id = 19572 AND piece.composer_id = 280 AND piece.title = 'Sounds of the Night' AND piece.title_en = 'Sounds of the Night'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 16322: Her Man Awaits → 영화 <The Cold Room> 사운드트랙 중 "Her Man Awaits"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Her Man Awaits', 'her man awaits', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16322 AND piece.composer_id = 280 AND piece.title = 'Her Man Awaits' AND piece.title_en = 'Her Man Awaits'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'her man awaits'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Her Man Awaits"', piece.title_en = 'The Cold Room: Her Man Awaits'
WHERE piece.id = 16322 AND piece.composer_id = 280 AND piece.title = 'Her Man Awaits' AND piece.title_en = 'Her Man Awaits'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 18168: Decomposing by the Numbers → 영화 <The Cold Room> 사운드트랙 중 "Decomposing by the Numbers"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Decomposing by the Numbers', 'decomposing by the numbers', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18168 AND piece.composer_id = 280 AND piece.title = 'Decomposing by the Numbers' AND piece.title_en = 'Decomposing by the Numbers'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'decomposing by the numbers'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Decomposing by the Numbers"', piece.title_en = 'The Cold Room: Decomposing by the Numbers'
WHERE piece.id = 18168 AND piece.composer_id = 280 AND piece.title = 'Decomposing by the Numbers' AND piece.title_en = 'Decomposing by the Numbers'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 19064: The Damned → 영화 <The Cold Room> 사운드트랙 중 "The Damned"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Damned', 'the damned', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19064 AND piece.composer_id = 280 AND piece.title = 'The Damned' AND piece.title_en = 'The Damned'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the damned'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Damned"', piece.title_en = 'The Cold Room: The Damned'
WHERE piece.id = 19064 AND piece.composer_id = 280 AND piece.title = 'The Damned' AND piece.title_en = 'The Damned'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 17635: Thoughtful → 영화 <The Cold Room> 사운드트랙 중 "Thoughtful"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Thoughtful', 'thoughtful', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17635 AND piece.composer_id = 280 AND piece.title = 'Thoughtful' AND piece.title_en = 'Thoughtful'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'thoughtful'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Thoughtful"', piece.title_en = 'The Cold Room: Thoughtful'
WHERE piece.id = 17635 AND piece.composer_id = 280 AND piece.title = 'Thoughtful' AND piece.title_en = 'Thoughtful'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 16944: The Dead and the Two Plots → 영화 <The Cold Room> 사운드트랙 중 "The Dead and the Two Plots"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Dead and the Two Plots', 'the dead and the two plots', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16944 AND piece.composer_id = 280 AND piece.title = 'The Dead and the Two Plots' AND piece.title_en = 'The Dead and the Two Plots'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the dead and the two plots'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Dead and the Two Plots"', piece.title_en = 'The Cold Room: The Dead and the Two Plots'
WHERE piece.id = 16944 AND piece.composer_id = 280 AND piece.title = 'The Dead and the Two Plots' AND piece.title_en = 'The Dead and the Two Plots'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 18661: The Piano from Hell → 영화 <The Cold Room> 사운드트랙 중 "The Piano from Hell"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Piano from Hell', 'the piano from hell', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18661 AND piece.composer_id = 280 AND piece.title = 'The Piano from Hell' AND piece.title_en = 'The Piano from Hell'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the piano from hell'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Piano from Hell"', piece.title_en = 'The Cold Room: The Piano from Hell'
WHERE piece.id = 18661 AND piece.composer_id = 280 AND piece.title = 'The Piano from Hell' AND piece.title_en = 'The Piano from Hell'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 18169: Contract on the Draughtsman → 영화 <The Cold Room> 사운드트랙 중 "Contract on the Draughtsman"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Contract on the Draughtsman', 'contract on the draughtsman', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18169 AND piece.composer_id = 280 AND piece.title = 'Contract on the Draughtsman' AND piece.title_en = 'Contract on the Draughtsman'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'contract on the draughtsman'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Contract on the Draughtsman"', piece.title_en = 'The Cold Room: Contract on the Draughtsman'
WHERE piece.id = 18169 AND piece.composer_id = 280 AND piece.title = 'Contract on the Draughtsman' AND piece.title_en = 'Contract on the Draughtsman'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 17654: Red Drum → 영화 <The Cold Room> 사운드트랙 중 "Red Drum"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Red Drum', 'red drum', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17654 AND piece.composer_id = 280 AND piece.title = 'Red Drum' AND piece.title_en = 'Red Drum'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'red drum'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Red Drum"', piece.title_en = 'The Cold Room: Red Drum'
WHERE piece.id = 17654 AND piece.composer_id = 280 AND piece.title = 'Red Drum' AND piece.title_en = 'Red Drum'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 32846: Chase → 영화 <The Cold Room> 사운드트랙 중 "Chase"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Chase', 'chase', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32846 AND piece.composer_id = 280 AND piece.title = 'Chase' AND piece.title_en = 'Chase'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'chase'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Chase"', piece.title_en = 'The Cold Room: Chase'
WHERE piece.id = 32846 AND piece.composer_id = 280 AND piece.title = 'Chase' AND piece.title_en = 'Chase'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 19829: The Nightmare Ends → 영화 <The Cold Room> 사운드트랙 중 "The Nightmare Ends"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Nightmare Ends', 'the nightmare ends', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19829 AND piece.composer_id = 280 AND piece.title = 'The Nightmare Ends' AND piece.title_en = 'The Nightmare Ends'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the nightmare ends'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "The Nightmare Ends"', piece.title_en = 'The Cold Room: The Nightmare Ends'
WHERE piece.id = 19829 AND piece.composer_id = 280 AND piece.title = 'The Nightmare Ends' AND piece.title_en = 'The Nightmare Ends'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 16454: Main Theme - Reprise → 영화 <The Cold Room> 사운드트랙 중 "Main Theme - Reprise"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Main Theme - Reprise', 'main theme - reprise', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16454 AND piece.composer_id = 280 AND piece.title = 'Main Theme - Reprise' AND piece.title_en = 'Main Theme - Reprise'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'main theme - reprise'
);
UPDATE pieces piece
SET piece.title = '영화 <The Cold Room> 사운드트랙 중 "Main Theme - Reprise"', piece.title_en = 'The Cold Room: Main Theme - Reprise'
WHERE piece.id = 16454 AND piece.composer_id = 280 AND piece.title = 'Main Theme - Reprise' AND piece.title_en = 'Main Theme - Reprise'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34445 AND part.linked_piece_id = piece.id);

-- 26020: Trysting Fields → 영화 <차례로 익사시키기> 사운드트랙 중 "Trysting Fields"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Trysting Fields', 'trysting fields', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 26020 AND piece.composer_id = 280 AND piece.title = 'Trysting Fields' AND piece.title_en = 'Trysting Fields'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'trysting fields'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Trysting Fields"', piece.title_en = 'Drowning by Numbers: Trysting Fields'
WHERE piece.id = 26020 AND piece.composer_id = 280 AND piece.title = 'Trysting Fields' AND piece.title_en = 'Trysting Fields'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 15893: Sheep ’n’ Tides → 영화 <차례로 익사시키기> 사운드트랙 중 "Sheep ’n’ Tides"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sheep ’n’ Tides', 'sheep ’n’ tides', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 15893 AND piece.composer_id = 280 AND piece.title = 'Sheep ’n’ Tides' AND piece.title_en = 'Sheep ’n’ Tides'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sheep ’n’ tides'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Sheep ’n’ Tides"', piece.title_en = 'Drowning by Numbers: Sheep ’n’ Tides'
WHERE piece.id = 15893 AND piece.composer_id = 280 AND piece.title = 'Sheep ’n’ Tides' AND piece.title_en = 'Sheep ’n’ Tides'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 17971: Great Death Game → 영화 <차례로 익사시키기> 사운드트랙 중 "Great Death Game"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Great Death Game', 'great death game', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17971 AND piece.composer_id = 280 AND piece.title = 'Great Death Game' AND piece.title_en = 'Great Death Game'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'great death game'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Great Death Game"', piece.title_en = 'Drowning by Numbers: Great Death Game'
WHERE piece.id = 17971 AND piece.composer_id = 280 AND piece.title = 'Great Death Game' AND piece.title_en = 'Great Death Game'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 16117: Drowning by Number 3 → 영화 <차례로 익사시키기> 사운드트랙 중 "Drowning by Number 3"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Drowning by Number 3', 'drowning by number 3', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16117 AND piece.composer_id = 280 AND piece.title = 'Drowning by Number 3' AND piece.title_en = 'Drowning by Number 3'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'drowning by number 3'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Drowning by Number 3"', piece.title_en = 'Drowning by Numbers: Drowning by Number 3'
WHERE piece.id = 16117 AND piece.composer_id = 280 AND piece.title = 'Drowning by Number 3' AND piece.title_en = 'Drowning by Number 3'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 32870: Wheelbarrow Walk → 영화 <차례로 익사시키기> 사운드트랙 중 "Wheelbarrow Walk"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Wheelbarrow Walk', 'wheelbarrow walk', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32870 AND piece.composer_id = 280 AND piece.title = 'Wheelbarrow Walk' AND piece.title_en = 'Wheelbarrow Walk'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'wheelbarrow walk'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Wheelbarrow Walk"', piece.title_en = 'Drowning by Numbers: Wheelbarrow Walk'
WHERE piece.id = 32870 AND piece.composer_id = 280 AND piece.title = 'Wheelbarrow Walk' AND piece.title_en = 'Wheelbarrow Walk'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 18364: Dead Man's Catch → 영화 <차례로 익사시키기> 사운드트랙 중 "Dead Man's Catch"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Dead Man''s Catch', 'dead man''s catch', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18364 AND piece.composer_id = 280 AND piece.title = 'Dead Man''s Catch' AND piece.title_en = 'Dead Man''s Catch'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'dead man''s catch'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Dead Man''s Catch"', piece.title_en = 'Drowning by Numbers: Dead Man''s Catch'
WHERE piece.id = 18364 AND piece.composer_id = 280 AND piece.title = 'Dead Man''s Catch' AND piece.title_en = 'Dead Man''s Catch'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 32848: Drowning by Number 2 → 영화 <차례로 익사시키기> 사운드트랙 중 "Drowning by Number 2"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Drowning by Number 2', 'drowning by number 2', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32848 AND piece.composer_id = 280 AND piece.title = 'Drowning by Number 2' AND piece.title_en = 'Drowning by Number 2'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'drowning by number 2'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Drowning by Number 2"', piece.title_en = 'Drowning by Numbers: Drowning by Number 2'
WHERE piece.id = 32848 AND piece.composer_id = 280 AND piece.title = 'Drowning by Number 2' AND piece.title_en = 'Drowning by Number 2'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 16281: Bees in Trees → 영화 <차례로 익사시키기> 사운드트랙 중 "Bees in Trees"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bees in Trees', 'bees in trees', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16281 AND piece.composer_id = 280 AND piece.title = 'Bees in Trees' AND piece.title_en = 'Bees in Trees'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bees in trees'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Bees in Trees"', piece.title_en = 'Drowning by Numbers: Bees in Trees'
WHERE piece.id = 16281 AND piece.composer_id = 280 AND piece.title = 'Bees in Trees' AND piece.title_en = 'Bees in Trees'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 19753: 가곡 <Fish Beach> → 영화 <차례로 익사시키기> 사운드트랙 중 "Fish Beach"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'ko', 'alias', '가곡 <Fish Beach>', '가곡 <fish beach>', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19753 AND piece.composer_id = 280 AND piece.title = '가곡 <Fish Beach>' AND piece.title_en = 'Fish Beach'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'ko' AND alias.alias_kind = 'alias' AND alias.normalized_value = '가곡 <fish beach>'
);
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Fish Beach', 'fish beach', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19753 AND piece.composer_id = 280 AND piece.title = '가곡 <Fish Beach>' AND piece.title_en = 'Fish Beach'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'fish beach'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Fish Beach"', piece.title_en = 'Drowning by Numbers: Fish Beach'
WHERE piece.id = 19753 AND piece.composer_id = 280 AND piece.title = '가곡 <Fish Beach>' AND piece.title_en = 'Fish Beach'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 19465: 결혼식 탱고 → 영화 <차례로 익사시키기> 사운드트랙 중 "Wedding Tango"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'ko', 'alias', '결혼식 탱고', '결혼식 탱고', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19465 AND piece.composer_id = 280 AND piece.title = '결혼식 탱고' AND piece.title_en = 'Wedding Tango'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'ko' AND alias.alias_kind = 'alias' AND alias.normalized_value = '결혼식 탱고'
);
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Wedding Tango', 'wedding tango', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19465 AND piece.composer_id = 280 AND piece.title = '결혼식 탱고' AND piece.title_en = 'Wedding Tango'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'wedding tango'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Wedding Tango"', piece.title_en = 'Drowning by Numbers: Wedding Tango'
WHERE piece.id = 19465 AND piece.composer_id = 280 AND piece.title = '결혼식 탱고' AND piece.title_en = 'Wedding Tango'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 18247: Crematorium Conspiracy → 영화 <차례로 익사시키기> 사운드트랙 중 "Crematorium Conspiracy"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Crematorium Conspiracy', 'crematorium conspiracy', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18247 AND piece.composer_id = 280 AND piece.title = 'Crematorium Conspiracy' AND piece.title_en = 'Crematorium Conspiracy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'crematorium conspiracy'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Crematorium Conspiracy"', piece.title_en = 'Drowning by Numbers: Crematorium Conspiracy'
WHERE piece.id = 18247 AND piece.composer_id = 280 AND piece.title = 'Crematorium Conspiracy' AND piece.title_en = 'Crematorium Conspiracy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 15894: Knowing the Ropes → 영화 <차례로 익사시키기> 사운드트랙 중 "Knowing the Ropes"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Knowing the Ropes', 'knowing the ropes', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 15894 AND piece.composer_id = 280 AND piece.title = 'Knowing the Ropes' AND piece.title_en = 'Knowing the Ropes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'knowing the ropes'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Knowing the Ropes"', piece.title_en = 'Drowning by Numbers: Knowing the Ropes'
WHERE piece.id = 15894 AND piece.composer_id = 280 AND piece.title = 'Knowing the Ropes' AND piece.title_en = 'Knowing the Ropes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 15895: Endgame → 영화 <차례로 익사시키기> 사운드트랙 중 "Endgame"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Endgame', 'endgame', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 15895 AND piece.composer_id = 280 AND piece.title = 'Endgame' AND piece.title_en = 'Endgame'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'endgame'
);
UPDATE pieces piece
SET piece.title = '영화 <차례로 익사시키기> 사운드트랙 중 "Endgame"', piece.title_en = 'Drowning by Numbers: Endgame'
WHERE piece.id = 15895 AND piece.composer_id = 280 AND piece.title = 'Endgame' AND piece.title_en = 'Endgame'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34446 AND part.linked_piece_id = piece.id);

-- 16613: Earth in Turmoil → The Commissar Vanishes / The Fall of Icarus 중 "Earth in Turmoil"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Earth in Turmoil', 'earth in turmoil', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16613 AND piece.composer_id = 280 AND piece.title = 'Earth in Turmoil' AND piece.title_en = 'Earth in Turmoil'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'earth in turmoil'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Earth in Turmoil"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Earth in Turmoil'
WHERE piece.id = 16613 AND piece.composer_id = 280 AND piece.title = 'Earth in Turmoil' AND piece.title_en = 'Earth in Turmoil'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 18694: Jealousy and Revenge → The Commissar Vanishes / The Fall of Icarus 중 "Jealousy and Revenge"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Jealousy and Revenge', 'jealousy and revenge', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18694 AND piece.composer_id = 280 AND piece.title = 'Jealousy and Revenge' AND piece.title_en = 'Jealousy and Revenge'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'jealousy and revenge'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Jealousy and Revenge"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Jealousy and Revenge'
WHERE piece.id = 18694 AND piece.composer_id = 280 AND piece.title = 'Jealousy and Revenge' AND piece.title_en = 'Jealousy and Revenge'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 16382: Look for an Enemy! → The Commissar Vanishes / The Fall of Icarus 중 "Look for an Enemy!"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Look for an Enemy!', 'look for an enemy!', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16382 AND piece.composer_id = 280 AND piece.title = 'Look for an Enemy!' AND piece.title_en = 'Look for an Enemy!'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'look for an enemy!'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Look for an Enemy!"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Look for an Enemy!'
WHERE piece.id = 16382 AND piece.composer_id = 280 AND piece.title = 'Look for an Enemy!' AND piece.title_en = 'Look for an Enemy!'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 18198: Ordinary Citizens → The Commissar Vanishes / The Fall of Icarus 중 "Ordinary Citizens"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ordinary Citizens', 'ordinary citizens', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18198 AND piece.composer_id = 280 AND piece.title = 'Ordinary Citizens' AND piece.title_en = 'Ordinary Citizens'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ordinary citizens'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Ordinary Citizens"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Ordinary Citizens'
WHERE piece.id = 18198 AND piece.composer_id = 280 AND piece.title = 'Ordinary Citizens' AND piece.title_en = 'Ordinary Citizens'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 16979: A Swift Exit → The Commissar Vanishes / The Fall of Icarus 중 "A Swift Exit"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Swift Exit', 'a swift exit', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16979 AND piece.composer_id = 280 AND piece.title = 'A Swift Exit' AND piece.title_en = 'A Swift Exit'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a swift exit'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "A Swift Exit"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: A Swift Exit'
WHERE piece.id = 16979 AND piece.composer_id = 280 AND piece.title = 'A Swift Exit' AND piece.title_en = 'A Swift Exit'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 17719: Disaster → The Commissar Vanishes / The Fall of Icarus 중 "Disaster"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Disaster', 'disaster', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17719 AND piece.composer_id = 280 AND piece.title = 'Disaster' AND piece.title_en = 'Disaster'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'disaster'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Disaster"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Disaster'
WHERE piece.id = 17719 AND piece.composer_id = 280 AND piece.title = 'Disaster' AND piece.title_en = 'Disaster'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 18698: Wings → The Commissar Vanishes / The Fall of Icarus 중 "Wings"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Wings', 'wings', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18698 AND piece.composer_id = 280 AND piece.title = 'Wings' AND piece.title_en = 'Wings'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'wings'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Wings"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Wings'
WHERE piece.id = 18698 AND piece.composer_id = 280 AND piece.title = 'Wings' AND piece.title_en = 'Wings'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 16533: Walls → The Commissar Vanishes / The Fall of Icarus 중 "Walls"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Walls', 'walls', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16533 AND piece.composer_id = 280 AND piece.title = 'Walls' AND piece.title_en = 'Walls'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'walls'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Walls"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Walls'
WHERE piece.id = 16533 AND piece.composer_id = 280 AND piece.title = 'Walls' AND piece.title_en = 'Walls'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 17947: Water → The Commissar Vanishes / The Fall of Icarus 중 "Water"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Water', 'water', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17947 AND piece.composer_id = 280 AND piece.title = 'Water' AND piece.title_en = 'Water'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'water'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Water"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Water'
WHERE piece.id = 17947 AND piece.composer_id = 280 AND piece.title = 'Water' AND piece.title_en = 'Water'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 32869: Utopia → The Commissar Vanishes / The Fall of Icarus 중 "Utopia"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Utopia', 'utopia', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32869 AND piece.composer_id = 280 AND piece.title = 'Utopia' AND piece.title_en = 'Utopia'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'utopia'
);
UPDATE pieces piece
SET piece.title = 'The Commissar Vanishes / The Fall of Icarus 중 "Utopia"', piece.title_en = 'The Commissar Vanishes / The Fall of Icarus: Utopia'
WHERE piece.id = 32869 AND piece.composer_id = 280 AND piece.title = 'Utopia' AND piece.title_en = 'Utopia'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34447 AND part.linked_piece_id = piece.id);

-- 32852: Knights at School → 영화 <The Ogre> 사운드트랙 중 "Knights at School"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Knights at School', 'knights at school', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32852 AND piece.composer_id = 280 AND piece.title = 'Knights at School' AND piece.title_en = 'Knights at School'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'knights at school'
);
UPDATE pieces piece
SET piece.title = '영화 <The Ogre> 사운드트랙 중 "Knights at School"', piece.title_en = 'The Ogre: Knights at School'
WHERE piece.id = 32852 AND piece.composer_id = 280 AND piece.title = 'Knights at School' AND piece.title_en = 'Knights at School'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id);

-- 32847: Child Bearer → 영화 <The Ogre> 사운드트랙 중 "Child Bearer"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Child Bearer', 'child bearer', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32847 AND piece.composer_id = 280 AND piece.title = 'Child Bearer' AND piece.title_en = 'Child Bearer'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'child bearer'
);
UPDATE pieces piece
SET piece.title = '영화 <The Ogre> 사운드트랙 중 "Child Bearer"', piece.title_en = 'The Ogre: Child Bearer'
WHERE piece.id = 32847 AND piece.composer_id = 280 AND piece.title = 'Child Bearer' AND piece.title_en = 'Child Bearer'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id);

-- 32855: Meeting the Moose → 영화 <The Ogre> 사운드트랙 중 "Meeting the Moose"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Meeting the Moose', 'meeting the moose', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32855 AND piece.composer_id = 280 AND piece.title = 'Meeting the Moose' AND piece.title_en = 'Meeting the Moose'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'meeting the moose'
);
UPDATE pieces piece
SET piece.title = '영화 <The Ogre> 사운드트랙 중 "Meeting the Moose"', piece.title_en = 'The Ogre: Meeting the Moose'
WHERE piece.id = 32855 AND piece.composer_id = 280 AND piece.title = 'Meeting the Moose' AND piece.title_en = 'Meeting the Moose'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id);

-- 32853: Magic Forest → 영화 <The Ogre> 사운드트랙 중 "Magic Forest"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Magic Forest', 'magic forest', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32853 AND piece.composer_id = 280 AND piece.title = 'Magic Forest' AND piece.title_en = 'Magic Forest'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'magic forest'
);
UPDATE pieces piece
SET piece.title = '영화 <The Ogre> 사운드트랙 중 "Magic Forest"', piece.title_en = 'The Ogre: Magic Forest'
WHERE piece.id = 32853 AND piece.composer_id = 280 AND piece.title = 'Magic Forest' AND piece.title_en = 'Magic Forest'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id);

-- 32851: Into the Woods → 영화 <The Ogre> 사운드트랙 중 "Into the Woods"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Into the Woods', 'into the woods', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32851 AND piece.composer_id = 280 AND piece.title = 'Into the Woods' AND piece.title_en = 'Into the Woods'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'into the woods'
);
UPDATE pieces piece
SET piece.title = '영화 <The Ogre> 사운드트랙 중 "Into the Woods"', piece.title_en = 'The Ogre: Into the Woods'
WHERE piece.id = 32851 AND piece.composer_id = 280 AND piece.title = 'Into the Woods' AND piece.title_en = 'Into the Woods'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id);

-- 32844: Abel Carries Ephraim → 영화 <The Ogre> 사운드트랙 중 "Abel Carries Ephraim"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Abel Carries Ephraim', 'abel carries ephraim', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32844 AND piece.composer_id = 280 AND piece.title = 'Abel Carries Ephraim' AND piece.title_en = 'Abel Carries Ephraim'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'abel carries ephraim'
);
UPDATE pieces piece
SET piece.title = '영화 <The Ogre> 사운드트랙 중 "Abel Carries Ephraim"', piece.title_en = 'The Ogre: Abel Carries Ephraim'
WHERE piece.id = 32844 AND piece.composer_id = 280 AND piece.title = 'Abel Carries Ephraim' AND piece.title_en = 'Abel Carries Ephraim'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34448 AND part.linked_piece_id = piece.id);

-- 17253: Time Lapse → 영화 <동물원> 사운드트랙 중 "Time Lapse"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Time Lapse', 'time lapse', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17253 AND piece.composer_id = 280 AND piece.title = 'Time Lapse' AND piece.title_en = 'Time Lapse'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34449 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'time lapse'
);
UPDATE pieces piece
SET piece.title = '영화 <동물원> 사운드트랙 중 "Time Lapse"', piece.title_en = 'A Zed & Two Noughts: Time Lapse'
WHERE piece.id = 17253 AND piece.composer_id = 280 AND piece.title = 'Time Lapse' AND piece.title_en = 'Time Lapse'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34449 AND part.linked_piece_id = piece.id);

-- 18202: Vermeer's Wife → 영화 <동물원> 사운드트랙 중 "Vermeer's Wife"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Vermeer''s Wife', 'vermeer''s wife', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18202 AND piece.composer_id = 280 AND piece.title = 'Vermeer''s Wife' AND piece.title_en = 'Vermeer''s Wife'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34449 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'vermeer''s wife'
);
UPDATE pieces piece
SET piece.title = '영화 <동물원> 사운드트랙 중 "Vermeer''s Wife"', piece.title_en = 'A Zed & Two Noughts: Vermeer''s Wife'
WHERE piece.id = 18202 AND piece.composer_id = 280 AND piece.title = 'Vermeer''s Wife' AND piece.title_en = 'Vermeer''s Wife'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34449 AND part.linked_piece_id = piece.id);

-- 15901: Diary of Hate → 영화 <사랑의 슬픔 애수> 사운드트랙 중 "Diary of Hate"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Diary of Hate', 'diary of hate', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 15901 AND piece.composer_id = 280 AND piece.title = 'Diary of Hate' AND piece.title_en = 'Diary of Hate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34450 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'diary of hate'
);
UPDATE pieces piece
SET piece.title = '영화 <사랑의 슬픔 애수> 사운드트랙 중 "Diary of Hate"', piece.title_en = 'The End of the Affair: Diary of Hate'
WHERE piece.id = 15901 AND piece.composer_id = 280 AND piece.title = 'Diary of Hate' AND piece.title_en = 'Diary of Hate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34450 AND part.linked_piece_id = piece.id);

-- 16202: Diary of Love → 영화 <사랑의 슬픔 애수> 사운드트랙 중 "Diary of Love"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Diary of Love', 'diary of love', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16202 AND piece.composer_id = 280 AND piece.title = 'Diary of Love' AND piece.title_en = 'Diary of Love'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34450 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'diary of love'
);
UPDATE pieces piece
SET piece.title = '영화 <사랑의 슬픔 애수> 사운드트랙 중 "Diary of Love"', piece.title_en = 'The End of the Affair: Diary of Love'
WHERE piece.id = 16202 AND piece.composer_id = 280 AND piece.title = 'Diary of Love' AND piece.title_en = 'Diary of Love'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34450 AND part.linked_piece_id = piece.id);

-- 18281: Convening the Coven → 영화 <Practical Magic> 사운드트랙 중 "Convening the Coven"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Convening the Coven', 'convening the coven', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18281 AND piece.composer_id = 280 AND piece.title = 'Convening the Coven' AND piece.title_en = 'Convening the Coven'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34451 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'convening the coven'
);
UPDATE pieces piece
SET piece.title = '영화 <Practical Magic> 사운드트랙 중 "Convening the Coven"', piece.title_en = 'Practical Magic: Convening the Coven'
WHERE piece.id = 18281 AND piece.composer_id = 280 AND piece.title = 'Convening the Coven' AND piece.title_en = 'Convening the Coven'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34451 AND part.linked_piece_id = piece.id);

-- 18335: Maria Owens → 영화 <Practical Magic> 사운드트랙 중 "Maria Owens"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Maria Owens', 'maria owens', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18335 AND piece.composer_id = 280 AND piece.title = 'Maria Owens' AND piece.title_en = 'Maria Owens'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34451 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'maria owens'
);
UPDATE pieces piece
SET piece.title = '영화 <Practical Magic> 사운드트랙 중 "Maria Owens"', piece.title_en = 'Practical Magic: Maria Owens'
WHERE piece.id = 18335 AND piece.composer_id = 280 AND piece.title = 'Maria Owens' AND piece.title_en = 'Maria Owens'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34451 AND part.linked_piece_id = piece.id);

-- 33241: Opening Titles → 영화 <나인스 게이트> 사운드트랙 중 "Opening Titles"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Opening Titles', 'opening titles', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33241 AND piece.composer_id = 290 AND piece.title = 'Opening Titles' AND piece.title_en = 'Opening Titles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'opening titles'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Opening Titles"', piece.title_en = 'The Ninth Gate: Opening Titles'
WHERE piece.id = 33241 AND piece.composer_id = 290 AND piece.title = 'Opening Titles' AND piece.title_en = 'Opening Titles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19637: Corso → 영화 <나인스 게이트> 사운드트랙 중 "Corso"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Corso', 'corso', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19637 AND piece.composer_id = 290 AND piece.title = 'Corso' AND piece.title_en = 'Corso'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'corso'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Corso"', piece.title_en = 'The Ninth Gate: Corso'
WHERE piece.id = 19637 AND piece.composer_id = 290 AND piece.title = 'Corso' AND piece.title_en = 'Corso'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 20039: Bernie Is Dead → 영화 <나인스 게이트> 사운드트랙 중 "Bernie Is Dead"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bernie Is Dead', 'bernie is dead', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20039 AND piece.composer_id = 290 AND piece.title = 'Bernie Is Dead' AND piece.title_en = 'Bernie Is Dead'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bernie is dead'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Bernie Is Dead"', piece.title_en = 'The Ninth Gate: Bernie Is Dead'
WHERE piece.id = 20039 AND piece.composer_id = 290 AND piece.title = 'Bernie Is Dead' AND piece.title_en = 'Bernie Is Dead'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19407: Liana → 영화 <나인스 게이트> 사운드트랙 중 "Liana"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Liana', 'liana', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19407 AND piece.composer_id = 290 AND piece.title = 'Liana' AND piece.title_en = 'Liana'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'liana'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Liana"', piece.title_en = 'The Ninth Gate: Liana'
WHERE piece.id = 19407 AND piece.composer_id = 290 AND piece.title = 'Liana' AND piece.title_en = 'Liana'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 16078: Plane To Spain → 영화 <나인스 게이트> 사운드트랙 중 "Plane To Spain"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Plane To Spain', 'plane to spain', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16078 AND piece.composer_id = 290 AND piece.title = 'Plane To Spain' AND piece.title_en = 'Plane To Spain'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'plane to spain'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Plane To Spain"', piece.title_en = 'The Ninth Gate: Plane To Spain'
WHERE piece.id = 16078 AND piece.composer_id = 290 AND piece.title = 'Plane To Spain' AND piece.title_en = 'Plane To Spain'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19396: The Motorbike → 영화 <나인스 게이트> 사운드트랙 중 "The Motorbike"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Motorbike', 'the motorbike', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19396 AND piece.composer_id = 290 AND piece.title = 'The Motorbike' AND piece.title_en = 'The Motorbike'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the motorbike'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "The Motorbike"', piece.title_en = 'The Ninth Gate: The Motorbike'
WHERE piece.id = 19396 AND piece.composer_id = 290 AND piece.title = 'The Motorbike' AND piece.title_en = 'The Motorbike'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 20033: Missing Book / Stalking Corso → 영화 <나인스 게이트> 사운드트랙 중 "Missing Book / Stalking Corso"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Missing Book / Stalking Corso', 'missing book / stalking corso', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20033 AND piece.composer_id = 290 AND piece.title = 'Missing Book / Stalking Corso' AND piece.title_en = 'Missing Book / Stalking Corso'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'missing book / stalking corso'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Missing Book / Stalking Corso"', piece.title_en = 'The Ninth Gate: Missing Book / Stalking Corso'
WHERE piece.id = 20033 AND piece.composer_id = 290 AND piece.title = 'Missing Book / Stalking Corso' AND piece.title_en = 'Missing Book / Stalking Corso'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 16828: Blood On His Face → 영화 <나인스 게이트> 사운드트랙 중 "Blood On His Face"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Blood On His Face', 'blood on his face', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16828 AND piece.composer_id = 290 AND piece.title = 'Blood On His Face' AND piece.title_en = 'Blood On His Face'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'blood on his face'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Blood On His Face"', piece.title_en = 'The Ninth Gate: Blood On His Face'
WHERE piece.id = 16828 AND piece.composer_id = 290 AND piece.title = 'Blood On His Face' AND piece.title_en = 'Blood On His Face'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19300: Chateau Saint Martin → 영화 <나인스 게이트> 사운드트랙 중 "Chateau Saint Martin"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Chateau Saint Martin', 'chateau saint martin', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19300 AND piece.composer_id = 290 AND piece.title = 'Chateau Saint Martin' AND piece.title_en = 'Chateau Saint Martin'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'chateau saint martin'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Chateau Saint Martin"', piece.title_en = 'The Ninth Gate: Chateau Saint Martin'
WHERE piece.id = 19300 AND piece.composer_id = 290 AND piece.title = 'Chateau Saint Martin' AND piece.title_en = 'Chateau Saint Martin'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 18822: Liana’s Death → 영화 <나인스 게이트> 사운드트랙 중 "Liana’s Death"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Liana’s Death', 'liana’s death', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18822 AND piece.composer_id = 290 AND piece.title = 'Liana’s Death' AND piece.title_en = 'Liana’s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'liana’s death'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Liana’s Death"', piece.title_en = 'The Ninth Gate: Liana’s Death'
WHERE piece.id = 18822 AND piece.composer_id = 290 AND piece.title = 'Liana’s Death' AND piece.title_en = 'Liana’s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19690: “BOO !” / The Chase → 영화 <나인스 게이트> 사운드트랙 중 "“BOO !” / The Chase"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '“BOO !” / The Chase', '“boo !” / the chase', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19690 AND piece.composer_id = 290 AND piece.title = '“BOO !” / The Chase' AND piece.title_en = '“BOO !” / The Chase'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '“boo !” / the chase'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "“BOO !” / The Chase"', piece.title_en = 'The Ninth Gate: “BOO !” / The Chase'
WHERE piece.id = 19690 AND piece.composer_id = 290 AND piece.title = '“BOO !” / The Chase' AND piece.title_en = '“BOO !” / The Chase'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19889: Balkan’s Death → 영화 <나인스 게이트> 사운드트랙 중 "Balkan’s Death"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Balkan’s Death', 'balkan’s death', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19889 AND piece.composer_id = 290 AND piece.title = 'Balkan’s Death' AND piece.title_en = 'Balkan’s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'balkan’s death'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Balkan’s Death"', piece.title_en = 'The Ninth Gate: Balkan’s Death'
WHERE piece.id = 19889 AND piece.composer_id = 290 AND piece.title = 'Balkan’s Death' AND piece.title_en = 'Balkan’s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 18433: The Ninth Gate → 영화 <나인스 게이트> 사운드트랙 중 "The Ninth Gate"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Ninth Gate', 'the ninth gate', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18433 AND piece.composer_id = 290 AND piece.title = 'The Ninth Gate' AND piece.title_en = 'The Ninth Gate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the ninth gate'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "The Ninth Gate"', piece.title_en = 'The Ninth Gate: The Ninth Gate'
WHERE piece.id = 18433 AND piece.composer_id = 290 AND piece.title = 'The Ninth Gate' AND piece.title_en = 'The Ninth Gate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 17472: Corso And The Girl → 영화 <나인스 게이트> 사운드트랙 중 "Corso And The Girl"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Corso And The Girl', 'corso and the girl', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17472 AND piece.composer_id = 290 AND piece.title = 'Corso And The Girl' AND piece.title_en = 'Corso And The Girl'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'corso and the girl'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Corso And The Girl"', piece.title_en = 'The Ninth Gate: Corso And The Girl'
WHERE piece.id = 17472 AND piece.composer_id = 290 AND piece.title = 'Corso And The Girl' AND piece.title_en = 'Corso And The Girl'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 16286: Vocalise – Theme From The Ninth Gate → 영화 <나인스 게이트> 사운드트랙 중 "Vocalise – Theme From The Ninth Gate"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Vocalise – Theme From The Ninth Gate', 'vocalise – theme from the ninth gate', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16286 AND piece.composer_id = 290 AND piece.title = 'Vocalise – Theme From The Ninth Gate' AND piece.title_en = 'Vocalise – Theme From The Ninth Gate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'vocalise – theme from the ninth gate'
);
UPDATE pieces piece
SET piece.title = '영화 <나인스 게이트> 사운드트랙 중 "Vocalise – Theme From The Ninth Gate"', piece.title_en = 'The Ninth Gate: Vocalise – Theme From The Ninth Gate'
WHERE piece.id = 16286 AND piece.composer_id = 290 AND piece.title = 'Vocalise – Theme From The Ninth Gate' AND piece.title_en = 'Vocalise – Theme From The Ninth Gate'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34452 AND part.linked_piece_id = piece.id);

-- 19955: Gloria - Die Wiedertäufer → 영화 <König der letzten Tage> 사운드트랙 중 "Gloria - Die Wiedertäufer"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Gloria - Die Wiedertäufer', 'gloria - die wiedertäufer', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19955 AND piece.composer_id = 290 AND piece.title = 'Gloria - Die Wiedertäufer' AND piece.title_en = 'Gloria - Die Wiedertäufer'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'gloria - die wiedertäufer'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Gloria - Die Wiedertäufer"', piece.title_en = 'König der letzten Tage: Gloria - Die Wiedertäufer'
WHERE piece.id = 19955 AND piece.composer_id = 290 AND piece.title = 'Gloria - Die Wiedertäufer' AND piece.title_en = 'Gloria - Die Wiedertäufer'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 16756: Miserere - Die Büßer → 영화 <König der letzten Tage> 사운드트랙 중 "Miserere - Die Büßer"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Miserere - Die Büßer', 'miserere - die büßer', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16756 AND piece.composer_id = 290 AND piece.title = 'Miserere - Die Büßer' AND piece.title_en = 'Miserere - Die Büßer'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'miserere - die büßer'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Miserere - Die Büßer"', piece.title_en = 'König der letzten Tage: Miserere - Die Büßer'
WHERE piece.id = 16756 AND piece.composer_id = 290 AND piece.title = 'Miserere - Die Büßer' AND piece.title_en = 'Miserere - Die Büßer'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 16313: Engele - Melodie → 영화 <König der letzten Tage> 사운드트랙 중 "Engele - Melodie"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Engele - Melodie', 'engele - melodie', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16313 AND piece.composer_id = 290 AND piece.title = 'Engele - Melodie' AND piece.title_en = 'Engele - Melodie'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'engele - melodie'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Engele - Melodie"', piece.title_en = 'König der letzten Tage: Engele - Melodie'
WHERE piece.id = 16313 AND piece.composer_id = 290 AND piece.title = 'Engele - Melodie' AND piece.title_en = 'Engele - Melodie'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 19822: Sanctus - Der Prophet → 영화 <König der letzten Tage> 사운드트랙 중 "Sanctus - Der Prophet"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sanctus - Der Prophet', 'sanctus - der prophet', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19822 AND piece.composer_id = 290 AND piece.title = 'Sanctus - Der Prophet' AND piece.title_en = 'Sanctus - Der Prophet'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sanctus - der prophet'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Sanctus - Der Prophet"', piece.title_en = 'König der letzten Tage: Sanctus - Der Prophet'
WHERE piece.id = 19822 AND piece.composer_id = 290 AND piece.title = 'Sanctus - Der Prophet' AND piece.title_en = 'Sanctus - Der Prophet'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 18055: Der falsche Engel → 영화 <König der letzten Tage> 사운드트랙 중 "Der falsche Engel"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Der falsche Engel', 'der falsche engel', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18055 AND piece.composer_id = 290 AND piece.title = 'Der falsche Engel' AND piece.title_en = 'Der falsche Engel'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'der falsche engel'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Der falsche Engel"', piece.title_en = 'König der letzten Tage: Der falsche Engel'
WHERE piece.id = 18055 AND piece.composer_id = 290 AND piece.title = 'Der falsche Engel' AND piece.title_en = 'Der falsche Engel'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 18054: Die unmögliche Liebe → 영화 <König der letzten Tage> 사운드트랙 중 "Die unmögliche Liebe"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Die unmögliche Liebe', 'die unmögliche liebe', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18054 AND piece.composer_id = 290 AND piece.title = 'Die unmögliche Liebe' AND piece.title_en = 'Die unmögliche Liebe'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'die unmögliche liebe'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Die unmögliche Liebe"', piece.title_en = 'König der letzten Tage: Die unmögliche Liebe'
WHERE piece.id = 18054 AND piece.composer_id = 290 AND piece.title = 'Die unmögliche Liebe' AND piece.title_en = 'Die unmögliche Liebe'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 17013: Die Belagerung → 영화 <König der letzten Tage> 사운드트랙 중 "Die Belagerung"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Die Belagerung', 'die belagerung', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17013 AND piece.composer_id = 290 AND piece.title = 'Die Belagerung' AND piece.title_en = 'Die Belagerung'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'die belagerung'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Die Belagerung"', piece.title_en = 'König der letzten Tage: Die Belagerung'
WHERE piece.id = 17013 AND piece.composer_id = 290 AND piece.title = 'Die Belagerung' AND piece.title_en = 'Die Belagerung'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 17742: Agnus Dei - Clarissas Thema → 영화 <König der letzten Tage> 사운드트랙 중 "Agnus Dei - Clarissas Thema"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Agnus Dei - Clarissas Thema', 'agnus dei - clarissas thema', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17742 AND piece.composer_id = 290 AND piece.title = 'Agnus Dei - Clarissas Thema' AND piece.title_en = 'Agnus Dei - Clarissas Thema'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'agnus dei - clarissas thema'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Agnus Dei - Clarissas Thema"', piece.title_en = 'König der letzten Tage: Agnus Dei - Clarissas Thema'
WHERE piece.id = 17742 AND piece.composer_id = 290 AND piece.title = 'Agnus Dei - Clarissas Thema' AND piece.title_en = 'Agnus Dei - Clarissas Thema'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 18115: Knipperdollings Tanz → 영화 <König der letzten Tage> 사운드트랙 중 "Knipperdollings Tanz"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Knipperdollings Tanz', 'knipperdollings tanz', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18115 AND piece.composer_id = 290 AND piece.title = 'Knipperdollings Tanz' AND piece.title_en = 'Knipperdollings Tanz'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'knipperdollings tanz'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Knipperdollings Tanz"', piece.title_en = 'König der letzten Tage: Knipperdollings Tanz'
WHERE piece.id = 18115 AND piece.composer_id = 290 AND piece.title = 'Knipperdollings Tanz' AND piece.title_en = 'Knipperdollings Tanz'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 19740: Clarissas Tod → 영화 <König der letzten Tage> 사운드트랙 중 "Clarissas Tod"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Clarissas Tod', 'clarissas tod', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19740 AND piece.composer_id = 290 AND piece.title = 'Clarissas Tod' AND piece.title_en = 'Clarissas Tod'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'clarissas tod'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Clarissas Tod"', piece.title_en = 'König der letzten Tage: Clarissas Tod'
WHERE piece.id = 19740 AND piece.composer_id = 290 AND piece.title = 'Clarissas Tod' AND piece.title_en = 'Clarissas Tod'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 33234: Die Nacht → 영화 <König der letzten Tage> 사운드트랙 중 "Die Nacht"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Die Nacht', 'die nacht', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33234 AND piece.composer_id = 290 AND piece.title = 'Die Nacht' AND piece.title_en = 'Die Nacht'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'die nacht'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Die Nacht"', piece.title_en = 'König der letzten Tage: Die Nacht'
WHERE piece.id = 33234 AND piece.composer_id = 290 AND piece.title = 'Die Nacht' AND piece.title_en = 'Die Nacht'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 18448: Die Eroberung → 영화 <König der letzten Tage> 사운드트랙 중 "Die Eroberung"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Die Eroberung', 'die eroberung', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18448 AND piece.composer_id = 290 AND piece.title = 'Die Eroberung' AND piece.title_en = 'Die Eroberung'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'die eroberung'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Die Eroberung"', piece.title_en = 'König der letzten Tage: Die Eroberung'
WHERE piece.id = 18448 AND piece.composer_id = 290 AND piece.title = 'Die Eroberung' AND piece.title_en = 'Die Eroberung'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 17714: Engeles Traum → 영화 <König der letzten Tage> 사운드트랙 중 "Engeles Traum"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Engeles Traum', 'engeles traum', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17714 AND piece.composer_id = 290 AND piece.title = 'Engeles Traum' AND piece.title_en = 'Engeles Traum'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'engeles traum'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Engeles Traum"', piece.title_en = 'König der letzten Tage: Engeles Traum'
WHERE piece.id = 17714 AND piece.composer_id = 290 AND piece.title = 'Engeles Traum' AND piece.title_en = 'Engeles Traum'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 16161: Die Hinrichtung → 영화 <König der letzten Tage> 사운드트랙 중 "Die Hinrichtung"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Die Hinrichtung', 'die hinrichtung', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16161 AND piece.composer_id = 290 AND piece.title = 'Die Hinrichtung' AND piece.title_en = 'Die Hinrichtung'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'die hinrichtung'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Die Hinrichtung"', piece.title_en = 'König der letzten Tage: Die Hinrichtung'
WHERE piece.id = 16161 AND piece.composer_id = 290 AND piece.title = 'Die Hinrichtung' AND piece.title_en = 'Die Hinrichtung'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 19685: Miserere - Engeles Kind → 영화 <König der letzten Tage> 사운드트랙 중 "Miserere - Engeles Kind"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Miserere - Engeles Kind', 'miserere - engeles kind', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19685 AND piece.composer_id = 290 AND piece.title = 'Miserere - Engeles Kind' AND piece.title_en = 'Miserere - Engeles Kind'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'miserere - engeles kind'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Miserere - Engeles Kind"', piece.title_en = 'König der letzten Tage: Miserere - Engeles Kind'
WHERE piece.id = 19685 AND piece.composer_id = 290 AND piece.title = 'Miserere - Engeles Kind' AND piece.title_en = 'Miserere - Engeles Kind'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 16878: Gloria (Schluß) → 영화 <König der letzten Tage> 사운드트랙 중 "Gloria (Schluß)"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Gloria (Schluß)', 'gloria (schluß)', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16878 AND piece.composer_id = 290 AND piece.title = 'Gloria (Schluß)' AND piece.title_en = 'Gloria (Schluß)'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'gloria (schluß)'
);
UPDATE pieces piece
SET piece.title = '영화 <König der letzten Tage> 사운드트랙 중 "Gloria (Schluß)"', piece.title_en = 'König der letzten Tage: Gloria (Schluß)'
WHERE piece.id = 16878 AND piece.composer_id = 290 AND piece.title = 'Gloria (Schluß)' AND piece.title_en = 'Gloria (Schluß)'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34453 AND part.linked_piece_id = piece.id);

-- 18355: Le Fantôme, son Fils, son Chauffeur et sa Voiture → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Le Fantôme, son Fils, son Chauffeur et sa Voiture"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Fantôme, son Fils, son Chauffeur et sa Voiture', 'le fantôme, son fils, son chauffeur et sa voiture', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18355 AND piece.composer_id = 290 AND piece.title = 'Le Fantôme, son Fils, son Chauffeur et sa Voiture' AND piece.title_en = 'Le Fantôme, son Fils, son Chauffeur et sa Voiture'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le fantôme, son fils, son chauffeur et sa voiture'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Le Fantôme, son Fils, son Chauffeur et sa Voiture"', piece.title_en = 'Fantôme avec chauffeur: Le Fantôme, son Fils, son Chauffeur et sa Voiture'
WHERE piece.id = 18355 AND piece.composer_id = 290 AND piece.title = 'Le Fantôme, son Fils, son Chauffeur et sa Voiture' AND piece.title_en = 'Le Fantôme, son Fils, son Chauffeur et sa Voiture'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 17564: Valse des Fantômes → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Valse des Fantômes"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Valse des Fantômes', 'valse des fantômes', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17564 AND piece.composer_id = 290 AND piece.title = 'Valse des Fantômes' AND piece.title_en = 'Valse des Fantômes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'valse des fantômes'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Valse des Fantômes"', piece.title_en = 'Fantôme avec chauffeur: Valse des Fantômes'
WHERE piece.id = 17564 AND piece.composer_id = 290 AND piece.title = 'Valse des Fantômes' AND piece.title_en = 'Valse des Fantômes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 16970: La course du fils à travers les puces → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "La course du fils à travers les puces"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La course du fils à travers les puces', 'la course du fils à travers les puces', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16970 AND piece.composer_id = 290 AND piece.title = 'La course du fils à travers les puces' AND piece.title_en = 'La course du fils à travers les puces'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la course du fils à travers les puces'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "La course du fils à travers les puces"', piece.title_en = 'Fantôme avec chauffeur: La course du fils à travers les puces'
WHERE piece.id = 16970 AND piece.composer_id = 290 AND piece.title = 'La course du fils à travers les puces' AND piece.title_en = 'La course du fils à travers les puces'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 16783: Que la vie était belle → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Que la vie était belle"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Que la vie était belle', 'que la vie était belle', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16783 AND piece.composer_id = 290 AND piece.title = 'Que la vie était belle' AND piece.title_en = 'Que la vie était belle'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'que la vie était belle'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Que la vie était belle"', piece.title_en = 'Fantôme avec chauffeur: Que la vie était belle'
WHERE piece.id = 16783 AND piece.composer_id = 290 AND piece.title = 'Que la vie était belle' AND piece.title_en = 'Que la vie était belle'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 17837: Une Française à New-York → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Une Française à New-York"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Une Française à New-York', 'une française à new-york', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17837 AND piece.composer_id = 290 AND piece.title = 'Une Française à New-York' AND piece.title_en = 'Une Française à New-York'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'une française à new-york'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Une Française à New-York"', piece.title_en = 'Fantôme avec chauffeur: Une Française à New-York'
WHERE piece.id = 17837 AND piece.composer_id = 290 AND piece.title = 'Une Française à New-York' AND piece.title_en = 'Une Française à New-York'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 19445: Papa, tu es toujours là ? → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Papa, tu es toujours là ?"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Papa, tu es toujours là ?', 'papa, tu es toujours là ?', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19445 AND piece.composer_id = 290 AND piece.title = 'Papa, tu es toujours là ?' AND piece.title_en = 'Papa, tu es toujours là ?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'papa, tu es toujours là ?'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Papa, tu es toujours là ?"', piece.title_en = 'Fantôme avec chauffeur: Papa, tu es toujours là ?'
WHERE piece.id = 19445 AND piece.composer_id = 290 AND piece.title = 'Papa, tu es toujours là ?' AND piece.title_en = 'Papa, tu es toujours là ?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 19491: Le Cardinal → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Le Cardinal"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Cardinal', 'le cardinal', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19491 AND piece.composer_id = 290 AND piece.title = 'Le Cardinal' AND piece.title_en = 'Le Cardinal'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le cardinal'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Le Cardinal"', piece.title_en = 'Fantôme avec chauffeur: Le Cardinal'
WHERE piece.id = 19491 AND piece.composer_id = 290 AND piece.title = 'Le Cardinal' AND piece.title_en = 'Le Cardinal'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 17836: L’Envol → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "L’Envol"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'L’Envol', 'l’envol', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17836 AND piece.composer_id = 290 AND piece.title = 'L’Envol' AND piece.title_en = 'L’Envol'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'l’envol'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "L’Envol"', piece.title_en = 'Fantôme avec chauffeur: L’Envol'
WHERE piece.id = 17836 AND piece.composer_id = 290 AND piece.title = 'L’Envol' AND piece.title_en = 'L’Envol'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 19967: Chez Toutankhamon → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Chez Toutankhamon"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Chez Toutankhamon', 'chez toutankhamon', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19967 AND piece.composer_id = 290 AND piece.title = 'Chez Toutankhamon' AND piece.title_en = 'Chez Toutankhamon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'chez toutankhamon'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Chez Toutankhamon"', piece.title_en = 'Fantôme avec chauffeur: Chez Toutankhamon'
WHERE piece.id = 19967 AND piece.composer_id = 290 AND piece.title = 'Chez Toutankhamon' AND piece.title_en = 'Chez Toutankhamon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 17572: À Biarritz, au Casino un soir d'été → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "À Biarritz, au Casino un soir d'été"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'À Biarritz, au Casino un soir d''été', 'à biarritz, au casino un soir d''été', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17572 AND piece.composer_id = 290 AND piece.title = 'À Biarritz, au Casino un soir d''été' AND piece.title_en = 'À Biarritz, au Casino un soir d''été'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'à biarritz, au casino un soir d''été'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "À Biarritz, au Casino un soir d''été"', piece.title_en = 'Fantôme avec chauffeur: À Biarritz, au Casino un soir d''été'
WHERE piece.id = 17572 AND piece.composer_id = 290 AND piece.title = 'À Biarritz, au Casino un soir d''été' AND piece.title_en = 'À Biarritz, au Casino un soir d''été'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 18434: Deux fantômes au paradis → 영화 <Fantôme avec chauffeur> 사운드트랙 중 "Deux fantômes au paradis"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Deux fantômes au paradis', 'deux fantômes au paradis', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18434 AND piece.composer_id = 290 AND piece.title = 'Deux fantômes au paradis' AND piece.title_en = 'Deux fantômes au paradis'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'deux fantômes au paradis'
);
UPDATE pieces piece
SET piece.title = '영화 <Fantôme avec chauffeur> 사운드트랙 중 "Deux fantômes au paradis"', piece.title_en = 'Fantôme avec chauffeur: Deux fantômes au paradis'
WHERE piece.id = 18434 AND piece.composer_id = 290 AND piece.title = 'Deux fantômes au paradis' AND piece.title_en = 'Deux fantômes au paradis'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34454 AND part.linked_piece_id = piece.id);

-- 17065: Paulina's Vigil → 영화 <진실> 사운드트랙 중 "Paulina's Vigil"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Paulina''s Vigil', 'paulina''s vigil', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17065 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Vigil' AND piece.title_en = 'Paulina''s Vigil'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'paulina''s vigil'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Paulina''s Vigil"', piece.title_en = 'Death and the Maiden: Paulina''s Vigil'
WHERE piece.id = 17065 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Vigil' AND piece.title_en = 'Paulina''s Vigil'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 18591: Paulina's Theme → 영화 <진실> 사운드트랙 중 "Paulina's Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Paulina''s Theme', 'paulina''s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18591 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Theme' AND piece.title_en = 'Paulina''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'paulina''s theme'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Paulina''s Theme"', piece.title_en = 'Death and the Maiden: Paulina''s Theme'
WHERE piece.id = 18591 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Theme' AND piece.title_en = 'Paulina''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 17972: Paulina's Escape → 영화 <진실> 사운드트랙 중 "Paulina's Escape"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Paulina''s Escape', 'paulina''s escape', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17972 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Escape' AND piece.title_en = 'Paulina''s Escape'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'paulina''s escape'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Paulina''s Escape"', piece.title_en = 'Death and the Maiden: Paulina''s Escape'
WHERE piece.id = 17972 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Escape' AND piece.title_en = 'Paulina''s Escape'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 19936: Roberto Trapped → 영화 <진실> 사운드트랙 중 "Roberto Trapped"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Roberto Trapped', 'roberto trapped', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19936 AND piece.composer_id = 290 AND piece.title = 'Roberto Trapped' AND piece.title_en = 'Roberto Trapped'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'roberto trapped'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Roberto Trapped"', piece.title_en = 'Death and the Maiden: Roberto Trapped'
WHERE piece.id = 19936 AND piece.composer_id = 290 AND piece.title = 'Roberto Trapped' AND piece.title_en = 'Roberto Trapped'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 18428: Paulina's Revenge → 영화 <진실> 사운드트랙 중 "Paulina's Revenge"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Paulina''s Revenge', 'paulina''s revenge', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18428 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Revenge' AND piece.title_en = 'Paulina''s Revenge'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'paulina''s revenge'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Paulina''s Revenge"', piece.title_en = 'Death and the Maiden: Paulina''s Revenge'
WHERE piece.id = 18428 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Revenge' AND piece.title_en = 'Paulina''s Revenge'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 18881: Paulina In Charge → 영화 <진실> 사운드트랙 중 "Paulina In Charge"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Paulina In Charge', 'paulina in charge', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18881 AND piece.composer_id = 290 AND piece.title = 'Paulina In Charge' AND piece.title_en = 'Paulina In Charge'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'paulina in charge'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Paulina In Charge"', piece.title_en = 'Death and the Maiden: Paulina In Charge'
WHERE piece.id = 18881 AND piece.composer_id = 290 AND piece.title = 'Paulina In Charge' AND piece.title_en = 'Paulina In Charge'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 19827: Paulina's Secret → 영화 <진실> 사운드트랙 중 "Paulina's Secret"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Paulina''s Secret', 'paulina''s secret', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19827 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Secret' AND piece.title_en = 'Paulina''s Secret'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'paulina''s secret'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Paulina''s Secret"', piece.title_en = 'Death and the Maiden: Paulina''s Secret'
WHERE piece.id = 19827 AND piece.composer_id = 290 AND piece.title = 'Paulina''s Secret' AND piece.title_en = 'Paulina''s Secret'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 20032: Roberto's Last Chance → 영화 <진실> 사운드트랙 중 "Roberto's Last Chance"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Roberto''s Last Chance', 'roberto''s last chance', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20032 AND piece.composer_id = 290 AND piece.title = 'Roberto''s Last Chance' AND piece.title_en = 'Roberto''s Last Chance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'roberto''s last chance'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "Roberto''s Last Chance"', piece.title_en = 'Death and the Maiden: Roberto''s Last Chance'
WHERE piece.id = 20032 AND piece.composer_id = 290 AND piece.title = 'Roberto''s Last Chance' AND piece.title_en = 'Roberto''s Last Chance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 19512: The Confession → 영화 <진실> 사운드트랙 중 "The Confession"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Confession', 'the confession', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19512 AND piece.composer_id = 290 AND piece.title = 'The Confession' AND piece.title_en = 'The Confession'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the confession'
);
UPDATE pieces piece
SET piece.title = '영화 <진실> 사운드트랙 중 "The Confession"', piece.title_en = 'Death and the Maiden: The Confession'
WHERE piece.id = 19512 AND piece.composer_id = 290 AND piece.title = 'The Confession' AND piece.title_en = 'The Confession'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34455 AND part.linked_piece_id = piece.id);

-- 19938: The Black Sun → 영화 <Il sole nero> 사운드트랙 중 "The Black Sun"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Black Sun', 'the black sun', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19938 AND piece.composer_id = 290 AND piece.title = 'The Black Sun' AND piece.title_en = 'The Black Sun'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the black sun'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "The Black Sun"', piece.title_en = 'Il Sole Nero: The Black Sun'
WHERE piece.id = 19938 AND piece.composer_id = 290 AND piece.title = 'The Black Sun' AND piece.title_en = 'The Black Sun'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 16996: The Black Sun - Version 1 → 영화 <Il sole nero> 사운드트랙 중 "The Black Sun - Version 1"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Black Sun - Version 1', 'the black sun - version 1', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16996 AND piece.composer_id = 290 AND piece.title = 'The Black Sun - Version 1' AND piece.title_en = 'The Black Sun - Version 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the black sun - version 1'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "The Black Sun - Version 1"', piece.title_en = 'Il Sole Nero: The Black Sun - Version 1'
WHERE piece.id = 16996 AND piece.composer_id = 290 AND piece.title = 'The Black Sun - Version 1' AND piece.title_en = 'The Black Sun - Version 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 20056: Manfredi's Death → 영화 <Il sole nero> 사운드트랙 중 "Manfredi's Death"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Manfredi''s Death', 'manfredi''s death', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20056 AND piece.composer_id = 290 AND piece.title = 'Manfredi''s Death' AND piece.title_en = 'Manfredi''s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'manfredi''s death'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "Manfredi''s Death"', piece.title_en = 'Il Sole Nero: Manfredi''s Death'
WHERE piece.id = 20056 AND piece.composer_id = 290 AND piece.title = 'Manfredi''s Death' AND piece.title_en = 'Manfredi''s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 18412: The Funeral → 영화 <Il sole nero> 사운드트랙 중 "The Funeral"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Funeral', 'the funeral', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18412 AND piece.composer_id = 290 AND piece.title = 'The Funeral' AND piece.title_en = 'The Funeral'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the funeral'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "The Funeral"', piece.title_en = 'Il Sole Nero: The Funeral'
WHERE piece.id = 18412 AND piece.composer_id = 290 AND piece.title = 'The Funeral' AND piece.title_en = 'The Funeral'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 17438: Agata's Theme → 영화 <Il sole nero> 사운드트랙 중 "Agata's Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Agata''s Theme', 'agata''s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17438 AND piece.composer_id = 290 AND piece.title = 'Agata''s Theme' AND piece.title_en = 'Agata''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'agata''s theme'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "Agata''s Theme"', piece.title_en = 'Il Sole Nero: Agata''s Theme'
WHERE piece.id = 17438 AND piece.composer_id = 290 AND piece.title = 'Agata''s Theme' AND piece.title_en = 'Agata''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 17104: Salvo's Theme → 영화 <Il sole nero> 사운드트랙 중 "Salvo's Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Salvo''s Theme', 'salvo''s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17104 AND piece.composer_id = 290 AND piece.title = 'Salvo''s Theme' AND piece.title_en = 'Salvo''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'salvo''s theme'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "Salvo''s Theme"', piece.title_en = 'Il Sole Nero: Salvo''s Theme'
WHERE piece.id = 17104 AND piece.composer_id = 290 AND piece.title = 'Salvo''s Theme' AND piece.title_en = 'Salvo''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 33245: The Fall → 영화 <Il sole nero> 사운드트랙 중 "The Fall"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Fall', 'the fall', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33245 AND piece.composer_id = 290 AND piece.title = 'The Fall' AND piece.title_en = 'The Fall'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the fall'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "The Fall"', piece.title_en = 'Il Sole Nero: The Fall'
WHERE piece.id = 33245 AND piece.composer_id = 290 AND piece.title = 'The Fall' AND piece.title_en = 'The Fall'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 17470: Agata's Theme - Version 1 → 영화 <Il sole nero> 사운드트랙 중 "Agata's Theme - Version 1"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Agata''s Theme - Version 1', 'agata''s theme - version 1', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17470 AND piece.composer_id = 290 AND piece.title = 'Agata''s Theme - Version 1' AND piece.title_en = 'Agata''s Theme - Version 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'agata''s theme - version 1'
);
UPDATE pieces piece
SET piece.title = '영화 <Il sole nero> 사운드트랙 중 "Agata''s Theme - Version 1"', piece.title_en = 'Il Sole Nero: Agata''s Theme - Version 1'
WHERE piece.id = 17470 AND piece.composer_id = 290 AND piece.title = 'Agata''s Theme - Version 1' AND piece.title_en = 'Agata''s Theme - Version 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34456 AND part.linked_piece_id = piece.id);

-- 16361: From a Far Countrty → 영화 <From a Far Country> 사운드트랙 중 "From a Far Countrty"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'From a Far Countrty', 'from a far countrty', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16361 AND piece.composer_id = 290 AND piece.title = 'From a Far Countrty' AND piece.title_en = 'From a Far Countrty'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'from a far countrty'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "From a Far Countrty"', piece.title_en = 'From a Far Country: From a Far Countrty'
WHERE piece.id = 16361 AND piece.composer_id = 290 AND piece.title = 'From a Far Countrty' AND piece.title_en = 'From a Far Countrty'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 19184: Kalwaria → 영화 <From a Far Country> 사운드트랙 중 "Kalwaria"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Kalwaria', 'kalwaria', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19184 AND piece.composer_id = 290 AND piece.title = 'Kalwaria' AND piece.title_en = 'Kalwaria'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'kalwaria'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Kalwaria"', piece.title_en = 'From a Far Country: Kalwaria'
WHERE piece.id = 19184 AND piece.composer_id = 290 AND piece.title = 'Kalwaria' AND piece.title_en = 'Kalwaria'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 19556: Piano Solo → 영화 <From a Far Country> 사운드트랙 중 "Piano Solo"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Piano Solo', 'piano solo', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19556 AND piece.composer_id = 290 AND piece.title = 'Piano Solo' AND piece.title_en = 'Piano Solo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'piano solo'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Piano Solo"', piece.title_en = 'From a Far Country: Piano Solo'
WHERE piece.id = 19556 AND piece.composer_id = 290 AND piece.title = 'Piano Solo' AND piece.title_en = 'Piano Solo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 33248: Theme → 영화 <From a Far Country> 사운드트랙 중 "Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Theme', 'theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33248 AND piece.composer_id = 290 AND piece.title = 'Theme' AND piece.title_en = 'Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'theme'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Theme"', piece.title_en = 'From a Far Country: Theme'
WHERE piece.id = 33248 AND piece.composer_id = 290 AND piece.title = 'Theme' AND piece.title_en = 'Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 19351: Nowa Huta → 영화 <From a Far Country> 사운드트랙 중 "Nowa Huta"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Nowa Huta', 'nowa huta', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19351 AND piece.composer_id = 290 AND piece.title = 'Nowa Huta' AND piece.title_en = 'Nowa Huta'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'nowa huta'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Nowa Huta"', piece.title_en = 'From a Far Country: Nowa Huta'
WHERE piece.id = 19351 AND piece.composer_id = 290 AND piece.title = 'Nowa Huta' AND piece.title_en = 'Nowa Huta'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 18118: Oboe Solo → 영화 <From a Far Country> 사운드트랙 중 "Oboe Solo"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Oboe Solo', 'oboe solo', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18118 AND piece.composer_id = 290 AND piece.title = 'Oboe Solo' AND piece.title_en = 'Oboe Solo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'oboe solo'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Oboe Solo"', piece.title_en = 'From a Far Country: Oboe Solo'
WHERE piece.id = 18118 AND piece.composer_id = 290 AND piece.title = 'Oboe Solo' AND piece.title_en = 'Oboe Solo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 19011: Ghetto → 영화 <From a Far Country> 사운드트랙 중 "Ghetto"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ghetto', 'ghetto', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19011 AND piece.composer_id = 290 AND piece.title = 'Ghetto' AND piece.title_en = 'Ghetto'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ghetto'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Ghetto"', piece.title_en = 'From a Far Country: Ghetto'
WHERE piece.id = 19011 AND piece.composer_id = 290 AND piece.title = 'Ghetto' AND piece.title_en = 'Ghetto'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 18185: Theme for Oboe and Orchestra → 영화 <From a Far Country> 사운드트랙 중 "Theme for Oboe and Orchestra"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Theme for Oboe and Orchestra', 'theme for oboe and orchestra', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18185 AND piece.composer_id = 290 AND piece.title = 'Theme for Oboe and Orchestra' AND piece.title_en = 'Theme for Oboe and Orchestra'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'theme for oboe and orchestra'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Theme for Oboe and Orchestra"', piece.title_en = 'From a Far Country: Theme for Oboe and Orchestra'
WHERE piece.id = 18185 AND piece.composer_id = 290 AND piece.title = 'Theme for Oboe and Orchestra' AND piece.title_en = 'Theme for Oboe and Orchestra'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 19325: Meditation → 영화 <From a Far Country> 사운드트랙 중 "Meditation"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Meditation', 'meditation', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19325 AND piece.composer_id = 290 AND piece.title = 'Meditation' AND piece.title_en = 'Meditation'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'meditation'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "Meditation"', piece.title_en = 'From a Far Country: Meditation'
WHERE piece.id = 19325 AND piece.composer_id = 290 AND piece.title = 'Meditation' AND piece.title_en = 'Meditation'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 33236: End Titles → 영화 <From a Far Country> 사운드트랙 중 "End Titles"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'End Titles', 'end titles', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 33236 AND piece.composer_id = 290 AND piece.title = 'End Titles' AND piece.title_en = 'End Titles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'end titles'
);
UPDATE pieces piece
SET piece.title = '영화 <From a Far Country> 사운드트랙 중 "End Titles"', piece.title_en = 'From a Far Country: End Titles'
WHERE piece.id = 33236 AND piece.composer_id = 290 AND piece.title = 'End Titles' AND piece.title_en = 'End Titles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34457 AND part.linked_piece_id = piece.id);

-- 16113: Hansu Sees Sunja → 드라마 <파친코> 시즌 1 사운드트랙 중 "Hansu Sees Sunja"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Hansu Sees Sunja', 'hansu sees sunja', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16113 AND piece.composer_id = 293 AND piece.title = 'Hansu Sees Sunja' AND piece.title_en = 'Hansu Sees Sunja'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'hansu sees sunja'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Hansu Sees Sunja"', piece.title_en = 'Pachinko: Hansu Sees Sunja'
WHERE piece.id = 16113 AND piece.composer_id = 293 AND piece.title = 'Hansu Sees Sunja' AND piece.title_en = 'Hansu Sees Sunja'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19113: The Mudang → 드라마 <파친코> 시즌 1 사운드트랙 중 "The Mudang"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Mudang', 'the mudang', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19113 AND piece.composer_id = 293 AND piece.title = 'The Mudang' AND piece.title_en = 'The Mudang'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the mudang'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "The Mudang"', piece.title_en = 'Pachinko: The Mudang'
WHERE piece.id = 19113 AND piece.composer_id = 293 AND piece.title = 'The Mudang' AND piece.title_en = 'The Mudang'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17322: Young Sunja → 드라마 <파친코> 시즌 1 사운드트랙 중 "Young Sunja"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Young Sunja', 'young sunja', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17322 AND piece.composer_id = 293 AND piece.title = 'Young Sunja' AND piece.title_en = 'Young Sunja'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'young sunja'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Young Sunja"', piece.title_en = 'Pachinko: Young Sunja'
WHERE piece.id = 17322 AND piece.composer_id = 293 AND piece.title = 'Young Sunja' AND piece.title_en = 'Young Sunja'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18937: Abalone Dive → 드라마 <파친코> 시즌 1 사운드트랙 중 "Abalone Dive"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Abalone Dive', 'abalone dive', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18937 AND piece.composer_id = 293 AND piece.title = 'Abalone Dive' AND piece.title_en = 'Abalone Dive'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'abalone dive'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Abalone Dive"', piece.title_en = 'Pachinko: Abalone Dive'
WHERE piece.id = 18937 AND piece.composer_id = 293 AND piece.title = 'Abalone Dive' AND piece.title_en = 'Abalone Dive'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18843: The Fishermen → 드라마 <파친코> 시즌 1 사운드트랙 중 "The Fishermen"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Fishermen', 'the fishermen', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18843 AND piece.composer_id = 293 AND piece.title = 'The Fishermen' AND piece.title_en = 'The Fishermen'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the fishermen'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "The Fishermen"', piece.title_en = 'Pachinko: The Fishermen'
WHERE piece.id = 18843 AND piece.composer_id = 293 AND piece.title = 'The Fishermen' AND piece.title_en = 'The Fishermen'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19071: The Cove → 드라마 <파친코> 시즌 1 사운드트랙 중 "The Cove"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Cove', 'the cove', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19071 AND piece.composer_id = 293 AND piece.title = 'The Cove' AND piece.title_en = 'The Cove'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the cove'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "The Cove"', piece.title_en = 'Pachinko: The Cove'
WHERE piece.id = 19071 AND piece.composer_id = 293 AND piece.title = 'The Cove' AND piece.title_en = 'The Cove'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18653: Fourteen Years → 드라마 <파친코> 시즌 1 사운드트랙 중 "Fourteen Years"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Fourteen Years', 'fourteen years', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18653 AND piece.composer_id = 293 AND piece.title = 'Fourteen Years' AND piece.title_en = 'Fourteen Years'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'fourteen years'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Fourteen Years"', piece.title_en = 'Pachinko: Fourteen Years'
WHERE piece.id = 18653 AND piece.composer_id = 293 AND piece.title = 'Fourteen Years' AND piece.title_en = 'Fourteen Years'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19519: Hana Calls → 드라마 <파친코> 시즌 1 사운드트랙 중 "Hana Calls"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Hana Calls', 'hana calls', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19519 AND piece.composer_id = 293 AND piece.title = 'Hana Calls' AND piece.title_en = 'Hana Calls'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'hana calls'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Hana Calls"', piece.title_en = 'Pachinko: Hana Calls'
WHERE piece.id = 19519 AND piece.composer_id = 293 AND piece.title = 'Hana Calls' AND piece.title_en = 'Hana Calls'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17475: This Reminds Me → 드라마 <파친코> 시즌 1 사운드트랙 중 "This Reminds Me"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'This Reminds Me', 'this reminds me', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17475 AND piece.composer_id = 293 AND piece.title = 'This Reminds Me' AND piece.title_en = 'This Reminds Me'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'this reminds me'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "This Reminds Me"', piece.title_en = 'Pachinko: This Reminds Me'
WHERE piece.id = 17475 AND piece.composer_id = 293 AND piece.title = 'This Reminds Me' AND piece.title_en = 'This Reminds Me'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18102: You Haven’t Changed → 드라마 <파친코> 시즌 1 사운드트랙 중 "You Haven’t Changed"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'You Haven’t Changed', 'you haven’t changed', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18102 AND piece.composer_id = 293 AND piece.title = 'You Haven’t Changed' AND piece.title_en = 'You Haven’t Changed'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'you haven’t changed'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "You Haven’t Changed"', piece.title_en = 'Pachinko: You Haven’t Changed'
WHERE piece.id = 18102 AND piece.composer_id = 293 AND piece.title = 'You Haven’t Changed' AND piece.title_en = 'You Haven’t Changed'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17153: A Man Who Doesn’t Matter → 드라마 <파친코> 시즌 1 사운드트랙 중 "A Man Who Doesn’t Matter"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Man Who Doesn’t Matter', 'a man who doesn’t matter', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17153 AND piece.composer_id = 293 AND piece.title = 'A Man Who Doesn’t Matter' AND piece.title_en = 'A Man Who Doesn’t Matter'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a man who doesn’t matter'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "A Man Who Doesn’t Matter"', piece.title_en = 'Pachinko: A Man Who Doesn’t Matter'
WHERE piece.id = 17153 AND piece.composer_id = 293 AND piece.title = 'A Man Who Doesn’t Matter' AND piece.title_en = 'A Man Who Doesn’t Matter'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 32920: The Wedding → 드라마 <파친코> 시즌 1 사운드트랙 중 "The Wedding"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Wedding', 'the wedding', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32920 AND piece.composer_id = 293 AND piece.title = 'The Wedding' AND piece.title_en = 'The Wedding'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the wedding'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "The Wedding"', piece.title_en = 'Pachinko: The Wedding'
WHERE piece.id = 32920 AND piece.composer_id = 293 AND piece.title = 'The Wedding' AND piece.title_en = 'The Wedding'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18760: Packing → 드라마 <파친코> 시즌 1 사운드트랙 중 "Packing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Packing', 'packing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18760 AND piece.composer_id = 293 AND piece.title = 'Packing' AND piece.title_en = 'Packing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'packing'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Packing"', piece.title_en = 'Pachinko: Packing'
WHERE piece.id = 18760 AND piece.composer_id = 293 AND piece.title = 'Packing' AND piece.title_en = 'Packing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17545: Final Call → 드라마 <파친코> 시즌 1 사운드트랙 중 "Final Call"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Final Call', 'final call', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17545 AND piece.composer_id = 293 AND piece.title = 'Final Call' AND piece.title_en = 'Final Call'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'final call'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Final Call"', piece.title_en = 'Pachinko: Final Call'
WHERE piece.id = 17545 AND piece.composer_id = 293 AND piece.title = 'Final Call' AND piece.title_en = 'Final Call'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19860: Train → 드라마 <파친코> 시즌 1 사운드트랙 중 "Train"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Train', 'train', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19860 AND piece.composer_id = 293 AND piece.title = 'Train' AND piece.title_en = 'Train'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'train'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Train"', piece.title_en = 'Pachinko: Train'
WHERE piece.id = 19860 AND piece.composer_id = 293 AND piece.title = 'Train' AND piece.title_en = 'Train'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17429: Sentimental Reasons → 드라마 <파친코> 시즌 1 사운드트랙 중 "Sentimental Reasons"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sentimental Reasons', 'sentimental reasons', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17429 AND piece.composer_id = 293 AND piece.title = 'Sentimental Reasons' AND piece.title_en = 'Sentimental Reasons'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sentimental reasons'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Sentimental Reasons"', piece.title_en = 'Pachinko: Sentimental Reasons'
WHERE piece.id = 17429 AND piece.composer_id = 293 AND piece.title = 'Sentimental Reasons' AND piece.title_en = 'Sentimental Reasons'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 16139: Osaka 1931 / Busan 1989 → 드라마 <파친코> 시즌 1 사운드트랙 중 "Osaka 1931 / Busan 1989"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Osaka 1931 / Busan 1989', 'osaka 1931 / busan 1989', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16139 AND piece.composer_id = 293 AND piece.title = 'Osaka 1931 / Busan 1989' AND piece.title_en = 'Osaka 1931 / Busan 1989'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'osaka 1931 / busan 1989'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Osaka 1931 / Busan 1989"', piece.title_en = 'Pachinko: Osaka 1931 / Busan 1989'
WHERE piece.id = 16139 AND piece.composer_id = 293 AND piece.title = 'Osaka 1931 / Busan 1989' AND piece.title_en = 'Osaka 1931 / Busan 1989'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18705: Bridge of Tears → 드라마 <파친코> 시즌 1 사운드트랙 중 "Bridge of Tears"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bridge of Tears', 'bridge of tears', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18705 AND piece.composer_id = 293 AND piece.title = 'Bridge of Tears' AND piece.title_en = 'Bridge of Tears'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bridge of tears'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Bridge of Tears"', piece.title_en = 'Pachinko: Bridge of Tears'
WHERE piece.id = 18705 AND piece.composer_id = 293 AND piece.title = 'Bridge of Tears' AND piece.title_en = 'Bridge of Tears'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 16693: A Thief → 드라마 <파친코> 시즌 1 사운드트랙 중 "A Thief"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Thief', 'a thief', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16693 AND piece.composer_id = 293 AND piece.title = 'A Thief' AND piece.title_en = 'A Thief'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a thief'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "A Thief"', piece.title_en = 'Pachinko: A Thief'
WHERE piece.id = 16693 AND piece.composer_id = 293 AND piece.title = 'A Thief' AND piece.title_en = 'A Thief'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18825: Without a Body → 드라마 <파친코> 시즌 1 사운드트랙 중 "Without a Body"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Without a Body', 'without a body', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18825 AND piece.composer_id = 293 AND piece.title = 'Without a Body' AND piece.title_en = 'Without a Body'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'without a body'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Without a Body"', piece.title_en = 'Pachinko: Without a Body'
WHERE piece.id = 18825 AND piece.composer_id = 293 AND piece.title = 'Without a Body' AND piece.title_en = 'Without a Body'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19646: Let’s Call Him Noa → 드라마 <파친코> 시즌 1 사운드트랙 중 "Let’s Call Him Noa"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Let’s Call Him Noa', 'let’s call him noa', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19646 AND piece.composer_id = 293 AND piece.title = 'Let’s Call Him Noa' AND piece.title_en = 'Let’s Call Him Noa'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'let’s call him noa'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Let’s Call Him Noa"', piece.title_en = 'Pachinko: Let’s Call Him Noa'
WHERE piece.id = 19646 AND piece.composer_id = 293 AND piece.title = 'Let’s Call Him Noa' AND piece.title_en = 'Let’s Call Him Noa'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18235: Stampede → 드라마 <파친코> 시즌 1 사운드트랙 중 "Stampede"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Stampede', 'stampede', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18235 AND piece.composer_id = 293 AND piece.title = 'Stampede' AND piece.title_en = 'Stampede'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'stampede'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Stampede"', piece.title_en = 'Pachinko: Stampede'
WHERE piece.id = 18235 AND piece.composer_id = 293 AND piece.title = 'Stampede' AND piece.title_en = 'Stampede'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17943: Isak Arrested → 드라마 <파친코> 시즌 1 사운드트랙 중 "Isak Arrested"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Isak Arrested', 'isak arrested', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17943 AND piece.composer_id = 293 AND piece.title = 'Isak Arrested' AND piece.title_en = 'Isak Arrested'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'isak arrested'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Isak Arrested"', piece.title_en = 'Pachinko: Isak Arrested'
WHERE piece.id = 17943 AND piece.composer_id = 293 AND piece.title = 'Isak Arrested' AND piece.title_en = 'Isak Arrested'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 16121: A Communist → 드라마 <파친코> 시즌 1 사운드트랙 중 "A Communist"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Communist', 'a communist', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16121 AND piece.composer_id = 293 AND piece.title = 'A Communist' AND piece.title_en = 'A Communist'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a communist'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "A Communist"', piece.title_en = 'Pachinko: A Communist'
WHERE piece.id = 16121 AND piece.composer_id = 293 AND piece.title = 'A Communist' AND piece.title_en = 'A Communist'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19554: Isak Taken → 드라마 <파친코> 시즌 1 사운드트랙 중 "Isak Taken"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Isak Taken', 'isak taken', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19554 AND piece.composer_id = 293 AND piece.title = 'Isak Taken' AND piece.title_en = 'Isak Taken'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'isak taken'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Isak Taken"', piece.title_en = 'Pachinko: Isak Taken'
WHERE piece.id = 19554 AND piece.composer_id = 293 AND piece.title = 'Isak Taken' AND piece.title_en = 'Isak Taken'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 19334: White Rice → 드라마 <파친코> 시즌 1 사운드트랙 중 "White Rice"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'White Rice', 'white rice', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19334 AND piece.composer_id = 293 AND piece.title = 'White Rice' AND piece.title_en = 'White Rice'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'white rice'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "White Rice"', piece.title_en = 'Pachinko: White Rice'
WHERE piece.id = 19334 AND piece.composer_id = 293 AND piece.title = 'White Rice' AND piece.title_en = 'White Rice'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 16034: Proposal → 드라마 <파친코> 시즌 1 사운드트랙 중 "Proposal"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Proposal', 'proposal', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16034 AND piece.composer_id = 293 AND piece.title = 'Proposal' AND piece.title_en = 'Proposal'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'proposal'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Proposal"', piece.title_en = 'Pachinko: Proposal'
WHERE piece.id = 16034 AND piece.composer_id = 293 AND piece.title = 'Proposal' AND piece.title_en = 'Proposal'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 16345: Mushrooms → 드라마 <파친코> 시즌 1 사운드트랙 중 "Mushrooms"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mushrooms', 'mushrooms', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16345 AND piece.composer_id = 293 AND piece.title = 'Mushrooms' AND piece.title_en = 'Mushrooms'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mushrooms'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Mushrooms"', piece.title_en = 'Pachinko: Mushrooms'
WHERE piece.id = 16345 AND piece.composer_id = 293 AND piece.title = 'Mushrooms' AND piece.title_en = 'Mushrooms'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 18315: Kimchi → 드라마 <파친코> 시즌 1 사운드트랙 중 "Kimchi"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Kimchi', 'kimchi', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18315 AND piece.composer_id = 293 AND piece.title = 'Kimchi' AND piece.title_en = 'Kimchi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'kimchi'
);
UPDATE pieces piece
SET piece.title = '드라마 <파친코> 시즌 1 사운드트랙 중 "Kimchi"', piece.title_en = 'Pachinko: Kimchi'
WHERE piece.id = 18315 AND piece.composer_id = 293 AND piece.title = 'Kimchi' AND piece.title_en = 'Kimchi'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34458 AND part.linked_piece_id = piece.id);

-- 17362: Funeral → Howards End: Original Series Soundtrack 중 "Funeral"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Funeral', 'funeral', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17362 AND piece.composer_id = 293 AND piece.title = 'Funeral' AND piece.title_en = 'Funeral'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'funeral'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Funeral"', piece.title_en = 'Howards End: Funeral'
WHERE piece.id = 17362 AND piece.composer_id = 293 AND piece.title = 'Funeral' AND piece.title_en = 'Funeral'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 18389: Opening → Howards End: Original Series Soundtrack 중 "Opening"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Opening', 'opening', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18389 AND piece.composer_id = 293 AND piece.title = 'Opening' AND piece.title_en = 'Opening'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'opening'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Opening"', piece.title_en = 'Howards End: Opening'
WHERE piece.id = 18389 AND piece.composer_id = 293 AND piece.title = 'Opening' AND piece.title_en = 'Opening'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 19111: Sea Side → Howards End: Original Series Soundtrack 중 "Sea Side"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sea Side', 'sea side', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19111 AND piece.composer_id = 293 AND piece.title = 'Sea Side' AND piece.title_en = 'Sea Side'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sea side'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Sea Side"', piece.title_en = 'Howards End: Sea Side'
WHERE piece.id = 19111 AND piece.composer_id = 293 AND piece.title = 'Sea Side' AND piece.title_en = 'Sea Side'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 17310: They're Starving → Howards End: Original Series Soundtrack 중 "They're Starving"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'They''re Starving', 'they''re starving', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17310 AND piece.composer_id = 293 AND piece.title = 'They''re Starving' AND piece.title_en = 'They''re Starving'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'they''re starving'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "They''re Starving"', piece.title_en = 'Howards End: They''re Starving'
WHERE piece.id = 17310 AND piece.composer_id = 293 AND piece.title = 'They''re Starving' AND piece.title_en = 'They''re Starving'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 18888: Appalling Umbrella → Howards End: Original Series Soundtrack 중 "Appalling Umbrella"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Appalling Umbrella', 'appalling umbrella', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18888 AND piece.composer_id = 293 AND piece.title = 'Appalling Umbrella' AND piece.title_en = 'Appalling Umbrella'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'appalling umbrella'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Appalling Umbrella"', piece.title_en = 'Howards End: Appalling Umbrella'
WHERE piece.id = 18888 AND piece.composer_id = 293 AND piece.title = 'Appalling Umbrella' AND piece.title_en = 'Appalling Umbrella'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 20072: Night Walk → Howards End: Original Series Soundtrack 중 "Night Walk"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Night Walk', 'night walk', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20072 AND piece.composer_id = 293 AND piece.title = 'Night Walk' AND piece.title_en = 'Night Walk'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'night walk'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Night Walk"', piece.title_en = 'Howards End: Night Walk'
WHERE piece.id = 20072 AND piece.composer_id = 293 AND piece.title = 'Night Walk' AND piece.title_en = 'Night Walk'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 18663: She's Made a Mistake → Howards End: Original Series Soundtrack 중 "She's Made a Mistake"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'She''s Made a Mistake', 'she''s made a mistake', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18663 AND piece.composer_id = 293 AND piece.title = 'She''s Made a Mistake' AND piece.title_en = 'She''s Made a Mistake'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'she''s made a mistake'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "She''s Made a Mistake"', piece.title_en = 'Howards End: She''s Made a Mistake'
WHERE piece.id = 18663 AND piece.composer_id = 293 AND piece.title = 'She''s Made a Mistake' AND piece.title_en = 'She''s Made a Mistake'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 17985: Mistress → Howards End: Original Series Soundtrack 중 "Mistress"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mistress', 'mistress', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17985 AND piece.composer_id = 293 AND piece.title = 'Mistress' AND piece.title_en = 'Mistress'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mistress'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Mistress"', piece.title_en = 'Howards End: Mistress'
WHERE piece.id = 17985 AND piece.composer_id = 293 AND piece.title = 'Mistress' AND piece.title_en = 'Mistress'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 16257: Innsbruck → Howards End: Original Series Soundtrack 중 "Innsbruck"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Innsbruck', 'innsbruck', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16257 AND piece.composer_id = 293 AND piece.title = 'Innsbruck' AND piece.title_en = 'Innsbruck'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'innsbruck'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Innsbruck"', piece.title_en = 'Howards End: Innsbruck'
WHERE piece.id = 16257 AND piece.composer_id = 293 AND piece.title = 'Innsbruck' AND piece.title_en = 'Innsbruck'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 19222: Empty House → Howards End: Original Series Soundtrack 중 "Empty House"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Empty House', 'empty house', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19222 AND piece.composer_id = 293 AND piece.title = 'Empty House' AND piece.title_en = 'Empty House'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'empty house'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Empty House"', piece.title_en = 'Howards End: Empty House'
WHERE piece.id = 19222 AND piece.composer_id = 293 AND piece.title = 'Empty House' AND piece.title_en = 'Empty House'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 17643: Miscommunication → Howards End: Original Series Soundtrack 중 "Miscommunication"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Miscommunication', 'miscommunication', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17643 AND piece.composer_id = 293 AND piece.title = 'Miscommunication' AND piece.title_en = 'Miscommunication'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'miscommunication'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Miscommunication"', piece.title_en = 'Howards End: Miscommunication'
WHERE piece.id = 17643 AND piece.composer_id = 293 AND piece.title = 'Miscommunication' AND piece.title_en = 'Miscommunication'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 16793: Bast Appears → Howards End: Original Series Soundtrack 중 "Bast Appears"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bast Appears', 'bast appears', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16793 AND piece.composer_id = 293 AND piece.title = 'Bast Appears' AND piece.title_en = 'Bast Appears'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bast appears'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Bast Appears"', piece.title_en = 'Howards End: Bast Appears'
WHERE piece.id = 16793 AND piece.composer_id = 293 AND piece.title = 'Bast Appears' AND piece.title_en = 'Bast Appears'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 16440: Abyss → Howards End: Original Series Soundtrack 중 "Abyss"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Abyss', 'abyss', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16440 AND piece.composer_id = 293 AND piece.title = 'Abyss' AND piece.title_en = 'Abyss'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'abyss'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Abyss"', piece.title_en = 'Howards End: Abyss'
WHERE piece.id = 16440 AND piece.composer_id = 293 AND piece.title = 'Abyss' AND piece.title_en = 'Abyss'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 19178: Christmas Shopping → Howards End: Original Series Soundtrack 중 "Christmas Shopping"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Christmas Shopping', 'christmas shopping', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19178 AND piece.composer_id = 293 AND piece.title = 'Christmas Shopping' AND piece.title_en = 'Christmas Shopping'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'christmas shopping'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Christmas Shopping"', piece.title_en = 'Howards End: Christmas Shopping'
WHERE piece.id = 19178 AND piece.composer_id = 293 AND piece.title = 'Christmas Shopping' AND piece.title_en = 'Christmas Shopping'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 19816: I Know → Howards End: Original Series Soundtrack 중 "I Know"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'I Know', 'i know', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19816 AND piece.composer_id = 293 AND piece.title = 'I Know' AND piece.title_en = 'I Know'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'i know'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "I Know"', piece.title_en = 'Howards End: I Know'
WHERE piece.id = 19816 AND piece.composer_id = 293 AND piece.title = 'I Know' AND piece.title_en = 'I Know'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 16148: That's Decided → Howards End: Original Series Soundtrack 중 "That's Decided"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'That''s Decided', 'that''s decided', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16148 AND piece.composer_id = 293 AND piece.title = 'That''s Decided' AND piece.title_en = 'That''s Decided'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'that''s decided'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "That''s Decided"', piece.title_en = 'Howards End: That''s Decided'
WHERE piece.id = 16148 AND piece.composer_id = 293 AND piece.title = 'That''s Decided' AND piece.title_en = 'That''s Decided'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 19944: Bast's Death → Howards End: Original Series Soundtrack 중 "Bast's Death"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bast''s Death', 'bast''s death', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19944 AND piece.composer_id = 293 AND piece.title = 'Bast''s Death' AND piece.title_en = 'Bast''s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bast''s death'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Bast''s Death"', piece.title_en = 'Howards End: Bast''s Death'
WHERE piece.id = 19944 AND piece.composer_id = 293 AND piece.title = 'Bast''s Death' AND piece.title_en = 'Bast''s Death'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 17405: In a Mist → Howards End: Original Series Soundtrack 중 "In a Mist"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'In a Mist', 'in a mist', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17405 AND piece.composer_id = 293 AND piece.title = 'In a Mist' AND piece.title_en = 'In a Mist'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'in a mist'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "In a Mist"', piece.title_en = 'Howards End: In a Mist'
WHERE piece.id = 17405 AND piece.composer_id = 293 AND piece.title = 'In a Mist' AND piece.title_en = 'In a Mist'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 18740: It's Delightful → Howards End: Original Series Soundtrack 중 "It's Delightful"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'It''s Delightful', 'it''s delightful', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18740 AND piece.composer_id = 293 AND piece.title = 'It''s Delightful' AND piece.title_en = 'It''s Delightful'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'it''s delightful'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "It''s Delightful"', piece.title_en = 'Howards End: It''s Delightful'
WHERE piece.id = 18740 AND piece.composer_id = 293 AND piece.title = 'It''s Delightful' AND piece.title_en = 'It''s Delightful'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 19682: My Dearest Boy → Howards End: Original Series Soundtrack 중 "My Dearest Boy"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'My Dearest Boy', 'my dearest boy', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19682 AND piece.composer_id = 293 AND piece.title = 'My Dearest Boy' AND piece.title_en = 'My Dearest Boy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'my dearest boy'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "My Dearest Boy"', piece.title_en = 'Howards End: My Dearest Boy'
WHERE piece.id = 19682 AND piece.composer_id = 293 AND piece.title = 'My Dearest Boy' AND piece.title_en = 'My Dearest Boy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 18060: Scruples → Howards End: Original Series Soundtrack 중 "Scruples"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Scruples', 'scruples', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18060 AND piece.composer_id = 293 AND piece.title = 'Scruples' AND piece.title_en = 'Scruples'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'scruples'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Scruples"', piece.title_en = 'Howards End: Scruples'
WHERE piece.id = 18060 AND piece.composer_id = 293 AND piece.title = 'Scruples' AND piece.title_en = 'Scruples'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 18594: Books → Howards End: Original Series Soundtrack 중 "Books"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Books', 'books', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18594 AND piece.composer_id = 293 AND piece.title = 'Books' AND piece.title_en = 'Books'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'books'
);
UPDATE pieces piece
SET piece.title = 'Howards End: Original Series Soundtrack 중 "Books"', piece.title_en = 'Howards End: Books'
WHERE piece.id = 18594 AND piece.composer_id = 293 AND piece.title = 'Books' AND piece.title_en = 'Books'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34459 AND part.linked_piece_id = piece.id);

-- 17410: Opening Cards → 영화 <Gift of Fire> 사운드트랙 중 "Opening Cards"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Opening Cards', 'opening cards', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17410 AND piece.composer_id = 293 AND piece.title = 'Opening Cards' AND piece.title_en = 'Opening Cards'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'opening cards'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Opening Cards"', piece.title_en = 'Gift of Fire: Opening Cards'
WHERE piece.id = 17410 AND piece.composer_id = 293 AND piece.title = 'Opening Cards' AND piece.title_en = 'Opening Cards'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 16026: Pottery Studio → 영화 <Gift of Fire> 사운드트랙 중 "Pottery Studio"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Pottery Studio', 'pottery studio', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16026 AND piece.composer_id = 293 AND piece.title = 'Pottery Studio' AND piece.title_en = 'Pottery Studio'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'pottery studio'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Pottery Studio"', piece.title_en = 'Gift of Fire: Pottery Studio'
WHERE piece.id = 16026 AND piece.composer_id = 293 AND piece.title = 'Pottery Studio' AND piece.title_en = 'Pottery Studio'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 19617: Yellow, Fission & Title → 영화 <Gift of Fire> 사운드트랙 중 "Yellow, Fission & Title"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Yellow, Fission & Title', 'yellow, fission & title', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19617 AND piece.composer_id = 293 AND piece.title = 'Yellow, Fission & Title' AND piece.title_en = 'Yellow, Fission & Title'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'yellow, fission & title'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Yellow, Fission & Title"', piece.title_en = 'Gift of Fire: Yellow, Fission & Title'
WHERE piece.id = 19617 AND piece.composer_id = 293 AND piece.title = 'Yellow, Fission & Title' AND piece.title_en = 'Yellow, Fission & Title'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 17318: Genshikaku Bakudan → 영화 <Gift of Fire> 사운드트랙 중 "Genshikaku Bakudan"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Genshikaku Bakudan', 'genshikaku bakudan', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17318 AND piece.composer_id = 293 AND piece.title = 'Genshikaku Bakudan' AND piece.title_en = 'Genshikaku Bakudan'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'genshikaku bakudan'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Genshikaku Bakudan"', piece.title_en = 'Gift of Fire: Genshikaku Bakudan'
WHERE piece.id = 17318 AND piece.composer_id = 293 AND piece.title = 'Genshikaku Bakudan' AND piece.title_en = 'Genshikaku Bakudan'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 19773: Demolished House → 영화 <Gift of Fire> 사운드트랙 중 "Demolished House"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Demolished House', 'demolished house', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19773 AND piece.composer_id = 293 AND piece.title = 'Demolished House' AND piece.title_en = 'Demolished House'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'demolished house'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Demolished House"', piece.title_en = 'Gift of Fire: Demolished House'
WHERE piece.id = 19773 AND piece.composer_id = 293 AND piece.title = 'Demolished House' AND piece.title_en = 'Demolished House'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 19090: Americans → 영화 <Gift of Fire> 사운드트랙 중 "Americans"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Americans', 'americans', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19090 AND piece.composer_id = 293 AND piece.title = 'Americans' AND piece.title_en = 'Americans'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'americans'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Americans"', piece.title_en = 'Gift of Fire: Americans'
WHERE piece.id = 19090 AND piece.composer_id = 293 AND piece.title = 'Americans' AND piece.title_en = 'Americans'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 17003: Okinawa Footage → 영화 <Gift of Fire> 사운드트랙 중 "Okinawa Footage"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Okinawa Footage', 'okinawa footage', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17003 AND piece.composer_id = 293 AND piece.title = 'Okinawa Footage' AND piece.title_en = 'Okinawa Footage'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'okinawa footage'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Okinawa Footage"', piece.title_en = 'Gift of Fire: Okinawa Footage'
WHERE piece.id = 17003 AND piece.composer_id = 293 AND piece.title = 'Okinawa Footage' AND piece.title_en = 'Okinawa Footage'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 17099: I’m Home → 영화 <Gift of Fire> 사운드트랙 중 "I’m Home"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'I’m Home', 'i’m home', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17099 AND piece.composer_id = 293 AND piece.title = 'I’m Home' AND piece.title_en = 'I’m Home'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'i’m home'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "I’m Home"', piece.title_en = 'Gift of Fire: I’m Home'
WHERE piece.id = 17099 AND piece.composer_id = 293 AND piece.title = 'I’m Home' AND piece.title_en = 'I’m Home'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 16053: Tops → 영화 <Gift of Fire> 사운드트랙 중 "Tops"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Tops', 'tops', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16053 AND piece.composer_id = 293 AND piece.title = 'Tops' AND piece.title_en = 'Tops'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'tops'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Tops"', piece.title_en = 'Gift of Fire: Tops'
WHERE piece.id = 16053 AND piece.composer_id = 293 AND piece.title = 'Tops' AND piece.title_en = 'Tops'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 17739: Meeting → 영화 <Gift of Fire> 사운드트랙 중 "Meeting"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Meeting', 'meeting', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17739 AND piece.composer_id = 293 AND piece.title = 'Meeting' AND piece.title_en = 'Meeting'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'meeting'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Meeting"', piece.title_en = 'Gift of Fire: Meeting'
WHERE piece.id = 17739 AND piece.composer_id = 293 AND piece.title = 'Meeting' AND piece.title_en = 'Meeting'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 18052: Fairy Tales → 영화 <Gift of Fire> 사운드트랙 중 "Fairy Tales"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Fairy Tales', 'fairy tales', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18052 AND piece.composer_id = 293 AND piece.title = 'Fairy Tales' AND piece.title_en = 'Fairy Tales'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'fairy tales'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Fairy Tales"', piece.title_en = 'Gift of Fire: Fairy Tales'
WHERE piece.id = 18052 AND piece.composer_id = 293 AND piece.title = 'Fairy Tales' AND piece.title_en = 'Fairy Tales'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 18522: Shu In The Water → 영화 <Gift of Fire> 사운드트랙 중 "Shu In The Water"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Shu In The Water', 'shu in the water', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18522 AND piece.composer_id = 293 AND piece.title = 'Shu In The Water' AND piece.title_en = 'Shu In The Water'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'shu in the water'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Shu In The Water"', piece.title_en = 'Gift of Fire: Shu In The Water'
WHERE piece.id = 18522 AND piece.composer_id = 293 AND piece.title = 'Shu In The Water' AND piece.title_en = 'Shu In The Water'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 18796: I Have To Die → 영화 <Gift of Fire> 사운드트랙 중 "I Have To Die"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'I Have To Die', 'i have to die', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18796 AND piece.composer_id = 293 AND piece.title = 'I Have To Die' AND piece.title_en = 'I Have To Die'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'i have to die'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "I Have To Die"', piece.title_en = 'Gift of Fire: I Have To Die'
WHERE piece.id = 18796 AND piece.composer_id = 293 AND piece.title = 'I Have To Die' AND piece.title_en = 'I Have To Die'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 17732: Come Back Safe → 영화 <Gift of Fire> 사운드트랙 중 "Come Back Safe"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Come Back Safe', 'come back safe', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17732 AND piece.composer_id = 293 AND piece.title = 'Come Back Safe' AND piece.title_en = 'Come Back Safe'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'come back safe'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Come Back Safe"', piece.title_en = 'Gift of Fire: Come Back Safe'
WHERE piece.id = 17732 AND piece.composer_id = 293 AND piece.title = 'Come Back Safe' AND piece.title_en = 'Come Back Safe'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 20014: All a Front → 영화 <Gift of Fire> 사운드트랙 중 "All a Front"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'All a Front', 'all a front', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20014 AND piece.composer_id = 293 AND piece.title = 'All a Front' AND piece.title_en = 'All a Front'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'all a front'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "All a Front"', piece.title_en = 'Gift of Fire: All a Front'
WHERE piece.id = 20014 AND piece.composer_id = 293 AND piece.title = 'All a Front' AND piece.title_en = 'All a Front'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 19232: Rubble → 영화 <Gift of Fire> 사운드트랙 중 "Rubble"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Rubble', 'rubble', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19232 AND piece.composer_id = 293 AND piece.title = 'Rubble' AND piece.title_en = 'Rubble'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'rubble'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Rubble"', piece.title_en = 'Gift of Fire: Rubble'
WHERE piece.id = 19232 AND piece.composer_id = 293 AND piece.title = 'Rubble' AND piece.title_en = 'Rubble'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 16160: Irredeemable → 영화 <Gift of Fire> 사운드트랙 중 "Irredeemable"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Irredeemable', 'irredeemable', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16160 AND piece.composer_id = 293 AND piece.title = 'Irredeemable' AND piece.title_en = 'Irredeemable'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'irredeemable'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Irredeemable"', piece.title_en = 'Gift of Fire: Irredeemable'
WHERE piece.id = 16160 AND piece.composer_id = 293 AND piece.title = 'Irredeemable' AND piece.title_en = 'Irredeemable'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 16242: Your Words are Terrifying → 영화 <Gift of Fire> 사운드트랙 중 "Your Words are Terrifying"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Your Words are Terrifying', 'your words are terrifying', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16242 AND piece.composer_id = 293 AND piece.title = 'Your Words are Terrifying' AND piece.title_en = 'Your Words are Terrifying'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'your words are terrifying'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Your Words are Terrifying"', piece.title_en = 'Gift of Fire: Your Words are Terrifying'
WHERE piece.id = 16242 AND piece.composer_id = 293 AND piece.title = 'Your Words are Terrifying' AND piece.title_en = 'Your Words are Terrifying'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 18266: Mount Hiei Crazy Version → 영화 <Gift of Fire> 사운드트랙 중 "Mount Hiei Crazy Version"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mount Hiei Crazy Version', 'mount hiei crazy version', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18266 AND piece.composer_id = 293 AND piece.title = 'Mount Hiei Crazy Version' AND piece.title_en = 'Mount Hiei Crazy Version'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mount hiei crazy version'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Mount Hiei Crazy Version"', piece.title_en = 'Gift of Fire: Mount Hiei Crazy Version'
WHERE piece.id = 18266 AND piece.composer_id = 293 AND piece.title = 'Mount Hiei Crazy Version' AND piece.title_en = 'Mount Hiei Crazy Version'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 17076: Mount Hiei Rhythm Version → 영화 <Gift of Fire> 사운드트랙 중 "Mount Hiei Rhythm Version"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mount Hiei Rhythm Version', 'mount hiei rhythm version', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17076 AND piece.composer_id = 293 AND piece.title = 'Mount Hiei Rhythm Version' AND piece.title_en = 'Mount Hiei Rhythm Version'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mount hiei rhythm version'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Mount Hiei Rhythm Version"', piece.title_en = 'Gift of Fire: Mount Hiei Rhythm Version'
WHERE piece.id = 17076 AND piece.composer_id = 293 AND piece.title = 'Mount Hiei Rhythm Version' AND piece.title_en = 'Mount Hiei Rhythm Version'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 16898: Runs to Setsu → 영화 <Gift of Fire> 사운드트랙 중 "Runs to Setsu"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Runs to Setsu', 'runs to setsu', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16898 AND piece.composer_id = 293 AND piece.title = 'Runs to Setsu' AND piece.title_en = 'Runs to Setsu'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'runs to setsu'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Runs to Setsu"', piece.title_en = 'Gift of Fire: Runs to Setsu'
WHERE piece.id = 16898 AND piece.composer_id = 293 AND piece.title = 'Runs to Setsu' AND piece.title_en = 'Runs to Setsu'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 18425: Credits → 영화 <Gift of Fire> 사운드트랙 중 "Credits"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Credits', 'credits', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18425 AND piece.composer_id = 293 AND piece.title = 'Credits' AND piece.title_en = 'Credits'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'credits'
);
UPDATE pieces piece
SET piece.title = '영화 <Gift of Fire> 사운드트랙 중 "Credits"', piece.title_en = 'Gift of Fire: Credits'
WHERE piece.id = 18425 AND piece.composer_id = 293 AND piece.title = 'Credits' AND piece.title_en = 'Credits'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34460 AND part.linked_piece_id = piece.id);

-- 16309: The Egg → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "The Egg"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Egg', 'the egg', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16309 AND piece.composer_id = 293 AND piece.title = 'The Egg' AND piece.title_en = 'The Egg'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the egg'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "The Egg"', piece.title_en = 'The Reader: The Egg'
WHERE piece.id = 16309 AND piece.composer_id = 293 AND piece.title = 'The Egg' AND piece.title_en = 'The Egg'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 17012: Spying → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Spying"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Spying', 'spying', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17012 AND piece.composer_id = 293 AND piece.title = 'Spying' AND piece.title_en = 'Spying'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'spying'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Spying"', piece.title_en = 'The Reader: Spying'
WHERE piece.id = 17012 AND piece.composer_id = 293 AND piece.title = 'Spying' AND piece.title_en = 'Spying'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 19320: The First Bath → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "The First Bath"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The First Bath', 'the first bath', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19320 AND piece.composer_id = 293 AND piece.title = 'The First Bath' AND piece.title_en = 'The First Bath'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the first bath'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "The First Bath"', piece.title_en = 'The Reader: The First Bath'
WHERE piece.id = 19320 AND piece.composer_id = 293 AND piece.title = 'The First Bath' AND piece.title_en = 'The First Bath'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18359: It's Not Just About You → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "It's Not Just About You"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'It''s Not Just About You', 'it''s not just about you', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18359 AND piece.composer_id = 293 AND piece.title = 'It''s Not Just About You' AND piece.title_en = 'It''s Not Just About You'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'it''s not just about you'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "It''s Not Just About You"', piece.title_en = 'The Reader: It''s Not Just About You'
WHERE piece.id = 18359 AND piece.composer_id = 293 AND piece.title = 'It''s Not Just About You' AND piece.title_en = 'It''s Not Just About You'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 17894: Tram at Dawn → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Tram at Dawn"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Tram at Dawn', 'tram at dawn', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17894 AND piece.composer_id = 293 AND piece.title = 'Tram at Dawn' AND piece.title_en = 'Tram at Dawn'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'tram at dawn'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Tram at Dawn"', piece.title_en = 'The Reader: Tram at Dawn'
WHERE piece.id = 17894 AND piece.composer_id = 293 AND piece.title = 'Tram at Dawn' AND piece.title_en = 'Tram at Dawn'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 17832: You Don't Matter → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "You Don't Matter"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'You Don''t Matter', 'you don''t matter', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17832 AND piece.composer_id = 293 AND piece.title = 'You Don''t Matter' AND piece.title_en = 'You Don''t Matter'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'you don''t matter'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "You Don''t Matter"', piece.title_en = 'The Reader: You Don''t Matter'
WHERE piece.id = 17832 AND piece.composer_id = 293 AND piece.title = 'You Don''t Matter' AND piece.title_en = 'You Don''t Matter'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18762: Reading → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Reading"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Reading', 'reading', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18762 AND piece.composer_id = 293 AND piece.title = 'Reading' AND piece.title_en = 'Reading'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'reading'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Reading"', piece.title_en = 'The Reader: Reading'
WHERE piece.id = 18762 AND piece.composer_id = 293 AND piece.title = 'Reading' AND piece.title_en = 'Reading'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 19550: Cycling Holiday → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Cycling Holiday"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Cycling Holiday', 'cycling holiday', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19550 AND piece.composer_id = 293 AND piece.title = 'Cycling Holiday' AND piece.title_en = 'Cycling Holiday'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'cycling holiday'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Cycling Holiday"', piece.title_en = 'The Reader: Cycling Holiday'
WHERE piece.id = 19550 AND piece.composer_id = 293 AND piece.title = 'Cycling Holiday' AND piece.title_en = 'Cycling Holiday'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18656: Sophie / The Lady With the Little Dog → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Sophie / The Lady With the Little Dog"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sophie / The Lady With the Little Dog', 'sophie / the lady with the little dog', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18656 AND piece.composer_id = 293 AND piece.title = 'Sophie / The Lady With the Little Dog' AND piece.title_en = 'Sophie / The Lady With the Little Dog'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sophie / the lady with the little dog'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Sophie / The Lady With the Little Dog"', piece.title_en = 'The Reader: Sophie / The Lady With the Little Dog'
WHERE piece.id = 18656 AND piece.composer_id = 293 AND piece.title = 'Sophie / The Lady With the Little Dog' AND piece.title_en = 'Sophie / The Lady With the Little Dog'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 17178: Go Back to Your Friends → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Go Back to Your Friends"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Go Back to Your Friends', 'go back to your friends', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17178 AND piece.composer_id = 293 AND piece.title = 'Go Back to Your Friends' AND piece.title_en = 'Go Back to Your Friends'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'go back to your friends'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Go Back to Your Friends"', piece.title_en = 'The Reader: Go Back to Your Friends'
WHERE piece.id = 17178 AND piece.composer_id = 293 AND piece.title = 'Go Back to Your Friends' AND piece.title_en = 'Go Back to Your Friends'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18175: Not What I Expected → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Not What I Expected"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Not What I Expected', 'not what i expected', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18175 AND piece.composer_id = 293 AND piece.title = 'Not What I Expected' AND piece.title_en = 'Not What I Expected'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'not what i expected'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Not What I Expected"', piece.title_en = 'The Reader: Not What I Expected'
WHERE piece.id = 18175 AND piece.composer_id = 293 AND piece.title = 'Not What I Expected' AND piece.title_en = 'Not What I Expected'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 16122: Handwriting → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Handwriting"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Handwriting', 'handwriting', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16122 AND piece.composer_id = 293 AND piece.title = 'Handwriting' AND piece.title_en = 'Handwriting'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'handwriting'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Handwriting"', piece.title_en = 'The Reader: Handwriting'
WHERE piece.id = 16122 AND piece.composer_id = 293 AND piece.title = 'Handwriting' AND piece.title_en = 'Handwriting'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18057: The Failed Visit → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "The Failed Visit"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Failed Visit', 'the failed visit', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18057 AND piece.composer_id = 293 AND piece.title = 'The Failed Visit' AND piece.title_en = 'The Failed Visit'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the failed visit'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "The Failed Visit"', piece.title_en = 'The Reader: The Failed Visit'
WHERE piece.id = 18057 AND piece.composer_id = 293 AND piece.title = 'The Failed Visit' AND piece.title_en = 'The Failed Visit'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 32921: Verdict → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Verdict"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Verdict', 'verdict', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32921 AND piece.composer_id = 293 AND piece.title = 'Verdict' AND piece.title_en = 'Verdict'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'verdict'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Verdict"', piece.title_en = 'The Reader: Verdict'
WHERE piece.id = 32921 AND piece.composer_id = 293 AND piece.title = 'Verdict' AND piece.title_en = 'Verdict'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 17692: Mail → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Mail"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mail', 'mail', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17692 AND piece.composer_id = 293 AND piece.title = 'Mail' AND piece.title_en = 'Mail'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mail'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Mail"', piece.title_en = 'The Reader: Mail'
WHERE piece.id = 17692 AND piece.composer_id = 293 AND piece.title = 'Mail' AND piece.title_en = 'Mail'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 16534: Letters → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Letters"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Letters', 'letters', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16534 AND piece.composer_id = 293 AND piece.title = 'Letters' AND piece.title_en = 'Letters'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'letters'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Letters"', piece.title_en = 'The Reader: Letters'
WHERE piece.id = 16534 AND piece.composer_id = 293 AND piece.title = 'Letters' AND piece.title_en = 'Letters'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18419: I Have No One Else to Ask → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "I Have No One Else to Ask"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'I Have No One Else to Ask', 'i have no one else to ask', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18419 AND piece.composer_id = 293 AND piece.title = 'I Have No One Else to Ask' AND piece.title_en = 'I Have No One Else to Ask'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'i have no one else to ask'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "I Have No One Else to Ask"', piece.title_en = 'The Reader: I Have No One Else to Ask'
WHERE piece.id = 18419 AND piece.composer_id = 293 AND piece.title = 'I Have No One Else to Ask' AND piece.title_en = 'I Have No One Else to Ask'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18305: Piles of Books → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Piles of Books"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Piles of Books', 'piles of books', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18305 AND piece.composer_id = 293 AND piece.title = 'Piles of Books' AND piece.title_en = 'Piles of Books'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'piles of books'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Piles of Books"', piece.title_en = 'The Reader: Piles of Books'
WHERE piece.id = 18305 AND piece.composer_id = 293 AND piece.title = 'Piles of Books' AND piece.title_en = 'Piles of Books'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 16318: Who Was She? → 영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Who Was She?"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Who Was She?', 'who was she?', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16318 AND piece.composer_id = 293 AND piece.title = 'Who Was She?' AND piece.title_en = 'Who Was She?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'who was she?'
);
UPDATE pieces piece
SET piece.title = '영화 <더 리더: 책 읽어주는 남자> 사운드트랙 중 "Who Was She?"', piece.title_en = 'The Reader: Who Was She?'
WHERE piece.id = 16318 AND piece.composer_id = 293 AND piece.title = 'Who Was She?' AND piece.title_en = 'Who Was She?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34461 AND part.linked_piece_id = piece.id);

-- 18838: New Baby → 영화 <Joshua> 사운드트랙 중 "New Baby"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'New Baby', 'new baby', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18838 AND piece.composer_id = 293 AND piece.title = 'New Baby' AND piece.title_en = 'New Baby'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'new baby'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "New Baby"', piece.title_en = 'Joshua: New Baby'
WHERE piece.id = 18838 AND piece.composer_id = 293 AND piece.title = 'New Baby' AND piece.title_en = 'New Baby'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 17587: Choking → 영화 <Joshua> 사운드트랙 중 "Choking"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Choking', 'choking', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17587 AND piece.composer_id = 293 AND piece.title = 'Choking' AND piece.title_en = 'Choking'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'choking'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Choking"', piece.title_en = 'Joshua: Choking'
WHERE piece.id = 17587 AND piece.composer_id = 293 AND piece.title = 'Choking' AND piece.title_en = 'Choking'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 18242: A Lot to Say → 영화 <Joshua> 사운드트랙 중 "A Lot to Say"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Lot to Say', 'a lot to say', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18242 AND piece.composer_id = 293 AND piece.title = 'A Lot to Say' AND piece.title_en = 'A Lot to Say'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a lot to say'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "A Lot to Say"', piece.title_en = 'Joshua: A Lot to Say'
WHERE piece.id = 18242 AND piece.composer_id = 293 AND piece.title = 'A Lot to Say' AND piece.title_en = 'A Lot to Say'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 19261: Mummification → 영화 <Joshua> 사운드트랙 중 "Mummification"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mummification', 'mummification', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19261 AND piece.composer_id = 293 AND piece.title = 'Mummification' AND piece.title_en = 'Mummification'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mummification'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Mummification"', piece.title_en = 'Joshua: Mummification'
WHERE piece.id = 19261 AND piece.composer_id = 293 AND piece.title = 'Mummification' AND piece.title_en = 'Mummification'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 16969: 47 Days Old → 영화 <Joshua> 사운드트랙 중 "47 Days Old"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '47 Days Old', '47 days old', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16969 AND piece.composer_id = 293 AND piece.title = '47 Days Old' AND piece.title_en = '47 Days Old'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '47 days old'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "47 Days Old"', piece.title_en = 'Joshua: 47 Days Old'
WHERE piece.id = 16969 AND piece.composer_id = 293 AND piece.title = '47 Days Old' AND piece.title_en = '47 Days Old'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 17480: The Park → 영화 <Joshua> 사운드트랙 중 "The Park"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Park', 'the park', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17480 AND piece.composer_id = 293 AND piece.title = 'The Park' AND piece.title_en = 'The Park'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the park'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "The Park"', piece.title_en = 'Joshua: The Park'
WHERE piece.id = 17480 AND piece.composer_id = 293 AND piece.title = 'The Park' AND piece.title_en = 'The Park'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 16909: Buster → 영화 <Joshua> 사운드트랙 중 "Buster"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Buster', 'buster', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16909 AND piece.composer_id = 293 AND piece.title = 'Buster' AND piece.title_en = 'Buster'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'buster'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Buster"', piece.title_en = 'Joshua: Buster'
WHERE piece.id = 16909 AND piece.composer_id = 293 AND piece.title = 'Buster' AND piece.title_en = 'Buster'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 18468: Through the Ceiling → 영화 <Joshua> 사운드트랙 중 "Through the Ceiling"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Through the Ceiling', 'through the ceiling', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18468 AND piece.composer_id = 293 AND piece.title = 'Through the Ceiling' AND piece.title_en = 'Through the Ceiling'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'through the ceiling'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Through the Ceiling"', piece.title_en = 'Joshua: Through the Ceiling'
WHERE piece.id = 18468 AND piece.composer_id = 293 AND piece.title = 'Through the Ceiling' AND piece.title_en = 'Through the Ceiling'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 32917: Hide and Seek → 영화 <Joshua> 사운드트랙 중 "Hide and Seek"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Hide and Seek', 'hide and seek', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32917 AND piece.composer_id = 293 AND piece.title = 'Hide and Seek' AND piece.title_en = 'Hide and Seek'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'hide and seek'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Hide and Seek"', piece.title_en = 'Joshua: Hide and Seek'
WHERE piece.id = 32917 AND piece.composer_id = 293 AND piece.title = 'Hide and Seek' AND piece.title_en = 'Hide and Seek'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 20044: Seth and Apep → 영화 <Joshua> 사운드트랙 중 "Seth and Apep"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Seth and Apep', 'seth and apep', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 20044 AND piece.composer_id = 293 AND piece.title = 'Seth and Apep' AND piece.title_en = 'Seth and Apep'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'seth and apep'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Seth and Apep"', piece.title_en = 'Joshua: Seth and Apep'
WHERE piece.id = 20044 AND piece.composer_id = 293 AND piece.title = 'Seth and Apep' AND piece.title_en = 'Seth and Apep'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 17133: Home Video → 영화 <Joshua> 사운드트랙 중 "Home Video"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Home Video', 'home video', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17133 AND piece.composer_id = 293 AND piece.title = 'Home Video' AND piece.title_en = 'Home Video'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'home video'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Home Video"', piece.title_en = 'Joshua: Home Video'
WHERE piece.id = 17133 AND piece.composer_id = 293 AND piece.title = 'Home Video' AND piece.title_en = 'Home Video'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 18351: Formula → 영화 <Joshua> 사운드트랙 중 "Formula"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Formula', 'formula', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18351 AND piece.composer_id = 293 AND piece.title = 'Formula' AND piece.title_en = 'Formula'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'formula'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Formula"', piece.title_en = 'Joshua: Formula'
WHERE piece.id = 18351 AND piece.composer_id = 293 AND piece.title = 'Formula' AND piece.title_en = 'Formula'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 18624: Textbook Abuse → 영화 <Joshua> 사운드트랙 중 "Textbook Abuse"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Textbook Abuse', 'textbook abuse', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18624 AND piece.composer_id = 293 AND piece.title = 'Textbook Abuse' AND piece.title_en = 'Textbook Abuse'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'textbook abuse'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Textbook Abuse"', piece.title_en = 'Joshua: Textbook Abuse'
WHERE piece.id = 18624 AND piece.composer_id = 293 AND piece.title = 'Textbook Abuse' AND piece.title_en = 'Textbook Abuse'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 16099: Joshua Hiding → 영화 <Joshua> 사운드트랙 중 "Joshua Hiding"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Joshua Hiding', 'joshua hiding', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 16099 AND piece.composer_id = 293 AND piece.title = 'Joshua Hiding' AND piece.title_en = 'Joshua Hiding'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'joshua hiding'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Joshua Hiding"', piece.title_en = 'Joshua: Joshua Hiding'
WHERE piece.id = 16099 AND piece.composer_id = 293 AND piece.title = 'Joshua Hiding' AND piece.title_en = 'Joshua Hiding'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 19681: Nobody Will Ever Love You → 영화 <Joshua> 사운드트랙 중 "Nobody Will Ever Love You"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Nobody Will Ever Love You', 'nobody will ever love you', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19681 AND piece.composer_id = 293 AND piece.title = 'Nobody Will Ever Love You' AND piece.title_en = 'Nobody Will Ever Love You'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'nobody will ever love you'
);
UPDATE pieces piece
SET piece.title = '영화 <Joshua> 사운드트랙 중 "Nobody Will Ever Love You"', piece.title_en = 'Joshua: Nobody Will Ever Love You'
WHERE piece.id = 19681 AND piece.composer_id = 293 AND piece.title = 'Nobody Will Ever Love You' AND piece.title_en = 'Nobody Will Ever Love You'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34462 AND part.linked_piece_id = piece.id);

-- 17982: Body in Water → 영화 <킬 유어 달링> 사운드트랙 중 "Body in Water"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Body in Water', 'body in water', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 17982 AND piece.composer_id = 293 AND piece.title = 'Body in Water' AND piece.title_en = 'Body in Water'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'body in water'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Body in Water"', piece.title_en = 'Kill Your Darlings: Body in Water'
WHERE piece.id = 17982 AND piece.composer_id = 293 AND piece.title = 'Body in Water' AND piece.title_en = 'Body in Water'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 18376: Columbia → 영화 <킬 유어 달링> 사운드트랙 중 "Columbia"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Columbia', 'columbia', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18376 AND piece.composer_id = 293 AND piece.title = 'Columbia' AND piece.title_en = 'Columbia'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'columbia'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Columbia"', piece.title_en = 'Kill Your Darlings: Columbia'
WHERE piece.id = 18376 AND piece.composer_id = 293 AND piece.title = 'Columbia' AND piece.title_en = 'Columbia'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 19358: Typing → 영화 <킬 유어 달링> 사운드트랙 중 "Typing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Typing', 'typing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19358 AND piece.composer_id = 293 AND piece.title = 'Typing' AND piece.title_en = 'Typing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'typing'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Typing"', piece.title_en = 'Kill Your Darlings: Typing'
WHERE piece.id = 19358 AND piece.composer_id = 293 AND piece.title = 'Typing' AND piece.title_en = 'Typing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 18267: The Murder → 영화 <킬 유어 달링> 사운드트랙 중 "The Murder"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Murder', 'the murder', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18267 AND piece.composer_id = 293 AND piece.title = 'The Murder' AND piece.title_en = 'The Murder'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the murder'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "The Murder"', piece.title_en = 'Kill Your Darlings: The Murder'
WHERE piece.id = 18267 AND piece.composer_id = 293 AND piece.title = 'The Murder' AND piece.title_en = 'The Murder'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 18388: Allen & Lucien → 영화 <킬 유어 달링> 사운드트랙 중 "Allen & Lucien"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Allen & Lucien', 'allen & lucien', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18388 AND piece.composer_id = 293 AND piece.title = 'Allen & Lucien' AND piece.title_en = 'Allen & Lucien'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'allen & lucien'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Allen & Lucien"', piece.title_en = 'Kill Your Darlings: Allen & Lucien'
WHERE piece.id = 18388 AND piece.composer_id = 293 AND piece.title = 'Allen & Lucien' AND piece.title_en = 'Allen & Lucien'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 19349: Letter → 영화 <킬 유어 달링> 사운드트랙 중 "Letter"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Letter', 'letter', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19349 AND piece.composer_id = 293 AND piece.title = 'Letter' AND piece.title_en = 'Letter'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'letter'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Letter"', piece.title_en = 'Kill Your Darlings: Letter'
WHERE piece.id = 19349 AND piece.composer_id = 293 AND piece.title = 'Letter' AND piece.title_en = 'Letter'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 15991: Plan on a Boat → 영화 <킬 유어 달링> 사운드트랙 중 "Plan on a Boat"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Plan on a Boat', 'plan on a boat', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 15991 AND piece.composer_id = 293 AND piece.title = 'Plan on a Boat' AND piece.title_en = 'Plan on a Boat'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'plan on a boat'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Plan on a Boat"', piece.title_en = 'Kill Your Darlings: Plan on a Boat'
WHERE piece.id = 15991 AND piece.composer_id = 293 AND piece.title = 'Plan on a Boat' AND piece.title_en = 'Plan on a Boat'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 19980: The Library → 영화 <킬 유어 달링> 사운드트랙 중 "The Library"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Library', 'the library', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 19980 AND piece.composer_id = 293 AND piece.title = 'The Library' AND piece.title_en = 'The Library'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the library'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "The Library"', piece.title_en = 'Kill Your Darlings: The Library'
WHERE piece.id = 19980 AND piece.composer_id = 293 AND piece.title = 'The Library' AND piece.title_en = 'The Library'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 18755: Self-Defense → 영화 <킬 유어 달링> 사운드트랙 중 "Self-Defense"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Self-Defense', 'self-defense', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 18755 AND piece.composer_id = 293 AND piece.title = 'Self-Defense' AND piece.title_en = 'Self-Defense'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'self-defense'
);
UPDATE pieces piece
SET piece.title = '영화 <킬 유어 달링> 사운드트랙 중 "Self-Defense"', piece.title_en = 'Kill Your Darlings: Self-Defense'
WHERE piece.id = 18755 AND piece.composer_id = 293 AND piece.title = 'Self-Defense' AND piece.title_en = 'Self-Defense'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34463 AND part.linked_piece_id = piece.id);

-- 32799: 100,000 People → 영화 <전쟁의 안개> 사운드트랙 중 "100,000 People"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '100,000 People', '100,000 people', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32799 AND piece.composer_id = 93 AND piece.title = '100,000 People' AND piece.title_en = '100,000 People'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '100,000 people'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "100,000 People"', piece.title_en = 'The Fog of War: 100,000 People'
WHERE piece.id = 32799 AND piece.composer_id = 93 AND piece.title = '100,000 People' AND piece.title_en = '100,000 People'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 11228: Target Destruction → 영화 <전쟁의 안개> 사운드트랙 중 "Target Destruction"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Target Destruction', 'target destruction', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11228 AND piece.composer_id = 93 AND piece.title = 'Target Destruction' AND piece.title_en = 'Target Destruction'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'target destruction'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Target Destruction"', piece.title_en = 'The Fog of War: Target Destruction'
WHERE piece.id = 11228 AND piece.composer_id = 93 AND piece.title = 'Target Destruction' AND piece.title_en = 'Target Destruction'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9303: Low Evil → 영화 <전쟁의 안개> 사운드트랙 중 "Low Evil"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Low Evil', 'low evil', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9303 AND piece.composer_id = 93 AND piece.title = 'Low Evil' AND piece.title_en = 'Low Evil'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'low evil'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Low Evil"', piece.title_en = 'The Fog of War: Low Evil'
WHERE piece.id = 9303 AND piece.composer_id = 93 AND piece.title = 'Low Evil' AND piece.title_en = 'Low Evil'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10224: Blind Moles → 영화 <전쟁의 안개> 사운드트랙 중 "Blind Moles"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Blind Moles', 'blind moles', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10224 AND piece.composer_id = 93 AND piece.title = 'Blind Moles' AND piece.title_en = 'Blind Moles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'blind moles'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Blind Moles"', piece.title_en = 'The Fog of War: Blind Moles'
WHERE piece.id = 10224 AND piece.composer_id = 93 AND piece.title = 'Blind Moles' AND piece.title_en = 'Blind Moles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 11024: Behind the Moon → 영화 <전쟁의 안개> 사운드트랙 중 "Behind the Moon"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Behind the Moon', 'behind the moon', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11024 AND piece.composer_id = 93 AND piece.title = 'Behind the Moon' AND piece.title_en = 'Behind the Moon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'behind the moon'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Behind the Moon"', piece.title_en = 'The Fog of War: Behind the Moon'
WHERE piece.id = 11024 AND piece.composer_id = 93 AND piece.title = 'Behind the Moon' AND piece.title_en = 'Behind the Moon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 8289: November 1, 1967 → 영화 <전쟁의 안개> 사운드트랙 중 "November 1, 1967"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'November 1, 1967', 'november 1, 1967', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8289 AND piece.composer_id = 93 AND piece.title = 'November 1, 1967' AND piece.title_en = 'November 1, 1967'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'november 1, 1967'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "November 1, 1967"', piece.title_en = 'The Fog of War: November 1, 1967'
WHERE piece.id = 8289 AND piece.composer_id = 93 AND piece.title = 'November 1, 1967' AND piece.title_en = 'November 1, 1967'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 8663: IBM Punch Cards → 영화 <전쟁의 안개> 사운드트랙 중 "IBM Punch Cards"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'IBM Punch Cards', 'ibm punch cards', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8663 AND piece.composer_id = 93 AND piece.title = 'IBM Punch Cards' AND piece.title_en = 'IBM Punch Cards'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ibm punch cards'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "IBM Punch Cards"', piece.title_en = 'The Fog of War: IBM Punch Cards'
WHERE piece.id = 8663 AND piece.composer_id = 93 AND piece.title = 'IBM Punch Cards' AND piece.title_en = 'IBM Punch Cards'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10808: The War to End All Wars → 영화 <전쟁의 안개> 사운드트랙 중 "The War to End All Wars"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The War to End All Wars', 'the war to end all wars', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10808 AND piece.composer_id = 93 AND piece.title = 'The War to End All Wars' AND piece.title_en = 'The War to End All Wars'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the war to end all wars'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "The War to End All Wars"', piece.title_en = 'The Fog of War: The War to End All Wars'
WHERE piece.id = 10808 AND piece.composer_id = 93 AND piece.title = 'The War to End All Wars' AND piece.title_en = 'The War to End All Wars'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 7816: Statistical Control → 영화 <전쟁의 안개> 사운드트랙 중 "Statistical Control"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Statistical Control', 'statistical control', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7816 AND piece.composer_id = 93 AND piece.title = 'Statistical Control' AND piece.title_en = 'Statistical Control'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'statistical control'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Statistical Control"', piece.title_en = 'The Fog of War: Statistical Control'
WHERE piece.id = 7816 AND piece.composer_id = 93 AND piece.title = 'Statistical Control' AND piece.title_en = 'Statistical Control'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9237: A New Weapon → 영화 <전쟁의 안개> 사운드트랙 중 "A New Weapon"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A New Weapon', 'a new weapon', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9237 AND piece.composer_id = 93 AND piece.title = 'A New Weapon' AND piece.title_en = 'A New Weapon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a new weapon'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "A New Weapon"', piece.title_en = 'The Fog of War: A New Weapon'
WHERE piece.id = 9237 AND piece.composer_id = 93 AND piece.title = 'A New Weapon' AND piece.title_en = 'A New Weapon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10844: Damned If I Don’t → 영화 <전쟁의 안개> 사운드트랙 중 "Damned If I Don’t"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Damned If I Don’t', 'damned if i don’t', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10844 AND piece.composer_id = 93 AND piece.title = 'Damned If I Don’t' AND piece.title_en = 'Damned If I Don’t'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'damned if i don’t'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Damned If I Don’t"', piece.title_en = 'The Fog of War: Damned If I Don’t'
WHERE piece.id = 10844 AND piece.composer_id = 93 AND piece.title = 'Damned If I Don’t' AND piece.title_en = 'Damned If I Don’t'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9623: Dominoes → 영화 <전쟁의 안개> 사운드트랙 중 "Dominoes"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Dominoes', 'dominoes', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9623 AND piece.composer_id = 93 AND piece.title = 'Dominoes' AND piece.title_en = 'Dominoes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'dominoes'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Dominoes"', piece.title_en = 'The Fog of War: Dominoes'
WHERE piece.id = 9623 AND piece.composer_id = 93 AND piece.title = 'Dominoes' AND piece.title_en = 'Dominoes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 7970: 67 Cities → 영화 <전쟁의 안개> 사운드트랙 중 "67 Cities"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '67 Cities', '67 cities', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7970 AND piece.composer_id = 93 AND piece.title = '67 Cities' AND piece.title_en = '67 Cities'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '67 cities'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "67 Cities"', piece.title_en = 'The Fog of War: 67 Cities'
WHERE piece.id = 7970 AND piece.composer_id = 93 AND piece.title = '67 Cities' AND piece.title_en = '67 Cities'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9115: Rolling Thunder → 영화 <전쟁의 안개> 사운드트랙 중 "Rolling Thunder"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Rolling Thunder', 'rolling thunder', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9115 AND piece.composer_id = 93 AND piece.title = 'Rolling Thunder' AND piece.title_en = 'Rolling Thunder'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'rolling thunder'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Rolling Thunder"', piece.title_en = 'The Fog of War: Rolling Thunder'
WHERE piece.id = 9115 AND piece.composer_id = 93 AND piece.title = 'Rolling Thunder' AND piece.title_en = 'Rolling Thunder'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 11021: Success → 영화 <전쟁의 안개> 사운드트랙 중 "Success"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Success', 'success', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11021 AND piece.composer_id = 93 AND piece.title = 'Success' AND piece.title_en = 'Success'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'success'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Success"', piece.title_en = 'The Fog of War: Success'
WHERE piece.id = 11021 AND piece.composer_id = 93 AND piece.title = 'Success' AND piece.title_en = 'Success'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9675: Data → 영화 <전쟁의 안개> 사운드트랙 중 "Data"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Data', 'data', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9675 AND piece.composer_id = 93 AND piece.title = 'Data' AND piece.title_en = 'Data'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'data'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Data"', piece.title_en = 'The Fog of War: Data'
WHERE piece.id = 9675 AND piece.composer_id = 93 AND piece.title = 'Data' AND piece.title_en = 'Data'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 7897: Across the World → 영화 <전쟁의 안개> 사운드트랙 중 "Across the World"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Across the World', 'across the world', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7897 AND piece.composer_id = 93 AND piece.title = 'Across the World' AND piece.title_en = 'Across the World'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'across the world'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Across the World"', piece.title_en = 'The Fog of War: Across the World'
WHERE piece.id = 7897 AND piece.composer_id = 93 AND piece.title = 'Across the World' AND piece.title_en = 'Across the World'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10140: 5 Weeks → 영화 <전쟁의 안개> 사운드트랙 중 "5 Weeks"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '5 Weeks', '5 weeks', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10140 AND piece.composer_id = 93 AND piece.title = '5 Weeks' AND piece.title_en = '5 Weeks'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '5 weeks'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "5 Weeks"', piece.title_en = 'The Fog of War: 5 Weeks'
WHERE piece.id = 10140 AND piece.composer_id = 93 AND piece.title = '5 Weeks' AND piece.title_en = '5 Weeks'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 8293: Norman Morrison → 영화 <전쟁의 안개> 사운드트랙 중 "Norman Morrison"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Norman Morrison', 'norman morrison', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8293 AND piece.composer_id = 93 AND piece.title = 'Norman Morrison' AND piece.title_en = 'Norman Morrison'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'norman morrison'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Norman Morrison"', piece.title_en = 'The Fog of War: Norman Morrison'
WHERE piece.id = 8293 AND piece.composer_id = 93 AND piece.title = 'Norman Morrison' AND piece.title_en = 'Norman Morrison'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 11239: Snowing → 영화 <전쟁의 안개> 사운드트랙 중 "Snowing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Snowing', 'snowing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11239 AND piece.composer_id = 93 AND piece.title = 'Snowing' AND piece.title_en = 'Snowing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'snowing'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Snowing"', piece.title_en = 'The Fog of War: Snowing'
WHERE piece.id = 11239 AND piece.composer_id = 93 AND piece.title = 'Snowing' AND piece.title_en = 'Snowing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10935: Gulf of Tonkin → 영화 <전쟁의 안개> 사운드트랙 중 "Gulf of Tonkin"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Gulf of Tonkin', 'gulf of tonkin', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10935 AND piece.composer_id = 93 AND piece.title = 'Gulf of Tonkin' AND piece.title_en = 'Gulf of Tonkin'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'gulf of tonkin'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Gulf of Tonkin"', piece.title_en = 'The Fog of War: Gulf of Tonkin'
WHERE piece.id = 10935 AND piece.composer_id = 93 AND piece.title = 'Gulf of Tonkin' AND piece.title_en = 'Gulf of Tonkin'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 8808: Return From Vietnam → 영화 <전쟁의 안개> 사운드트랙 중 "Return From Vietnam"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Return From Vietnam', 'return from vietnam', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8808 AND piece.composer_id = 93 AND piece.title = 'Return From Vietnam' AND piece.title_en = 'Return From Vietnam'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'return from vietnam'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Return From Vietnam"', piece.title_en = 'The Fog of War: Return From Vietnam'
WHERE piece.id = 8808 AND piece.composer_id = 93 AND piece.title = 'Return From Vietnam' AND piece.title_en = 'Return From Vietnam'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 8160: Private and Public → 영화 <전쟁의 안개> 사운드트랙 중 "Private and Public"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Private and Public', 'private and public', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8160 AND piece.composer_id = 93 AND piece.title = 'Private and Public' AND piece.title_en = 'Private and Public'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'private and public'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Private and Public"', piece.title_en = 'The Fog of War: Private and Public'
WHERE piece.id = 8160 AND piece.composer_id = 93 AND piece.title = 'Private and Public' AND piece.title_en = 'Private and Public'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 8566: Unilateralism → 영화 <전쟁의 안개> 사운드트랙 중 "Unilateralism"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Unilateralism', 'unilateralism', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8566 AND piece.composer_id = 93 AND piece.title = 'Unilateralism' AND piece.title_en = 'Unilateralism'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'unilateralism'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Unilateralism"', piece.title_en = 'The Fog of War: Unilateralism'
WHERE piece.id = 8566 AND piece.composer_id = 93 AND piece.title = 'Unilateralism' AND piece.title_en = 'Unilateralism'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10650: Why Are We Here? → 영화 <전쟁의 안개> 사운드트랙 중 "Why Are We Here?"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Why Are We Here?', 'why are we here?', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10650 AND piece.composer_id = 93 AND piece.title = 'Why Are We Here?' AND piece.title_en = 'Why Are We Here?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'why are we here?'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Why Are We Here?"', piece.title_en = 'The Fog of War: Why Are We Here?'
WHERE piece.id = 10650 AND piece.composer_id = 93 AND piece.title = 'Why Are We Here?' AND piece.title_en = 'Why Are We Here?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10345: Body Count → 영화 <전쟁의 안개> 사운드트랙 중 "Body Count"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Body Count', 'body count', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10345 AND piece.composer_id = 93 AND piece.title = 'Body Count' AND piece.title_en = 'Body Count'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'body count'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "Body Count"', piece.title_en = 'The Fog of War: Body Count'
WHERE piece.id = 10345 AND piece.composer_id = 93 AND piece.title = 'Body Count' AND piece.title_en = 'Body Count'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9622: The Light That Failed → 영화 <전쟁의 안개> 사운드트랙 중 "The Light That Failed"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Light That Failed', 'the light that failed', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9622 AND piece.composer_id = 93 AND piece.title = 'The Light That Failed' AND piece.title_en = 'The Light That Failed'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the light that failed'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "The Light That Failed"', piece.title_en = 'The Fog of War: The Light That Failed'
WHERE piece.id = 9622 AND piece.composer_id = 93 AND piece.title = 'The Light That Failed' AND piece.title_en = 'The Light That Failed'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10141: No Second Chance → 영화 <전쟁의 안개> 사운드트랙 중 "No Second Chance"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'No Second Chance', 'no second chance', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10141 AND piece.composer_id = 93 AND piece.title = 'No Second Chance' AND piece.title_en = 'No Second Chance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'no second chance'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "No Second Chance"', piece.title_en = 'The Fog of War: No Second Chance'
WHERE piece.id = 10141 AND piece.composer_id = 93 AND piece.title = 'No Second Chance' AND piece.title_en = 'No Second Chance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 9569: The Fog of War → 영화 <전쟁의 안개> 사운드트랙 중 "The Fog of War"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Fog of War', 'the fog of war', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9569 AND piece.composer_id = 93 AND piece.title = 'The Fog of War' AND piece.title_en = 'The Fog of War'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the fog of war'
);
UPDATE pieces piece
SET piece.title = '영화 <전쟁의 안개> 사운드트랙 중 "The Fog of War"', piece.title_en = 'The Fog of War: The Fog of War'
WHERE piece.id = 9569 AND piece.composer_id = 93 AND piece.title = 'The Fog of War' AND piece.title_en = 'The Fog of War'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34464 AND part.linked_piece_id = piece.id);

-- 10496: First Day of School → 영화 <노트 온 스캔들> 사운드트랙 중 "First Day of School"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'First Day of School', 'first day of school', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10496 AND piece.composer_id = 93 AND piece.title = 'First Day of School' AND piece.title_en = 'First Day of School'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'first day of school'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "First Day of School"', piece.title_en = 'Notes on a Scandal: First Day of School'
WHERE piece.id = 10496 AND piece.composer_id = 93 AND piece.title = 'First Day of School' AND piece.title_en = 'First Day of School'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10677: The History → 영화 <노트 온 스캔들> 사운드트랙 중 "The History"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The History', 'the history', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10677 AND piece.composer_id = 93 AND piece.title = 'The History' AND piece.title_en = 'The History'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the history'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "The History"', piece.title_en = 'Notes on a Scandal: The History'
WHERE piece.id = 10677 AND piece.composer_id = 93 AND piece.title = 'The History' AND piece.title_en = 'The History'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 32810: Invitation → 영화 <노트 온 스캔들> 사운드트랙 중 "Invitation"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Invitation', 'invitation', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32810 AND piece.composer_id = 93 AND piece.title = 'Invitation' AND piece.title_en = 'Invitation'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'invitation'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Invitation"', piece.title_en = 'Notes on a Scandal: Invitation'
WHERE piece.id = 32810 AND piece.composer_id = 93 AND piece.title = 'Invitation' AND piece.title_en = 'Invitation'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 9216: The Harts → 영화 <노트 온 스캔들> 사운드트랙 중 "The Harts"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Harts', 'the harts', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9216 AND piece.composer_id = 93 AND piece.title = 'The Harts' AND piece.title_en = 'The Harts'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the harts'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "The Harts"', piece.title_en = 'Notes on a Scandal: The Harts'
WHERE piece.id = 9216 AND piece.composer_id = 93 AND piece.title = 'The Harts' AND piece.title_en = 'The Harts'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 32806: Discovery → 영화 <노트 온 스캔들> 사운드트랙 중 "Discovery"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Discovery', 'discovery', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32806 AND piece.composer_id = 93 AND piece.title = 'Discovery' AND piece.title_en = 'Discovery'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'discovery'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Discovery"', piece.title_en = 'Notes on a Scandal: Discovery'
WHERE piece.id = 32806 AND piece.composer_id = 93 AND piece.title = 'Discovery' AND piece.title_en = 'Discovery'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 32805: Confession → 영화 <노트 온 스캔들> 사운드트랙 중 "Confession"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Confession', 'confession', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32805 AND piece.composer_id = 93 AND piece.title = 'Confession' AND piece.title_en = 'Confession'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'confession'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Confession"', piece.title_en = 'Notes on a Scandal: Confession'
WHERE piece.id = 32805 AND piece.composer_id = 93 AND piece.title = 'Confession' AND piece.title_en = 'Confession'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 11201: Stalking → 영화 <노트 온 스캔들> 사운드트랙 중 "Stalking"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Stalking', 'stalking', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11201 AND piece.composer_id = 93 AND piece.title = 'Stalking' AND piece.title_en = 'Stalking'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'stalking'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Stalking"', piece.title_en = 'Notes on a Scandal: Stalking'
WHERE piece.id = 11201 AND piece.composer_id = 93 AND piece.title = 'Stalking' AND piece.title_en = 'Stalking'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10670: Courage → 영화 <노트 온 스캔들> 사운드트랙 중 "Courage"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Courage', 'courage', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10670 AND piece.composer_id = 93 AND piece.title = 'Courage' AND piece.title_en = 'Courage'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'courage'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Courage"', piece.title_en = 'Notes on a Scandal: Courage'
WHERE piece.id = 10670 AND piece.composer_id = 93 AND piece.title = 'Courage' AND piece.title_en = 'Courage'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10176: Sheba & Steven → 영화 <노트 온 스캔들> 사운드트랙 중 "Sheba & Steven"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sheba & Steven', 'sheba & steven', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10176 AND piece.composer_id = 93 AND piece.title = 'Sheba & Steven' AND piece.title_en = 'Sheba & Steven'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sheba & steven'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Sheba & Steven"', piece.title_en = 'Notes on a Scandal: Sheba & Steven'
WHERE piece.id = 10176 AND piece.composer_id = 93 AND piece.title = 'Sheba & Steven' AND piece.title_en = 'Sheba & Steven'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 9509: The Promise → 영화 <노트 온 스캔들> 사운드트랙 중 "The Promise"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Promise', 'the promise', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9509 AND piece.composer_id = 93 AND piece.title = 'The Promise' AND piece.title_en = 'The Promise'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the promise'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "The Promise"', piece.title_en = 'Notes on a Scandal: The Promise'
WHERE piece.id = 9509 AND piece.composer_id = 93 AND piece.title = 'The Promise' AND piece.title_en = 'The Promise'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 8575: Good Girl → 영화 <노트 온 스캔들> 사운드트랙 중 "Good Girl"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Good Girl', 'good girl', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8575 AND piece.composer_id = 93 AND piece.title = 'Good Girl' AND piece.title_en = 'Good Girl'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'good girl'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Good Girl"', piece.title_en = 'Notes on a Scandal: Good Girl'
WHERE piece.id = 8575 AND piece.composer_id = 93 AND piece.title = 'Good Girl' AND piece.title_en = 'Good Girl'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 8969: Sheba’s Longing → 영화 <노트 온 스캔들> 사운드트랙 중 "Sheba’s Longing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sheba’s Longing', 'sheba’s longing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8969 AND piece.composer_id = 93 AND piece.title = 'Sheba’s Longing' AND piece.title_en = 'Sheba’s Longing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sheba’s longing'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Sheba’s Longing"', piece.title_en = 'Notes on a Scandal: Sheba’s Longing'
WHERE piece.id = 8969 AND piece.composer_id = 93 AND piece.title = 'Sheba’s Longing' AND piece.title_en = 'Sheba’s Longing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 8972: Someone in Your Garden → 영화 <노트 온 스캔들> 사운드트랙 중 "Someone in Your Garden"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Someone in Your Garden', 'someone in your garden', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8972 AND piece.composer_id = 93 AND piece.title = 'Someone in Your Garden' AND piece.title_en = 'Someone in Your Garden'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'someone in your garden'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Someone in Your Garden"', piece.title_en = 'Notes on a Scandal: Someone in Your Garden'
WHERE piece.id = 8972 AND piece.composer_id = 93 AND piece.title = 'Someone in Your Garden' AND piece.title_en = 'Someone in Your Garden'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 7744: A Life Lived Together → 영화 <노트 온 스캔들> 사운드트랙 중 "A Life Lived Together"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Life Lived Together', 'a life lived together', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7744 AND piece.composer_id = 93 AND piece.title = 'A Life Lived Together' AND piece.title_en = 'A Life Lived Together'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a life lived together'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "A Life Lived Together"', piece.title_en = 'Notes on a Scandal: A Life Lived Together'
WHERE piece.id = 7744 AND piece.composer_id = 93 AND piece.title = 'A Life Lived Together' AND piece.title_en = 'A Life Lived Together'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10186: Someone Has Died → 영화 <노트 온 스캔들> 사운드트랙 중 "Someone Has Died"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Someone Has Died', 'someone has died', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10186 AND piece.composer_id = 93 AND piece.title = 'Someone Has Died' AND piece.title_en = 'Someone Has Died'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'someone has died'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Someone Has Died"', piece.title_en = 'Notes on a Scandal: Someone Has Died'
WHERE piece.id = 10186 AND piece.composer_id = 93 AND piece.title = 'Someone Has Died' AND piece.title_en = 'Someone Has Died'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 32802: Betrayal → 영화 <노트 온 스캔들> 사운드트랙 중 "Betrayal"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Betrayal', 'betrayal', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32802 AND piece.composer_id = 93 AND piece.title = 'Betrayal' AND piece.title_en = 'Betrayal'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'betrayal'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Betrayal"', piece.title_en = 'Notes on a Scandal: Betrayal'
WHERE piece.id = 32802 AND piece.composer_id = 93 AND piece.title = 'Betrayal' AND piece.title_en = 'Betrayal'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 11274: It’s Your Choice → 영화 <노트 온 스캔들> 사운드트랙 중 "It’s Your Choice"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'It’s Your Choice', 'it’s your choice', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11274 AND piece.composer_id = 93 AND piece.title = 'It’s Your Choice' AND piece.title_en = 'It’s Your Choice'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'it’s your choice'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "It’s Your Choice"', piece.title_en = 'Notes on a Scandal: It’s Your Choice'
WHERE piece.id = 11274 AND piece.composer_id = 93 AND piece.title = 'It’s Your Choice' AND piece.title_en = 'It’s Your Choice'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10632: Barbara’s House → 영화 <노트 온 스캔들> 사운드트랙 중 "Barbara’s House"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Barbara’s House', 'barbara’s house', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10632 AND piece.composer_id = 93 AND piece.title = 'Barbara’s House' AND piece.title_en = 'Barbara’s House'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'barbara’s house'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Barbara’s House"', piece.title_en = 'Notes on a Scandal: Barbara’s House'
WHERE piece.id = 10632 AND piece.composer_id = 93 AND piece.title = 'Barbara’s House' AND piece.title_en = 'Barbara’s House'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10348: Going Home → 영화 <노트 온 스캔들> 사운드트랙 중 "Going Home"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Going Home', 'going home', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10348 AND piece.composer_id = 93 AND piece.title = 'Going Home' AND piece.title_en = 'Going Home'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'going home'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "Going Home"', piece.title_en = 'Notes on a Scandal: Going Home'
WHERE piece.id = 10348 AND piece.composer_id = 93 AND piece.title = 'Going Home' AND piece.title_en = 'Going Home'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 10057: I Knew Her → 영화 <노트 온 스캔들> 사운드트랙 중 "I Knew Her"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'I Knew Her', 'i knew her', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10057 AND piece.composer_id = 93 AND piece.title = 'I Knew Her' AND piece.title_en = 'I Knew Her'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'i knew her'
);
UPDATE pieces piece
SET piece.title = '영화 <노트 온 스캔들> 사운드트랙 중 "I Knew Her"', piece.title_en = 'Notes on a Scandal: I Knew Her'
WHERE piece.id = 10057 AND piece.composer_id = 93 AND piece.title = 'I Knew Her' AND piece.title_en = 'I Knew Her'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34465 AND part.linked_piece_id = piece.id);

-- 8604: Jenipapo → 영화 <Jenipapo> 사운드트랙 중 "Jenipapo"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Jenipapo', 'jenipapo', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8604 AND piece.composer_id = 93 AND piece.title = 'Jenipapo' AND piece.title_en = 'Jenipapo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'jenipapo'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Jenipapo"', piece.title_en = 'Jenipapo: Jenipapo'
WHERE piece.id = 8604 AND piece.composer_id = 93 AND piece.title = 'Jenipapo' AND piece.title_en = 'Jenipapo'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 7804: Coleman’s Theme → 영화 <Jenipapo> 사운드트랙 중 "Coleman’s Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Coleman’s Theme', 'coleman’s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7804 AND piece.composer_id = 93 AND piece.title = 'Coleman’s Theme' AND piece.title_en = 'Coleman’s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'coleman’s theme'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Coleman’s Theme"', piece.title_en = 'Jenipapo: Coleman’s Theme'
WHERE piece.id = 7804 AND piece.composer_id = 93 AND piece.title = 'Coleman’s Theme' AND piece.title_en = 'Coleman’s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 11270: Political Connections → 영화 <Jenipapo> 사운드트랙 중 "Political Connections"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Political Connections', 'political connections', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11270 AND piece.composer_id = 93 AND piece.title = 'Political Connections' AND piece.title_en = 'Political Connections'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'political connections'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Political Connections"', piece.title_en = 'Jenipapo: Political Connections'
WHERE piece.id = 11270 AND piece.composer_id = 93 AND piece.title = 'Political Connections' AND piece.title_en = 'Political Connections'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 11042: Father Stephen Lewis → 영화 <Jenipapo> 사운드트랙 중 "Father Stephen Lewis"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Father Stephen Lewis', 'father stephen lewis', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11042 AND piece.composer_id = 93 AND piece.title = 'Father Stephen Lewis' AND piece.title_en = 'Father Stephen Lewis'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'father stephen lewis'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Father Stephen Lewis"', piece.title_en = 'Jenipapo: Father Stephen Lewis'
WHERE piece.id = 11042 AND piece.composer_id = 93 AND piece.title = 'Father Stephen Lewis' AND piece.title_en = 'Father Stephen Lewis'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 11170: Disappearance → 영화 <Jenipapo> 사운드트랙 중 "Disappearance"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Disappearance', 'disappearance', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11170 AND piece.composer_id = 93 AND piece.title = 'Disappearance' AND piece.title_en = 'Disappearance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'disappearance'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Disappearance"', piece.title_en = 'Jenipapo: Disappearance'
WHERE piece.id = 11170 AND piece.composer_id = 93 AND piece.title = 'Disappearance' AND piece.title_en = 'Disappearance'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 8235: Land‐Grab → 영화 <Jenipapo> 사운드트랙 중 "Land‐Grab"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Land‐Grab', 'land‐grab', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8235 AND piece.composer_id = 93 AND piece.title = 'Land‐Grab' AND piece.title_en = 'Land‐Grab'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'land‐grab'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Land‐Grab"', piece.title_en = 'Jenipapo: Land‐Grab'
WHERE piece.id = 8235 AND piece.composer_id = 93 AND piece.title = 'Land‐Grab' AND piece.title_en = 'Land‐Grab'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 9010: Remaining Silent Now → 영화 <Jenipapo> 사운드트랙 중 "Remaining Silent Now"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Remaining Silent Now', 'remaining silent now', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9010 AND piece.composer_id = 93 AND piece.title = 'Remaining Silent Now' AND piece.title_en = 'Remaining Silent Now'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'remaining silent now'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Remaining Silent Now"', piece.title_en = 'Jenipapo: Remaining Silent Now'
WHERE piece.id = 9010 AND piece.composer_id = 93 AND piece.title = 'Remaining Silent Now' AND piece.title_en = 'Remaining Silent Now'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 10457: Connected Politically → 영화 <Jenipapo> 사운드트랙 중 "Connected Politically"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Connected Politically', 'connected politically', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10457 AND piece.composer_id = 93 AND piece.title = 'Connected Politically' AND piece.title_en = 'Connected Politically'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'connected politically'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Connected Politically"', piece.title_en = 'Jenipapo: Connected Politically'
WHERE piece.id = 10457 AND piece.composer_id = 93 AND piece.title = 'Connected Politically' AND piece.title_en = 'Connected Politically'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 10423: Coleman’s Dilemma → 영화 <Jenipapo> 사운드트랙 중 "Coleman’s Dilemma"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Coleman’s Dilemma', 'coleman’s dilemma', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10423 AND piece.composer_id = 93 AND piece.title = 'Coleman’s Dilemma' AND piece.title_en = 'Coleman’s Dilemma'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'coleman’s dilemma'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Coleman’s Dilemma"', piece.title_en = 'Jenipapo: Coleman’s Dilemma'
WHERE piece.id = 10423 AND piece.composer_id = 93 AND piece.title = 'Coleman’s Dilemma' AND piece.title_en = 'Coleman’s Dilemma'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 9967: The Reclamation Bill → 영화 <Jenipapo> 사운드트랙 중 "The Reclamation Bill"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Reclamation Bill', 'the reclamation bill', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9967 AND piece.composer_id = 93 AND piece.title = 'The Reclamation Bill' AND piece.title_en = 'The Reclamation Bill'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the reclamation bill'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "The Reclamation Bill"', piece.title_en = 'Jenipapo: The Reclamation Bill'
WHERE piece.id = 9967 AND piece.composer_id = 93 AND piece.title = 'The Reclamation Bill' AND piece.title_en = 'The Reclamation Bill'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 11125: Journalism 101 → 영화 <Jenipapo> 사운드트랙 중 "Journalism 101"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Journalism 101', 'journalism 101', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11125 AND piece.composer_id = 93 AND piece.title = 'Journalism 101' AND piece.title_en = 'Journalism 101'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'journalism 101'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Journalism 101"', piece.title_en = 'Jenipapo: Journalism 101'
WHERE piece.id = 11125 AND piece.composer_id = 93 AND piece.title = 'Journalism 101' AND piece.title_en = 'Journalism 101'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 10253: Bahia → 영화 <Jenipapo> 사운드트랙 중 "Bahia"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Bahia', 'bahia', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10253 AND piece.composer_id = 93 AND piece.title = 'Bahia' AND piece.title_en = 'Bahia'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'bahia'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Bahia"', piece.title_en = 'Jenipapo: Bahia'
WHERE piece.id = 10253 AND piece.composer_id = 93 AND piece.title = 'Bahia' AND piece.title_en = 'Bahia'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 8690: Coleman’s Consequences → 영화 <Jenipapo> 사운드트랙 중 "Coleman’s Consequences"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Coleman’s Consequences', 'coleman’s consequences', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8690 AND piece.composer_id = 93 AND piece.title = 'Coleman’s Consequences' AND piece.title_en = 'Coleman’s Consequences'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'coleman’s consequences'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Coleman’s Consequences"', piece.title_en = 'Jenipapo: Coleman’s Consequences'
WHERE piece.id = 8690 AND piece.composer_id = 93 AND piece.title = 'Coleman’s Consequences' AND piece.title_en = 'Coleman’s Consequences'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 11222: The Interview → 영화 <Jenipapo> 사운드트랙 중 "The Interview"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Interview', 'the interview', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11222 AND piece.composer_id = 93 AND piece.title = 'The Interview' AND piece.title_en = 'The Interview'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the interview'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "The Interview"', piece.title_en = 'Jenipapo: The Interview'
WHERE piece.id = 11222 AND piece.composer_id = 93 AND piece.title = 'The Interview' AND piece.title_en = 'The Interview'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 8149: Where We Go → 영화 <Jenipapo> 사운드트랙 중 "Where We Go"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Where We Go', 'where we go', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8149 AND piece.composer_id = 93 AND piece.title = 'Where We Go' AND piece.title_en = 'Where We Go'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'where we go'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Where We Go"', piece.title_en = 'Jenipapo: Where We Go'
WHERE piece.id = 8149 AND piece.composer_id = 93 AND piece.title = 'Where We Go' AND piece.title_en = 'Where We Go'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 8029: Jenipapo Finale → 영화 <Jenipapo> 사운드트랙 중 "Jenipapo Finale"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Jenipapo Finale', 'jenipapo finale', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8029 AND piece.composer_id = 93 AND piece.title = 'Jenipapo Finale' AND piece.title_en = 'Jenipapo Finale'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'jenipapo finale'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Jenipapo Finale"', piece.title_en = 'Jenipapo: Jenipapo Finale'
WHERE piece.id = 8029 AND piece.composer_id = 93 AND piece.title = 'Jenipapo Finale' AND piece.title_en = 'Jenipapo Finale'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 9257: Ignorant Sky → 영화 <Jenipapo> 사운드트랙 중 "Ignorant Sky"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ignorant Sky', 'ignorant sky', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9257 AND piece.composer_id = 93 AND piece.title = 'Ignorant Sky' AND piece.title_en = 'Ignorant Sky'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ignorant sky'
);
UPDATE pieces piece
SET piece.title = '영화 <Jenipapo> 사운드트랙 중 "Ignorant Sky"', piece.title_en = 'Jenipapo: Ignorant Sky'
WHERE piece.id = 9257 AND piece.composer_id = 93 AND piece.title = 'Ignorant Sky' AND piece.title_en = 'Ignorant Sky'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34466 AND part.linked_piece_id = piece.id);

-- 9581: Secret Agent → 영화 <비밀요원> 사운드트랙 중 "Secret Agent"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Secret Agent', 'secret agent', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9581 AND piece.composer_id = 93 AND piece.title = 'Secret Agent' AND piece.title_en = 'Secret Agent'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'secret agent'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Secret Agent"', piece.title_en = 'The Secret Agent: Secret Agent'
WHERE piece.id = 9581 AND piece.composer_id = 93 AND piece.title = 'Secret Agent' AND piece.title_en = 'Secret Agent'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 9390: Winnie Remembers → 영화 <비밀요원> 사운드트랙 중 "Winnie Remembers"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Winnie Remembers', 'winnie remembers', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9390 AND piece.composer_id = 93 AND piece.title = 'Winnie Remembers' AND piece.title_en = 'Winnie Remembers'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'winnie remembers'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Winnie Remembers"', piece.title_en = 'The Secret Agent: Winnie Remembers'
WHERE piece.id = 9390 AND piece.composer_id = 93 AND piece.title = 'Winnie Remembers' AND piece.title_en = 'Winnie Remembers'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 9250: Verloc and the Russian Embassy → 영화 <비밀요원> 사운드트랙 중 "Verloc and the Russian Embassy"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Verloc and the Russian Embassy', 'verloc and the russian embassy', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9250 AND piece.composer_id = 93 AND piece.title = 'Verloc and the Russian Embassy' AND piece.title_en = 'Verloc and the Russian Embassy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'verloc and the russian embassy'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Verloc and the Russian Embassy"', piece.title_en = 'The Secret Agent: Verloc and the Russian Embassy'
WHERE piece.id = 9250 AND piece.composer_id = 93 AND piece.title = 'Verloc and the Russian Embassy' AND piece.title_en = 'Verloc and the Russian Embassy'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 8427: Blood on the Stairs → 영화 <비밀요원> 사운드트랙 중 "Blood on the Stairs"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Blood on the Stairs', 'blood on the stairs', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8427 AND piece.composer_id = 93 AND piece.title = 'Blood on the Stairs' AND piece.title_en = 'Blood on the Stairs'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'blood on the stairs'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Blood on the Stairs"', piece.title_en = 'The Secret Agent: Blood on the Stairs'
WHERE piece.id = 8427 AND piece.composer_id = 93 AND piece.title = 'Blood on the Stairs' AND piece.title_en = 'Blood on the Stairs'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 7862: The First Meridian → 영화 <비밀요원> 사운드트랙 중 "The First Meridian"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The First Meridian', 'the first meridian', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7862 AND piece.composer_id = 93 AND piece.title = 'The First Meridian' AND piece.title_en = 'The First Meridian'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the first meridian'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "The First Meridian"', piece.title_en = 'The Secret Agent: The First Meridian'
WHERE piece.id = 7862 AND piece.composer_id = 93 AND piece.title = 'The First Meridian' AND piece.title_en = 'The First Meridian'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 10339: Emigration → 영화 <비밀요원> 사운드트랙 중 "Emigration"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Emigration', 'emigration', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10339 AND piece.composer_id = 93 AND piece.title = 'Emigration' AND piece.title_en = 'Emigration'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'emigration'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Emigration"', piece.title_en = 'The Secret Agent: Emigration'
WHERE piece.id = 10339 AND piece.composer_id = 93 AND piece.title = 'Emigration' AND piece.title_en = 'Emigration'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 9061: Trust → 영화 <비밀요원> 사운드트랙 중 "Trust"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Trust', 'trust', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9061 AND piece.composer_id = 93 AND piece.title = 'Trust' AND piece.title_en = 'Trust'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'trust'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Trust"', piece.title_en = 'The Secret Agent: Trust'
WHERE piece.id = 9061 AND piece.composer_id = 93 AND piece.title = 'Trust' AND piece.title_en = 'Trust'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 8234: Winnie? → 영화 <비밀요원> 사운드트랙 중 "Winnie?"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Winnie?', 'winnie?', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8234 AND piece.composer_id = 93 AND piece.title = 'Winnie?' AND piece.title_en = 'Winnie?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'winnie?'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Winnie?"', piece.title_en = 'The Secret Agent: Winnie?'
WHERE piece.id = 8234 AND piece.composer_id = 93 AND piece.title = 'Winnie?' AND piece.title_en = 'Winnie?'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 9779: Explosives → 영화 <비밀요원> 사운드트랙 중 "Explosives"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Explosives', 'explosives', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9779 AND piece.composer_id = 93 AND piece.title = 'Explosives' AND piece.title_en = 'Explosives'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'explosives'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Explosives"', piece.title_en = 'The Secret Agent: Explosives'
WHERE piece.id = 9779 AND piece.composer_id = 93 AND piece.title = 'Explosives' AND piece.title_en = 'Explosives'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 10656: All the Money → 영화 <비밀요원> 사운드트랙 중 "All the Money"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'All the Money', 'all the money', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10656 AND piece.composer_id = 93 AND piece.title = 'All the Money' AND piece.title_en = 'All the Money'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'all the money'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "All the Money"', piece.title_en = 'The Secret Agent: All the Money'
WHERE piece.id = 10656 AND piece.composer_id = 93 AND piece.title = 'All the Money' AND piece.title_en = 'All the Money'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 11079: Simple → 영화 <비밀요원> 사운드트랙 중 "Simple"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Simple', 'simple', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11079 AND piece.composer_id = 93 AND piece.title = 'Simple' AND piece.title_en = 'Simple'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'simple'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Simple"', piece.title_en = 'The Secret Agent: Simple'
WHERE piece.id = 11079 AND piece.composer_id = 93 AND piece.title = 'Simple' AND piece.title_en = 'Simple'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 8288: Roast Beef → 영화 <비밀요원> 사운드트랙 중 "Roast Beef"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Roast Beef', 'roast beef', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8288 AND piece.composer_id = 93 AND piece.title = 'Roast Beef' AND piece.title_en = 'Roast Beef'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'roast beef'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Roast Beef"', piece.title_en = 'The Secret Agent: Roast Beef'
WHERE piece.id = 8288 AND piece.composer_id = 93 AND piece.title = 'Roast Beef' AND piece.title_en = 'Roast Beef'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 8499: Safe Journey → 영화 <비밀요원> 사운드트랙 중 "Safe Journey"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Safe Journey', 'safe journey', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8499 AND piece.composer_id = 93 AND piece.title = 'Safe Journey' AND piece.title_en = 'Safe Journey'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'safe journey'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Safe Journey"', piece.title_en = 'The Secret Agent: Safe Journey'
WHERE piece.id = 8499 AND piece.composer_id = 93 AND piece.title = 'Safe Journey' AND piece.title_en = 'Safe Journey'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 9016: Ossipon is Tempted → 영화 <비밀요원> 사운드트랙 중 "Ossipon is Tempted"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ossipon is Tempted', 'ossipon is tempted', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9016 AND piece.composer_id = 93 AND piece.title = 'Ossipon is Tempted' AND piece.title_en = 'Ossipon is Tempted'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ossipon is tempted'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Ossipon is Tempted"', piece.title_en = 'The Secret Agent: Ossipon is Tempted'
WHERE piece.id = 9016 AND piece.composer_id = 93 AND piece.title = 'Ossipon is Tempted' AND piece.title_en = 'Ossipon is Tempted'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 8374: Winnie Goes to Sea → 영화 <비밀요원> 사운드트랙 중 "Winnie Goes to Sea"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Winnie Goes to Sea', 'winnie goes to sea', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8374 AND piece.composer_id = 93 AND piece.title = 'Winnie Goes to Sea' AND piece.title_en = 'Winnie Goes to Sea'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'winnie goes to sea'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Winnie Goes to Sea"', piece.title_en = 'The Secret Agent: Winnie Goes to Sea'
WHERE piece.id = 8374 AND piece.composer_id = 93 AND piece.title = 'Winnie Goes to Sea' AND piece.title_en = 'Winnie Goes to Sea'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 8208: Secret Agent Ending → 영화 <비밀요원> 사운드트랙 중 "Secret Agent Ending"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Secret Agent Ending', 'secret agent ending', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8208 AND piece.composer_id = 93 AND piece.title = 'Secret Agent Ending' AND piece.title_en = 'Secret Agent Ending'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'secret agent ending'
);
UPDATE pieces piece
SET piece.title = '영화 <비밀요원> 사운드트랙 중 "Secret Agent Ending"', piece.title_en = 'The Secret Agent: Secret Agent Ending'
WHERE piece.id = 8208 AND piece.composer_id = 93 AND piece.title = 'Secret Agent Ending' AND piece.title_en = 'Secret Agent Ending'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34467 AND part.linked_piece_id = piece.id);

-- 9637: L'Envol des cygnes → 영화 <Les Animaux amoureux> 사운드트랙 중 "L'Envol des cygnes"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'L''Envol des cygnes', 'l''envol des cygnes', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9637 AND piece.composer_id = 93 AND piece.title = 'L''Envol des cygnes' AND piece.title_en = 'L''Envol des cygnes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'l''envol des cygnes'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "L''Envol des cygnes"', piece.title_en = 'Les Animaux amoureux: L''Envol des cygnes'
WHERE piece.id = 9637 AND piece.composer_id = 93 AND piece.title = 'L''Envol des cygnes' AND piece.title_en = 'L''Envol des cygnes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 8932: La Toilette → 영화 <Les Animaux amoureux> 사운드트랙 중 "La Toilette"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Toilette', 'la toilette', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8932 AND piece.composer_id = 93 AND piece.title = 'La Toilette' AND piece.title_en = 'La Toilette'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la toilette'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "La Toilette"', piece.title_en = 'Les Animaux amoureux: La Toilette'
WHERE piece.id = 8932 AND piece.composer_id = 93 AND piece.title = 'La Toilette' AND piece.title_en = 'La Toilette'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 8365: Les Regards des flairs → 영화 <Les Animaux amoureux> 사운드트랙 중 "Les Regards des flairs"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Regards des flairs', 'les regards des flairs', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8365 AND piece.composer_id = 93 AND piece.title = 'Les Regards des flairs' AND piece.title_en = 'Les Regards des flairs'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les regards des flairs'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Les Regards des flairs"', piece.title_en = 'Les Animaux amoureux: Les Regards des flairs'
WHERE piece.id = 8365 AND piece.composer_id = 93 AND piece.title = 'Les Regards des flairs' AND piece.title_en = 'Les Regards des flairs'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 9632: Les Combats → 영화 <Les Animaux amoureux> 사운드트랙 중 "Les Combats"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Combats', 'les combats', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9632 AND piece.composer_id = 93 AND piece.title = 'Les Combats' AND piece.title_en = 'Les Combats'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les combats'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Les Combats"', piece.title_en = 'Les Animaux amoureux: Les Combats'
WHERE piece.id = 9632 AND piece.composer_id = 93 AND piece.title = 'Les Combats' AND piece.title_en = 'Les Combats'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 9941: 새들의 발레 → 영화 <Les Animaux amoureux> 사운드트랙 중 "Le Ballet des oiseaux"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'ko', 'alias', '새들의 발레', '새들의 발레', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9941 AND piece.composer_id = 93 AND piece.title = '새들의 발레' AND piece.title_en = 'Le Ballet des oiseaux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'ko' AND alias.alias_kind = 'alias' AND alias.normalized_value = '새들의 발레'
);
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Ballet des oiseaux', 'le ballet des oiseaux', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9941 AND piece.composer_id = 93 AND piece.title = '새들의 발레' AND piece.title_en = 'Le Ballet des oiseaux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le ballet des oiseaux'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Le Ballet des oiseaux"', piece.title_en = 'Les Animaux amoureux: Le Ballet des oiseaux'
WHERE piece.id = 9941 AND piece.composer_id = 93 AND piece.title = '새들의 발레' AND piece.title_en = 'Le Ballet des oiseaux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 9103: La Naissance du faon → 영화 <Les Animaux amoureux> 사운드트랙 중 "La Naissance du faon"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Naissance du faon', 'la naissance du faon', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9103 AND piece.composer_id = 93 AND piece.title = 'La Naissance du faon' AND piece.title_en = 'La Naissance du faon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la naissance du faon'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "La Naissance du faon"', piece.title_en = 'Les Animaux amoureux: La Naissance du faon'
WHERE piece.id = 9103 AND piece.composer_id = 93 AND piece.title = 'La Naissance du faon' AND piece.title_en = 'La Naissance du faon'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 10033: Le Paon et les Grues japonaises → 영화 <Les Animaux amoureux> 사운드트랙 중 "Le Paon et les Grues japonaises"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Paon et les Grues japonaises', 'le paon et les grues japonaises', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10033 AND piece.composer_id = 93 AND piece.title = 'Le Paon et les Grues japonaises' AND piece.title_en = 'Le Paon et les Grues japonaises'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le paon et les grues japonaises'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Le Paon et les Grues japonaises"', piece.title_en = 'Les Animaux amoureux: Le Paon et les Grues japonaises'
WHERE piece.id = 10033 AND piece.composer_id = 93 AND piece.title = 'Le Paon et les Grues japonaises' AND piece.title_en = 'Le Paon et les Grues japonaises'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 10902: La Course sur l'eau des grèbes → 영화 <Les Animaux amoureux> 사운드트랙 중 "La Course sur l'eau des grèbes"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'La Course sur l''eau des grèbes', 'la course sur l''eau des grèbes', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10902 AND piece.composer_id = 93 AND piece.title = 'La Course sur l''eau des grèbes' AND piece.title_en = 'La Course sur l''eau des grèbes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'la course sur l''eau des grèbes'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "La Course sur l''eau des grèbes"', piece.title_en = 'Les Animaux amoureux: La Course sur l''eau des grèbes'
WHERE piece.id = 10902 AND piece.composer_id = 93 AND piece.title = 'La Course sur l''eau des grèbes' AND piece.title_en = 'La Course sur l''eau des grèbes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 9671: Les Kangourous → 영화 <Les Animaux amoureux> 사운드트랙 중 "Les Kangourous"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Kangourous', 'les kangourous', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9671 AND piece.composer_id = 93 AND piece.title = 'Les Kangourous' AND piece.title_en = 'Les Kangourous'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les kangourous'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Les Kangourous"', piece.title_en = 'Les Animaux amoureux: Les Kangourous'
WHERE piece.id = 9671 AND piece.composer_id = 93 AND piece.title = 'Les Kangourous' AND piece.title_en = 'Les Kangourous'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 9684: Des insectes aux baleines → 영화 <Les Animaux amoureux> 사운드트랙 중 "Des insectes aux baleines"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Des insectes aux baleines', 'des insectes aux baleines', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9684 AND piece.composer_id = 93 AND piece.title = 'Des insectes aux baleines' AND piece.title_en = 'Des insectes aux baleines'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'des insectes aux baleines'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Des insectes aux baleines"', piece.title_en = 'Les Animaux amoureux: Des insectes aux baleines'
WHERE piece.id = 9684 AND piece.composer_id = 93 AND piece.title = 'Des insectes aux baleines' AND piece.title_en = 'Des insectes aux baleines'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 10340: Les Couples heureux → 영화 <Les Animaux amoureux> 사운드트랙 중 "Les Couples heureux"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Couples heureux', 'les couples heureux', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10340 AND piece.composer_id = 93 AND piece.title = 'Les Couples heureux' AND piece.title_en = 'Les Couples heureux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les couples heureux'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Les Couples heureux"', piece.title_en = 'Les Animaux amoureux: Les Couples heureux'
WHERE piece.id = 10340 AND piece.composer_id = 93 AND piece.title = 'Les Couples heureux' AND piece.title_en = 'Les Couples heureux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 8666: Les Orangs outans et les Petits Canards → 영화 <Les Animaux amoureux> 사운드트랙 중 "Les Orangs outans et les Petits Canards"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les Orangs outans et les Petits Canards', 'les orangs outans et les petits canards', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8666 AND piece.composer_id = 93 AND piece.title = 'Les Orangs outans et les Petits Canards' AND piece.title_en = 'Les Orangs outans et les Petits Canards'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les orangs outans et les petits canards'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Les Orangs outans et les Petits Canards"', piece.title_en = 'Les Animaux amoureux: Les Orangs outans et les Petits Canards'
WHERE piece.id = 8666 AND piece.composer_id = 93 AND piece.title = 'Les Orangs outans et les Petits Canards' AND piece.title_en = 'Les Orangs outans et les Petits Canards'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 11167: Des gazelles aux kangourous → 영화 <Les Animaux amoureux> 사운드트랙 중 "Des gazelles aux kangourous"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Des gazelles aux kangourous', 'des gazelles aux kangourous', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11167 AND piece.composer_id = 93 AND piece.title = 'Des gazelles aux kangourous' AND piece.title_en = 'Des gazelles aux kangourous'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'des gazelles aux kangourous'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Des gazelles aux kangourous"', piece.title_en = 'Les Animaux amoureux: Des gazelles aux kangourous'
WHERE piece.id = 11167 AND piece.composer_id = 93 AND piece.title = 'Des gazelles aux kangourous' AND piece.title_en = 'Des gazelles aux kangourous'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 8524: Le Retour des animaux → 영화 <Les Animaux amoureux> 사운드트랙 중 "Le Retour des animaux"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Le Retour des animaux', 'le retour des animaux', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8524 AND piece.composer_id = 93 AND piece.title = 'Le Retour des animaux' AND piece.title_en = 'Le Retour des animaux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'le retour des animaux'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Le Retour des animaux"', piece.title_en = 'Les Animaux amoureux: Le Retour des animaux'
WHERE piece.id = 8524 AND piece.composer_id = 93 AND piece.title = 'Le Retour des animaux' AND piece.title_en = 'Le Retour des animaux'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 8754: Les cygnes reviennent → 영화 <Les Animaux amoureux> 사운드트랙 중 "Les cygnes reviennent"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Les cygnes reviennent', 'les cygnes reviennent', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8754 AND piece.composer_id = 93 AND piece.title = 'Les cygnes reviennent' AND piece.title_en = 'Les cygnes reviennent'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'les cygnes reviennent'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Animaux amoureux> 사운드트랙 중 "Les cygnes reviennent"', piece.title_en = 'Les Animaux amoureux: Les cygnes reviennent'
WHERE piece.id = 8754 AND piece.composer_id = 93 AND piece.title = 'Les cygnes reviennent' AND piece.title_en = 'Les cygnes reviennent'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34468 AND part.linked_piece_id = piece.id);

-- 8928: Opening Titles → 영화 <Roving Mars> 사운드트랙 중 "Opening Titles"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Opening Titles', 'opening titles', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8928 AND piece.composer_id = 93 AND piece.title = 'Opening Titles' AND piece.title_en = 'Opening Titles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'opening titles'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Opening Titles"', piece.title_en = 'Roving Mars: Opening Titles'
WHERE piece.id = 8928 AND piece.composer_id = 93 AND piece.title = 'Opening Titles' AND piece.title_en = 'Opening Titles'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 8068: Robot Geologist → 영화 <Roving Mars> 사운드트랙 중 "Robot Geologist"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Robot Geologist', 'robot geologist', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8068 AND piece.composer_id = 93 AND piece.title = 'Robot Geologist' AND piece.title_en = 'Robot Geologist'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'robot geologist'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Robot Geologist"', piece.title_en = 'Roving Mars: Robot Geologist'
WHERE piece.id = 8068 AND piece.composer_id = 93 AND piece.title = 'Robot Geologist' AND piece.title_en = 'Robot Geologist'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 9231: Origami Spacekraft → 영화 <Roving Mars> 사운드트랙 중 "Origami Spacekraft"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Origami Spacekraft', 'origami spacekraft', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9231 AND piece.composer_id = 93 AND piece.title = 'Origami Spacekraft' AND piece.title_en = 'Origami Spacekraft'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'origami spacekraft'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Origami Spacekraft"', piece.title_en = 'Roving Mars: Origami Spacekraft'
WHERE piece.id = 9231 AND piece.composer_id = 93 AND piece.title = 'Origami Spacekraft' AND piece.title_en = 'Origami Spacekraft'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 9929: Spirit and Opportunity → 영화 <Roving Mars> 사운드트랙 중 "Spirit and Opportunity"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Spirit and Opportunity', 'spirit and opportunity', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9929 AND piece.composer_id = 93 AND piece.title = 'Spirit and Opportunity' AND piece.title_en = 'Spirit and Opportunity'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'spirit and opportunity'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Spirit and Opportunity"', piece.title_en = 'Roving Mars: Spirit and Opportunity'
WHERE piece.id = 9929 AND piece.composer_id = 93 AND piece.title = 'Spirit and Opportunity' AND piece.title_en = 'Spirit and Opportunity'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 9588: Eyes, Hands, Wheels → 영화 <Roving Mars> 사운드트랙 중 "Eyes, Hands, Wheels"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Eyes, Hands, Wheels', 'eyes, hands, wheels', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9588 AND piece.composer_id = 93 AND piece.title = 'Eyes, Hands, Wheels' AND piece.title_en = 'Eyes, Hands, Wheels'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'eyes, hands, wheels'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Eyes, Hands, Wheels"', piece.title_en = 'Roving Mars: Eyes, Hands, Wheels'
WHERE piece.id = 9588 AND piece.composer_id = 93 AND piece.title = 'Eyes, Hands, Wheels' AND piece.title_en = 'Eyes, Hands, Wheels'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 9261: So Much of Our Hopes → 영화 <Roving Mars> 사운드트랙 중 "So Much of Our Hopes"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'So Much of Our Hopes', 'so much of our hopes', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9261 AND piece.composer_id = 93 AND piece.title = 'So Much of Our Hopes' AND piece.title_en = 'So Much of Our Hopes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'so much of our hopes'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "So Much of Our Hopes"', piece.title_en = 'Roving Mars: So Much of Our Hopes'
WHERE piece.id = 9261 AND piece.composer_id = 93 AND piece.title = 'So Much of Our Hopes' AND piece.title_en = 'So Much of Our Hopes'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 7837: 7 Months After Launch → 영화 <Roving Mars> 사운드트랙 중 "7 Months After Launch"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', '7 Months After Launch', '7 months after launch', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7837 AND piece.composer_id = 93 AND piece.title = '7 Months After Launch' AND piece.title_en = '7 Months After Launch'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = '7 months after launch'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "7 Months After Launch"', piece.title_en = 'Roving Mars: 7 Months After Launch'
WHERE piece.id = 7837 AND piece.composer_id = 93 AND piece.title = '7 Months After Launch' AND piece.title_en = '7 Months After Launch'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 10360: Unfolding → 영화 <Roving Mars> 사운드트랙 중 "Unfolding"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Unfolding', 'unfolding', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10360 AND piece.composer_id = 93 AND piece.title = 'Unfolding' AND piece.title_en = 'Unfolding'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'unfolding'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Unfolding"', piece.title_en = 'Roving Mars: Unfolding'
WHERE piece.id = 10360 AND piece.composer_id = 93 AND piece.title = 'Unfolding' AND piece.title_en = 'Unfolding'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 8794: Sediments → 영화 <Roving Mars> 사운드트랙 중 "Sediments"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sediments', 'sediments', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8794 AND piece.composer_id = 93 AND piece.title = 'Sediments' AND piece.title_en = 'Sediments'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sediments'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Sediments"', piece.title_en = 'Roving Mars: Sediments'
WHERE piece.id = 8794 AND piece.composer_id = 93 AND piece.title = 'Sediments' AND piece.title_en = 'Sediments'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 9933: Landing → 영화 <Roving Mars> 사운드트랙 중 "Landing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Landing', 'landing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9933 AND piece.composer_id = 93 AND piece.title = 'Landing' AND piece.title_en = 'Landing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'landing'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Landing"', piece.title_en = 'Roving Mars: Landing'
WHERE piece.id = 9933 AND piece.composer_id = 93 AND piece.title = 'Landing' AND piece.title_en = 'Landing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 7870: Opportunity vs. Spirit → 영화 <Roving Mars> 사운드트랙 중 "Opportunity vs. Spirit"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Opportunity vs. Spirit', 'opportunity vs. spirit', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7870 AND piece.composer_id = 93 AND piece.title = 'Opportunity vs. Spirit' AND piece.title_en = 'Opportunity vs. Spirit'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'opportunity vs. spirit'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Opportunity vs. Spirit"', piece.title_en = 'Roving Mars: Opportunity vs. Spirit'
WHERE piece.id = 7870 AND piece.composer_id = 93 AND piece.title = 'Opportunity vs. Spirit' AND piece.title_en = 'Opportunity vs. Spirit'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 10762: Floating in Space → 영화 <Roving Mars> 사운드트랙 중 "Floating in Space"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Floating in Space', 'floating in space', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10762 AND piece.composer_id = 93 AND piece.title = 'Floating in Space' AND piece.title_en = 'Floating in Space'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'floating in space'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Floating in Space"', piece.title_en = 'Roving Mars: Floating in Space'
WHERE piece.id = 10762 AND piece.composer_id = 93 AND piece.title = 'Floating in Space' AND piece.title_en = 'Floating in Space'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 8727: Life Itself → 영화 <Roving Mars> 사운드트랙 중 "Life Itself"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Life Itself', 'life itself', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8727 AND piece.composer_id = 93 AND piece.title = 'Life Itself' AND piece.title_en = 'Life Itself'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'life itself'
);
UPDATE pieces piece
SET piece.title = '영화 <Roving Mars> 사운드트랙 중 "Life Itself"', piece.title_en = 'Roving Mars: Life Itself'
WHERE piece.id = 8727 AND piece.composer_id = 93 AND piece.title = 'Life Itself' AND piece.title_en = 'Life Itself'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34469 AND part.linked_piece_id = piece.id);

-- 9087: Cassandra’s Dream → 영화 <카산드라 드림> 사운드트랙 중 "Cassandra’s Dream"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Cassandra’s Dream', 'cassandra’s dream', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9087 AND piece.composer_id = 93 AND piece.title = 'Cassandra’s Dream' AND piece.title_en = 'Cassandra’s Dream'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'cassandra’s dream'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Cassandra’s Dream"', piece.title_en = 'Cassandra’s Dream: Cassandra’s Dream'
WHERE piece.id = 9087 AND piece.composer_id = 93 AND piece.title = 'Cassandra’s Dream' AND piece.title_en = 'Cassandra’s Dream'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 10133: Buying the Boat → 영화 <카산드라 드림> 사운드트랙 중 "Buying the Boat"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Buying the Boat', 'buying the boat', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10133 AND piece.composer_id = 93 AND piece.title = 'Buying the Boat' AND piece.title_en = 'Buying the Boat'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'buying the boat'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Buying the Boat"', piece.title_en = 'Cassandra’s Dream: Buying the Boat'
WHERE piece.id = 10133 AND piece.composer_id = 93 AND piece.title = 'Buying the Boat' AND piece.title_en = 'Buying the Boat'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 10774: Sailing → 영화 <카산드라 드림> 사운드트랙 중 "Sailing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Sailing', 'sailing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10774 AND piece.composer_id = 93 AND piece.title = 'Sailing' AND piece.title_en = 'Sailing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'sailing'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Sailing"', piece.title_en = 'Cassandra’s Dream: Sailing'
WHERE piece.id = 10774 AND piece.composer_id = 93 AND piece.title = 'Sailing' AND piece.title_en = 'Sailing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 9839: The Cockney Brothers → 영화 <카산드라 드림> 사운드트랙 중 "The Cockney Brothers"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Cockney Brothers', 'the cockney brothers', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9839 AND piece.composer_id = 93 AND piece.title = 'The Cockney Brothers' AND piece.title_en = 'The Cockney Brothers'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the cockney brothers'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "The Cockney Brothers"', piece.title_en = 'Cassandra’s Dream: The Cockney Brothers'
WHERE piece.id = 9839 AND piece.composer_id = 93 AND piece.title = 'The Cockney Brothers' AND piece.title_en = 'The Cockney Brothers'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 32800: A Drive in the Country → 영화 <카산드라 드림> 사운드트랙 중 "A Drive in the Country"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'A Drive in the Country', 'a drive in the country', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32800 AND piece.composer_id = 93 AND piece.title = 'A Drive in the Country' AND piece.title_en = 'A Drive in the Country'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'a drive in the country'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "A Drive in the Country"', piece.title_en = 'Cassandra’s Dream: A Drive in the Country'
WHERE piece.id = 32800 AND piece.composer_id = 93 AND piece.title = 'A Drive in the Country' AND piece.title_en = 'A Drive in the Country'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 10429: Angela → 영화 <카산드라 드림> 사운드트랙 중 "Angela"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Angela', 'angela', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10429 AND piece.composer_id = 93 AND piece.title = 'Angela' AND piece.title_en = 'Angela'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'angela'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Angela"', piece.title_en = 'Cassandra’s Dream: Angela'
WHERE piece.id = 10429 AND piece.composer_id = 93 AND piece.title = 'Angela' AND piece.title_en = 'Angela'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 8941: Howard’s Request / In the Apt. → 영화 <카산드라 드림> 사운드트랙 중 "Howard’s Request / In the Apt."
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Howard’s Request / In the Apt.', 'howard’s request / in the apt.', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8941 AND piece.composer_id = 93 AND piece.title = 'Howard’s Request / In the Apt.' AND piece.title_en = 'Howard’s Request / In the Apt.'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'howard’s request / in the apt.'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Howard’s Request / In the Apt."', piece.title_en = 'Cassandra’s Dream: Howard’s Request / In the Apt.'
WHERE piece.id = 8941 AND piece.composer_id = 93 AND piece.title = 'Howard’s Request / In the Apt.' AND piece.title_en = 'Howard’s Request / In the Apt.'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 11017: The Pursuit & Murder in the Park → 영화 <카산드라 드림> 사운드트랙 중 "The Pursuit & Murder in the Park"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Pursuit & Murder in the Park', 'the pursuit & murder in the park', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11017 AND piece.composer_id = 93 AND piece.title = 'The Pursuit & Murder in the Park' AND piece.title_en = 'The Pursuit & Murder in the Park'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the pursuit & murder in the park'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "The Pursuit & Murder in the Park"', piece.title_en = 'Cassandra’s Dream: The Pursuit & Murder in the Park'
WHERE piece.id = 11017 AND piece.composer_id = 93 AND piece.title = 'The Pursuit & Murder in the Park' AND piece.title_en = 'The Pursuit & Murder in the Park'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 32821: Suspicion → 영화 <카산드라 드림> 사운드트랙 중 "Suspicion"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Suspicion', 'suspicion', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32821 AND piece.composer_id = 93 AND piece.title = 'Suspicion' AND piece.title_en = 'Suspicion'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'suspicion'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Suspicion"', piece.title_en = 'Cassandra’s Dream: Suspicion'
WHERE piece.id = 32821 AND piece.composer_id = 93 AND piece.title = 'Suspicion' AND piece.title_en = 'Suspicion'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 11202: The Plot Unravels → 영화 <카산드라 드림> 사운드트랙 중 "The Plot Unravels"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Plot Unravels', 'the plot unravels', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11202 AND piece.composer_id = 93 AND piece.title = 'The Plot Unravels' AND piece.title_en = 'The Plot Unravels'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the plot unravels'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "The Plot Unravels"', piece.title_en = 'Cassandra’s Dream: The Plot Unravels'
WHERE piece.id = 11202 AND piece.composer_id = 93 AND piece.title = 'The Plot Unravels' AND piece.title_en = 'The Plot Unravels'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 7975: Death on the Boat → 영화 <카산드라 드림> 사운드트랙 중 "Death on the Boat"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Death on the Boat', 'death on the boat', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7975 AND piece.composer_id = 93 AND piece.title = 'Death on the Boat' AND piece.title_en = 'Death on the Boat'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'death on the boat'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Death on the Boat"', piece.title_en = 'Cassandra’s Dream: Death on the Boat'
WHERE piece.id = 7975 AND piece.composer_id = 93 AND piece.title = 'Death on the Boat' AND piece.title_en = 'Death on the Boat'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 9938: Cassandra’s Dream Finale → 영화 <카산드라 드림> 사운드트랙 중 "Cassandra’s Dream Finale"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Cassandra’s Dream Finale', 'cassandra’s dream finale', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9938 AND piece.composer_id = 93 AND piece.title = 'Cassandra’s Dream Finale' AND piece.title_en = 'Cassandra’s Dream Finale'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'cassandra’s dream finale'
);
UPDATE pieces piece
SET piece.title = '영화 <카산드라 드림> 사운드트랙 중 "Cassandra’s Dream Finale"', piece.title_en = 'Cassandra’s Dream: Cassandra’s Dream Finale'
WHERE piece.id = 9938 AND piece.composer_id = 93 AND piece.title = 'Cassandra’s Dream Finale' AND piece.title_en = 'Cassandra’s Dream Finale'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34470 AND part.linked_piece_id = piece.id);

-- 32831: The Kiss → 영화 <Undertow> 사운드트랙 중 "The Kiss"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Kiss', 'the kiss', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32831 AND piece.composer_id = 93 AND piece.title = 'The Kiss' AND piece.title_en = 'The Kiss'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the kiss'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "The Kiss"', piece.title_en = 'Undertow: The Kiss'
WHERE piece.id = 32831 AND piece.composer_id = 93 AND piece.title = 'The Kiss' AND piece.title_en = 'The Kiss'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 11284: Car Ride → 영화 <Undertow> 사운드트랙 중 "Car Ride"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Car Ride', 'car ride', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11284 AND piece.composer_id = 93 AND piece.title = 'Car Ride' AND piece.title_en = 'Car Ride'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'car ride'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Car Ride"', piece.title_en = 'Undertow: Car Ride'
WHERE piece.id = 11284 AND piece.composer_id = 93 AND piece.title = 'Car Ride' AND piece.title_en = 'Car Ride'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 32828: 영화음악 <The Family> → 영화 <Undertow> 사운드트랙 중 "The Family"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'ko', 'alias', '영화음악 <The Family>', '영화음악 <the family>', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32828 AND piece.composer_id = 93 AND piece.title = '영화음악 <The Family>' AND piece.title_en = 'The Family'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'ko' AND alias.alias_kind = 'alias' AND alias.normalized_value = '영화음악 <the family>'
);
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Family', 'the family', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32828 AND piece.composer_id = 93 AND piece.title = '영화음악 <The Family>' AND piece.title_en = 'The Family'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the family'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "The Family"', piece.title_en = 'Undertow: The Family'
WHERE piece.id = 32828 AND piece.composer_id = 93 AND piece.title = '영화음악 <The Family>' AND piece.title_en = 'The Family'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 9424: Chris and the Model Airplane → 영화 <Undertow> 사운드트랙 중 "Chris and the Model Airplane"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Chris and the Model Airplane', 'chris and the model airplane', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9424 AND piece.composer_id = 93 AND piece.title = 'Chris and the Model Airplane' AND piece.title_en = 'Chris and the Model Airplane'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'chris and the model airplane'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Chris and the Model Airplane"', piece.title_en = 'Undertow: Chris and the Model Airplane'
WHERE piece.id = 9424 AND piece.composer_id = 93 AND piece.title = 'Chris and the Model Airplane' AND piece.title_en = 'Chris and the Model Airplane'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 32825: The Argument → 영화 <Undertow> 사운드트랙 중 "The Argument"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Argument', 'the argument', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 32825 AND piece.composer_id = 93 AND piece.title = 'The Argument' AND piece.title_en = 'The Argument'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the argument'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "The Argument"', piece.title_en = 'Undertow: The Argument'
WHERE piece.id = 32825 AND piece.composer_id = 93 AND piece.title = 'The Argument' AND piece.title_en = 'The Argument'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 8124: Deel’s Song → 영화 <Undertow> 사운드트랙 중 "Deel’s Song"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Deel’s Song', 'deel’s song', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8124 AND piece.composer_id = 93 AND piece.title = 'Deel’s Song' AND piece.title_en = 'Deel’s Song'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'deel’s song'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Deel’s Song"', piece.title_en = 'Undertow: Deel’s Song'
WHERE piece.id = 8124 AND piece.composer_id = 93 AND piece.title = 'Deel’s Song' AND piece.title_en = 'Deel’s Song'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 10037: Golden Coins → 영화 <Undertow> 사운드트랙 중 "Golden Coins"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Golden Coins', 'golden coins', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10037 AND piece.composer_id = 93 AND piece.title = 'Golden Coins' AND piece.title_en = 'Golden Coins'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'golden coins'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Golden Coins"', piece.title_en = 'Undertow: Golden Coins'
WHERE piece.id = 10037 AND piece.composer_id = 93 AND piece.title = 'Golden Coins' AND piece.title_en = 'Golden Coins'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 8873: Running Away → 영화 <Undertow> 사운드트랙 중 "Running Away"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Running Away', 'running away', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8873 AND piece.composer_id = 93 AND piece.title = 'Running Away' AND piece.title_en = 'Running Away'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'running away'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Running Away"', piece.title_en = 'Undertow: Running Away'
WHERE piece.id = 8873 AND piece.composer_id = 93 AND piece.title = 'Running Away' AND piece.title_en = 'Running Away'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 9456: Through the Woods → 영화 <Undertow> 사운드트랙 중 "Through the Woods"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Through the Woods', 'through the woods', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9456 AND piece.composer_id = 93 AND piece.title = 'Through the Woods' AND piece.title_en = 'Through the Woods'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'through the woods'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Through the Woods"', piece.title_en = 'Undertow: Through the Woods'
WHERE piece.id = 9456 AND piece.composer_id = 93 AND piece.title = 'Through the Woods' AND piece.title_en = 'Through the Woods'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 9379: Backwoods Couple → 영화 <Undertow> 사운드트랙 중 "Backwoods Couple"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Backwoods Couple', 'backwoods couple', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9379 AND piece.composer_id = 93 AND piece.title = 'Backwoods Couple' AND piece.title_en = 'Backwoods Couple'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'backwoods couple'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Backwoods Couple"', piece.title_en = 'Undertow: Backwoods Couple'
WHERE piece.id = 9379 AND piece.composer_id = 93 AND piece.title = 'Backwoods Couple' AND piece.title_en = 'Backwoods Couple'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 10587: Shipyard → 영화 <Undertow> 사운드트랙 중 "Shipyard"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Shipyard', 'shipyard', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10587 AND piece.composer_id = 93 AND piece.title = 'Shipyard' AND piece.title_en = 'Shipyard'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'shipyard'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Shipyard"', piece.title_en = 'Undertow: Shipyard'
WHERE piece.id = 10587 AND piece.composer_id = 93 AND piece.title = 'Shipyard' AND piece.title_en = 'Shipyard'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 8449: Junkyard → 영화 <Undertow> 사운드트랙 중 "Junkyard"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Junkyard', 'junkyard', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8449 AND piece.composer_id = 93 AND piece.title = 'Junkyard' AND piece.title_en = 'Junkyard'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'junkyard'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Junkyard"', piece.title_en = 'Undertow: Junkyard'
WHERE piece.id = 8449 AND piece.composer_id = 93 AND piece.title = 'Junkyard' AND piece.title_en = 'Junkyard'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 11058: Abandoned Factory → 영화 <Undertow> 사운드트랙 중 "Abandoned Factory"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Abandoned Factory', 'abandoned factory', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 11058 AND piece.composer_id = 93 AND piece.title = 'Abandoned Factory' AND piece.title_en = 'Abandoned Factory'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'abandoned factory'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "Abandoned Factory"', piece.title_en = 'Undertow: Abandoned Factory'
WHERE piece.id = 11058 AND piece.composer_id = 93 AND piece.title = 'Abandoned Factory' AND piece.title_en = 'Abandoned Factory'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 10328: The Ending → 영화 <Undertow> 사운드트랙 중 "The Ending"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Ending', 'the ending', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10328 AND piece.composer_id = 93 AND piece.title = 'The Ending' AND piece.title_en = 'The Ending'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the ending'
);
UPDATE pieces piece
SET piece.title = '영화 <Undertow> 사운드트랙 중 "The Ending"', piece.title_en = 'Undertow: The Ending'
WHERE piece.id = 10328 AND piece.composer_id = 93 AND piece.title = 'The Ending' AND piece.title_en = 'The Ending'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34471 AND part.linked_piece_id = piece.id);

-- 10271: Étoile Polaire → 영화 <North Star> 사운드트랙 중 "Étoile Polaire"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Étoile Polaire', 'étoile polaire', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10271 AND piece.composer_id = 93 AND piece.title = 'Étoile Polaire' AND piece.title_en = 'Étoile Polaire'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'étoile polaire'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Étoile Polaire"', piece.title_en = 'North Star: Étoile Polaire'
WHERE piece.id = 10271 AND piece.composer_id = 93 AND piece.title = 'Étoile Polaire' AND piece.title_en = 'Étoile Polaire'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 10936: Victor's Lament → 영화 <North Star> 사운드트랙 중 "Victor's Lament"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Victor''s Lament', 'victor''s lament', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10936 AND piece.composer_id = 93 AND piece.title = 'Victor''s Lament' AND piece.title_en = 'Victor''s Lament'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'victor''s lament'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Victor''s Lament"', piece.title_en = 'North Star: Victor''s Lament'
WHERE piece.id = 10936 AND piece.composer_id = 93 AND piece.title = 'Victor''s Lament' AND piece.title_en = 'Victor''s Lament'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 10389: River Run → 영화 <North Star> 사운드트랙 중 "River Run"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'River Run', 'river run', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10389 AND piece.composer_id = 93 AND piece.title = 'River Run' AND piece.title_en = 'River Run'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'river run'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "River Run"', piece.title_en = 'North Star: River Run'
WHERE piece.id = 10389 AND piece.composer_id = 93 AND piece.title = 'River Run' AND piece.title_en = 'River Run'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 9971: Mon Père, Mon Père → 영화 <North Star> 사운드트랙 중 "Mon Père, Mon Père"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Mon Père, Mon Père', 'mon père, mon père', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9971 AND piece.composer_id = 93 AND piece.title = 'Mon Père, Mon Père' AND piece.title_en = 'Mon Père, Mon Père'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'mon père, mon père'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Mon Père, Mon Père"', piece.title_en = 'North Star: Mon Père, Mon Père'
WHERE piece.id = 9971 AND piece.composer_id = 93 AND piece.title = 'Mon Père, Mon Père' AND piece.title_en = 'Mon Père, Mon Père'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 10763: Are Years What? (For Marianne Moore) → 영화 <North Star> 사운드트랙 중 "Are Years What? (For Marianne Moore)"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Are Years What? (For Marianne Moore)', 'are years what? (for marianne moore)', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10763 AND piece.composer_id = 93 AND piece.title = 'Are Years What? (For Marianne Moore)' AND piece.title_en = 'Are Years What? (For Marianne Moore)'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'are years what? (for marianne moore)'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Are Years What? (For Marianne Moore)"', piece.title_en = 'North Star: Are Years What? (For Marianne Moore)'
WHERE piece.id = 10763 AND piece.composer_id = 93 AND piece.title = 'Are Years What? (For Marianne Moore)' AND piece.title_en = 'Are Years What? (For Marianne Moore)'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 8867: Lady Day → 영화 <North Star> 사운드트랙 중 "Lady Day"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Lady Day', 'lady day', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8867 AND piece.composer_id = 93 AND piece.title = 'Lady Day' AND piece.title_en = 'Lady Day'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'lady day'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Lady Day"', piece.title_en = 'North Star: Lady Day'
WHERE piece.id = 8867 AND piece.composer_id = 93 AND piece.title = 'Lady Day' AND piece.title_en = 'Lady Day'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 7793: Ange des Orages → 영화 <North Star> 사운드트랙 중 "Ange des Orages"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ange des Orages', 'ange des orages', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7793 AND piece.composer_id = 93 AND piece.title = 'Ange des Orages' AND piece.title_en = 'Ange des Orages'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ange des orages'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Ange des Orages"', piece.title_en = 'North Star: Ange des Orages'
WHERE piece.id = 7793 AND piece.composer_id = 93 AND piece.title = 'Ange des Orages' AND piece.title_en = 'Ange des Orages'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 8606: Ave → 영화 <North Star> 사운드트랙 중 "Ave"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ave', 'ave', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8606 AND piece.composer_id = 93 AND piece.title = 'Ave' AND piece.title_en = 'Ave'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ave'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Ave"', piece.title_en = 'North Star: Ave'
WHERE piece.id = 8606 AND piece.composer_id = 93 AND piece.title = 'Ave' AND piece.title_en = 'Ave'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 10411: Ik-Ook → 영화 <North Star> 사운드트랙 중 "Ik-Ook"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Ik-Ook', 'ik-ook', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10411 AND piece.composer_id = 93 AND piece.title = 'Ik-Ook' AND piece.title_en = 'Ik-Ook'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'ik-ook'
);
UPDATE pieces piece
SET piece.title = '영화 <North Star> 사운드트랙 중 "Ik-Ook"', piece.title_en = 'North Star: Ik-Ook'
WHERE piece.id = 10411 AND piece.composer_id = 93 AND piece.title = 'Ik-Ook' AND piece.title_en = 'Ik-Ook'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34472 AND part.linked_piece_id = piece.id);

-- 9056: Facades → 영화 <Les Regrets> 사운드트랙 중 "Facades"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Facades', 'facades', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9056 AND piece.composer_id = 93 AND piece.title = 'Facades' AND piece.title_en = 'Facades'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'facades'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "Facades"', piece.title_en = 'Les Regrets: Facades'
WHERE piece.id = 9056 AND piece.composer_id = 93 AND piece.title = 'Facades' AND piece.title_en = 'Facades'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 10885: Love Divided By → 영화 <Les Regrets> 사운드트랙 중 "Love Divided By"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Love Divided By', 'love divided by', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10885 AND piece.composer_id = 93 AND piece.title = 'Love Divided By' AND piece.title_en = 'Love Divided By'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'love divided by'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "Love Divided By"', piece.title_en = 'Les Regrets: Love Divided By'
WHERE piece.id = 10885 AND piece.composer_id = 93 AND piece.title = 'Love Divided By' AND piece.title_en = 'Love Divided By'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 9785: In the Upper Room, Pt. 1 → 영화 <Les Regrets> 사운드트랙 중 "In the Upper Room, Pt. 1"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'In the Upper Room, Pt. 1', 'in the upper room, pt. 1', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9785 AND piece.composer_id = 93 AND piece.title = 'In the Upper Room, Pt. 1' AND piece.title_en = 'In the Upper Room, Pt. 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'in the upper room, pt. 1'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "In the Upper Room, Pt. 1"', piece.title_en = 'Les Regrets: In the Upper Room, Pt. 1'
WHERE piece.id = 9785 AND piece.composer_id = 93 AND piece.title = 'In the Upper Room, Pt. 1' AND piece.title_en = 'In the Upper Room, Pt. 1'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 10257: Closing → 영화 <Les Regrets> 사운드트랙 중 "Closing"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Closing', 'closing', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10257 AND piece.composer_id = 93 AND piece.title = 'Closing' AND piece.title_en = 'Closing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'closing'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "Closing"', piece.title_en = 'Les Regrets: Closing'
WHERE piece.id = 10257 AND piece.composer_id = 93 AND piece.title = 'Closing' AND piece.title_en = 'Closing'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 9092: In the Upper Room, Pt. 2 → 영화 <Les Regrets> 사운드트랙 중 "In the Upper Room, Pt. 2"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'In the Upper Room, Pt. 2', 'in the upper room, pt. 2', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9092 AND piece.composer_id = 93 AND piece.title = 'In the Upper Room, Pt. 2' AND piece.title_en = 'In the Upper Room, Pt. 2'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'in the upper room, pt. 2'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "In the Upper Room, Pt. 2"', piece.title_en = 'Les Regrets: In the Upper Room, Pt. 2'
WHERE piece.id = 9092 AND piece.composer_id = 93 AND piece.title = 'In the Upper Room, Pt. 2' AND piece.title_en = 'In the Upper Room, Pt. 2'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 10091: In the Upper Room, Pt. 3 → 영화 <Les Regrets> 사운드트랙 중 "In the Upper Room, Pt. 3"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'In the Upper Room, Pt. 3', 'in the upper room, pt. 3', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10091 AND piece.composer_id = 93 AND piece.title = 'In the Upper Room, Pt. 3' AND piece.title_en = 'In the Upper Room, Pt. 3'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'in the upper room, pt. 3'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "In the Upper Room, Pt. 3"', piece.title_en = 'Les Regrets: In the Upper Room, Pt. 3'
WHERE piece.id = 10091 AND piece.composer_id = 93 AND piece.title = 'In the Upper Room, Pt. 3' AND piece.title_en = 'In the Upper Room, Pt. 3'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 9433: Floe 87 → 영화 <Les Regrets> 사운드트랙 중 "Floe 87"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Floe 87', 'floe 87', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9433 AND piece.composer_id = 93 AND piece.title = 'Floe 87' AND piece.title_en = 'Floe 87'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'floe 87'
);
UPDATE pieces piece
SET piece.title = '영화 <Les Regrets> 사운드트랙 중 "Floe 87"', piece.title_en = 'Les Regrets: Floe 87'
WHERE piece.id = 9433 AND piece.composer_id = 93 AND piece.title = 'Floe 87' AND piece.title_en = 'Floe 87'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34473 AND part.linked_piece_id = piece.id);

-- 10877: Daniel's Flashback → 영화 <캔디맨 2> 사운드트랙 중 "Daniel's Flashback"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Daniel''s Flashback', 'daniel''s flashback', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10877 AND piece.composer_id = 93 AND piece.title = 'Daniel''s Flashback' AND piece.title_en = 'Daniel''s Flashback'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'daniel''s flashback'
);
UPDATE pieces piece
SET piece.title = '영화 <캔디맨 2> 사운드트랙 중 "Daniel''s Flashback"', piece.title_en = 'Candyman: Daniel''s Flashback'
WHERE piece.id = 10877 AND piece.composer_id = 93 AND piece.title = 'Daniel''s Flashback' AND piece.title_en = 'Daniel''s Flashback'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id);

-- 10535: The Slave Quarters → 영화 <캔디맨 2> 사운드트랙 중 "The Slave Quarters"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Slave Quarters', 'the slave quarters', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 10535 AND piece.composer_id = 93 AND piece.title = 'The Slave Quarters' AND piece.title_en = 'The Slave Quarters'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the slave quarters'
);
UPDATE pieces piece
SET piece.title = '영화 <캔디맨 2> 사운드트랙 중 "The Slave Quarters"', piece.title_en = 'Candyman: The Slave Quarters'
WHERE piece.id = 10535 AND piece.composer_id = 93 AND piece.title = 'The Slave Quarters' AND piece.title_en = 'The Slave Quarters'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id);

-- 9158: Annie's Theme → 영화 <캔디맨 2> 사운드트랙 중 "Annie's Theme"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Annie''s Theme', 'annie''s theme', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 9158 AND piece.composer_id = 93 AND piece.title = 'Annie''s Theme' AND piece.title_en = 'Annie''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'annie''s theme'
);
UPDATE pieces piece
SET piece.title = '영화 <캔디맨 2> 사운드트랙 중 "Annie''s Theme"', piece.title_en = 'Candyman: Annie''s Theme'
WHERE piece.id = 9158 AND piece.composer_id = 93 AND piece.title = 'Annie''s Theme' AND piece.title_en = 'Annie''s Theme'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id);

-- 8995: All Falls Apart → 영화 <캔디맨 2> 사운드트랙 중 "All Falls Apart"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'All Falls Apart', 'all falls apart', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8995 AND piece.composer_id = 93 AND piece.title = 'All Falls Apart' AND piece.title_en = 'All Falls Apart'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'all falls apart'
);
UPDATE pieces piece
SET piece.title = '영화 <캔디맨 2> 사운드트랙 중 "All Falls Apart"', piece.title_en = 'Candyman: All Falls Apart'
WHERE piece.id = 8995 AND piece.composer_id = 93 AND piece.title = 'All Falls Apart' AND piece.title_en = 'All Falls Apart'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id);

-- 8173: The Demise of Candyman → 영화 <캔디맨 2> 사운드트랙 중 "The Demise of Candyman"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'The Demise of Candyman', 'the demise of candyman', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 8173 AND piece.composer_id = 93 AND piece.title = 'The Demise of Candyman' AND piece.title_en = 'The Demise of Candyman'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'the demise of candyman'
);
UPDATE pieces piece
SET piece.title = '영화 <캔디맨 2> 사운드트랙 중 "The Demise of Candyman"', piece.title_en = 'Candyman: The Demise of Candyman'
WHERE piece.id = 8173 AND piece.composer_id = 93 AND piece.title = 'The Demise of Candyman' AND piece.title_en = 'The Demise of Candyman'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id);

-- 7874: Reverend's Walk → 영화 <캔디맨 2> 사운드트랙 중 "Reverend's Walk"
INSERT INTO piece_aliases (piece_id, locale, alias_kind, alias_value, normalized_value, is_preferred, origin, editor_locked)
SELECT piece.id, 'und', 'alias', 'Reverend''s Walk', 'reverend''s walk', 0, 'manual', 1
FROM pieces piece
WHERE piece.id = 7874 AND piece.composer_id = 93 AND piece.title = 'Reverend''s Walk' AND piece.title_en = 'Reverend''s Walk'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id)
AND NOT EXISTS (
    SELECT 1 FROM piece_aliases alias
    WHERE alias.piece_id = piece.id AND alias.locale = 'und' AND alias.alias_kind = 'alias' AND alias.normalized_value = 'reverend''s walk'
);
UPDATE pieces piece
SET piece.title = '영화 <캔디맨 2> 사운드트랙 중 "Reverend''s Walk"', piece.title_en = 'Candyman: Reverend''s Walk'
WHERE piece.id = 7874 AND piece.composer_id = 93 AND piece.title = 'Reverend''s Walk' AND piece.title_en = 'Reverend''s Walk'
  AND EXISTS (SELECT 1 FROM piece_parts part WHERE part.piece_id = 34474 AND part.linked_piece_id = piece.id);
