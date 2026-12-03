-- #111 사운드트랙 음반의 겹친 큐를 잇는다(12/3 후속 ②).
-- 새 음반에 이름만 들어간 트랙 중 같은 MusicBrainz 작품이 작곡가 목록 맨 위에 따로 보이던 곡을 그 트랙 part 에 잇는다.
-- 이으면 목록 맨 위에서 빠지고 음반을 펼치면 보인다. part 링크가 비어 있고, 그 작품을 아무 part 도 가리키지 않을 때만.
-- 갈래·형식 등 작품의 다른 칸은 건드리지 않는다. 근거: seed_pipeline/curation/soundtrack-followups-2026-12-03/README.md

-- 영화 <가타카> 사운드트랙 · 「Impromptu for 12 Fingers (From Schubert's "Impromptu in G-flat major, Op. 90 No. 3")」 ← 16550 「즉흥곡 3번 G♭장조 "s"」: 같은 MB 작품, 갈래 piano 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 16550 AND linked.composer_id = 280)
WHERE part.id = 62663 AND part.piece_id = 34443 AND album.composer_id = 280
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 16550) taken);

-- 영화 <리버틴> 사운드트랙 · 「Impromptu on an English Court」 ← 19152 「Impromptu on an English Court」: 같은 MB 작품, 갈래 piano 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 19152 AND linked.composer_id = 280)
WHERE part.id = 62678 AND part.piece_id = 34444 AND album.composer_id = 280
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 19152) taken);

-- 영화 <The Cold Room> 사운드트랙 · 「Macabre Piano」 ← 18661 「The Piano from Hell」: 같은 MB 작품, 갈래 piano 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 18661 AND linked.composer_id = 280)
WHERE part.id = 62703 AND part.piece_id = 34445 AND album.composer_id = 280
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 18661) taken);

-- 영화 <차례로 익사시키기> 사운드트랙 · 「Fish Beach」 ← 19753 「가곡 <Fish Beach>」: 같은 MB 작품, 갈래 vocal 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 19753 AND linked.composer_id = 280)
WHERE part.id = 62717 AND part.piece_id = 34446 AND album.composer_id = 280
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 19753) taken);

-- 영화 <König der letzten Tage> 사운드트랙 · 「Engele - Melodie」 ← 16313 「Engele - Melodie」: 같은 MB 작품, 갈래 vocal 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 16313 AND linked.composer_id = 290)
WHERE part.id = 62796 AND part.piece_id = 34453 AND album.composer_id = 290
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 16313) taken);

-- 영화 <König der letzten Tage> 사운드트랙 · 「Agnus Dei - Clarissas Thema」 ← 17742 「Agnus Dei - Clarissas Thema」: 같은 MB 작품, 갈래 vocal 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 17742 AND linked.composer_id = 290)
WHERE part.id = 62801 AND part.piece_id = 34453 AND album.composer_id = 290
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 17742) taken);

-- 영화 <Fantôme avec chauffeur> 사운드트랙 · 「Valse des Fantômes」 ← 17564 「Valse des Fantômes」: 같은 MB 작품, 갈래 piano 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 17564 AND linked.composer_id = 290)
WHERE part.id = 62821 AND part.piece_id = 34454 AND album.composer_id = 290
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 17564) taken);

-- 영화 <From a Far Country> 사운드트랙 · 「Piano Solo」 ← 19556 「Piano Solo」: 같은 MB 작품, 갈래 piano 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 19556 AND linked.composer_id = 290)
WHERE part.id = 62850 AND part.piece_id = 34457 AND album.composer_id = 290
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 19556) taken);

-- 영화 <From a Far Country> 사운드트랙 · 「Oboe Solo」 ← 18118 「Oboe Solo」: 같은 MB 작품, 갈래 chamber 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 18118 AND linked.composer_id = 290)
WHERE part.id = 62853 AND part.piece_id = 34457 AND album.composer_id = 290
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 18118) taken);

-- 영화 <From a Far Country> 사운드트랙 · 「Theme for Oboe and Orchestra」 ← 18185 「Theme for Oboe and Orchestra」: 같은 MB 작품, 갈래 concerto 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 18185 AND linked.composer_id = 290)
WHERE part.id = 62855 AND part.piece_id = 34457 AND album.composer_id = 290
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 18185) taken);

-- 영화 <Undertow> 사운드트랙 · 「The Family」 ← 32828 「영화음악 <The Family>」: 같은 MB 작품, 갈래 screen 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 32828 AND linked.composer_id = 93)
WHERE part.id = 63104 AND part.piece_id = 34471 AND album.composer_id = 93
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 32828) taken);

-- 영화 <Undertow> 사운드트랙 · 「Deel’s Song」 ← 8124 「Deel’s Song」: 같은 MB 작품, 갈래 vocal 그대로
UPDATE piece_parts part
JOIN pieces album ON album.id = part.piece_id
SET part.linked_piece_id = (SELECT linked.id FROM pieces linked WHERE linked.id = 8124 AND linked.composer_id = 93)
WHERE part.id = 63107 AND part.piece_id = 34471 AND album.composer_id = 93
  AND part.linked_piece_id IS NULL
  AND NOT EXISTS (SELECT 1 FROM (SELECT other.linked_piece_id FROM piece_parts other WHERE other.linked_piece_id = 8124) taken);
