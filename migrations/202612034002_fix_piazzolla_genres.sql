-- 생성: seed_pipeline/curation/genre-fixes-2026-12-03/decide.py (손으로 고치지 않는다)
-- 근거: seed_pipeline/curation/genre-fixes-2026-12-03/README.md · decisions.tsv
-- 지금 값이 덤프 때 값일 때만 바꾼다(다른 작업이 먼저 고쳤으면 건드리지 않는다). 두 번 넣어도 같다.

-- F7 피아졸라(composer 99): 갈래 빈 탱고는 실내악, 기악곡에 붙은 「가곡 <…>」 제목·성악 갈래를 바로잡는다.
-- 성악으로 잘못 들어간 까닭: MusicBrainz 가 탱고 기악곡 다수를 work type 'Song' 으로 적어 두었고,
-- 4차 자동 카탈로그(auto_catalog.py, 202610120054)가 그 유형을 「가곡 <원제>」 제목으로, 형식 분류(classify.py, 202611072102)가
-- 그 제목·유형을 vocal/song 으로 옮겼다.

-- 2547 3개의 짧은 소품 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2547 AND composer_id = 99 AND title = '3개의 짧은 소품' AND genre IS NULL AND form_key IS NULL;

-- 2310 5개의 소품 → chamber/solo: es 위키 「Guitarra」 Cinco piezas para guitarra(악장 이름 같음); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'solo', editor_locked = 1
WHERE id = 2310 AND composer_id = 99 AND title = '5개의 소품' AND genre IS NULL AND form_key IS NULL;

-- 2510 Alienacion → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2510 AND composer_id = 99 AND title = 'Alienacion' AND genre IS NULL AND form_key IS NULL;

-- 2880 Awake → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2880 AND composer_id = 99 AND title = 'Awake' AND genre IS NULL AND form_key IS NULL;

-- 2922 Baires '72 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2922 AND composer_id = 99 AND title = 'Baires ''72' AND genre IS NULL AND form_key IS NULL;

-- 1995 Baires Promenade (Wing) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1995 AND composer_id = 99 AND title = 'Baires Promenade (Wing)' AND genre IS NULL AND form_key IS NULL;

-- 797 Bandó → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 797 AND composer_id = 99 AND title = 'Bandó' AND genre IS NULL AND form_key IS NULL;

-- 2557 Calambre → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2557 AND composer_id = 99 AND title = 'Calambre' AND genre IS NULL AND form_key IS NULL;

-- 1283 Camorra I → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1283 AND composer_id = 99 AND title = 'Camorra I' AND genre IS NULL AND form_key IS NULL;

-- 2153 Camorra III → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2153 AND composer_id = 99 AND title = 'Camorra III' AND genre IS NULL AND form_key IS NULL;

-- 2570 Cavalcata → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2570 AND composer_id = 99 AND title = 'Cavalcata' AND genre IS NULL AND form_key IS NULL;

-- 1688 Celos → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1688 AND composer_id = 99 AND title = 'Celos' AND genre IS NULL AND form_key IS NULL;

-- 2648 Chador (Gambeta) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2648 AND composer_id = 99 AND title = 'Chador (Gambeta)' AND genre IS NULL AND form_key IS NULL;

-- 32879 Chau París → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32879 AND composer_id = 99 AND title = 'Chau París' AND genre IS NULL AND form_key IS NULL;

-- 1649 Cité Tango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1649 AND composer_id = 99 AND title = 'Cité Tango' AND genre IS NULL AND form_key IS NULL;

-- 798 Contrastes → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 798 AND composer_id = 99 AND title = 'Contrastes' AND genre IS NULL AND form_key IS NULL;

-- 1201 Coral → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1201 AND composer_id = 99 AND title = 'Coral' AND genre IS NULL AND form_key IS NULL;

-- 2237 Coups de cœur → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 2237 AND composer_id = 99 AND title = 'Coups de cœur' AND genre IS NULL AND form_key IS NULL;

-- 1519 Desperado → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1519 AND composer_id = 99 AND title = 'Desperado' AND genre IS NULL AND form_key IS NULL;

-- 1115 Divagación → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1115 AND composer_id = 99 AND title = 'Divagación' AND genre IS NULL AND form_key IS NULL;

-- 2815 Eduardo y Juliana → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2815 AND composer_id = 99 AND title = 'Eduardo y Juliana' AND genre IS NULL AND form_key IS NULL;

-- 1297 El Infierno Tan Temido → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1297 AND composer_id = 99 AND title = 'El Infierno Tan Temido' AND genre IS NULL AND form_key IS NULL;

-- 2925 El penúltimo → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2925 AND composer_id = 99 AND title = 'El penúltimo' AND genre IS NULL AND form_key IS NULL;

-- 2491 El tango → vocal/melodrama: MB 설명 「poema musical」, 보르헤스 글(writer) 낭독 — F8 낭독과 음악; MB 언어=zxx 작사=Jorge Luis Borges
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama', editor_locked = 1
WHERE id = 2491 AND composer_id = 99 AND title = 'El tango' AND genre IS NULL AND form_key IS NULL;

-- 1522 Elegante Canyenguito → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1522 AND composer_id = 99 AND title = 'Elegante Canyenguito' AND genre IS NULL AND form_key IS NULL;

-- 1839 En 3x4 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1839 AND composer_id = 99 AND title = 'En 3x4' AND genre IS NULL AND form_key IS NULL;

-- 1633 Final → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1633 AND composer_id = 99 AND title = 'Final' AND genre IS NULL AND form_key IS NULL;

-- 1851 Fleurs fanées → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 1851 AND composer_id = 99 AND title = 'Fleurs fanées' AND genre IS NULL AND form_key IS NULL;

-- 2308 Fotografia → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2308 AND composer_id = 99 AND title = 'Fotografia' AND genre IS NULL AND form_key IS NULL;

-- 1942 Four for Tango → chamber/string_quartet: MB 설명 「for string quartet」, es 위키 「Música de cámara」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'string_quartet', editor_locked = 1
WHERE id = 1942 AND composer_id = 99 AND title = 'Four for Tango' AND genre IS NULL AND form_key IS NULL;

-- 1767 Fracanapa → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1767 AND composer_id = 99 AND title = 'Fracanapa' AND genre IS NULL AND form_key IS NULL;

-- 2728 Goooal ! (Golazo) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2728 AND composer_id = 99 AND title = 'Goooal ! (Golazo)' AND genre IS NULL AND form_key IS NULL;

-- 2518 Gracia Alegre → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2518 AND composer_id = 99 AND title = 'Gracia Alegre' AND genre IS NULL AND form_key IS NULL;

-- 1000 Gracia Amor → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1000 AND composer_id = 99 AND title = 'Gracia Amor' AND genre IS NULL AND form_key IS NULL;

-- 32882 Guardia nueva → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32882 AND composer_id = 99 AND title = 'Guardia nueva' AND genre IS NULL AND form_key IS NULL;

-- 2373 Homenaje a Córdoba → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2373 AND composer_id = 99 AND title = 'Homenaje a Córdoba' AND genre IS NULL AND form_key IS NULL;

-- 799 Imperial → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 799 AND composer_id = 99 AND title = 'Imperial' AND genre IS NULL AND form_key IS NULL;

-- 805 Introducción al ángel → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 805 AND composer_id = 99 AND title = 'Introducción al ángel' AND genre IS NULL AND form_key IS NULL;

-- 2942 Introduzione → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2942 AND composer_id = 99 AND title = 'Introduzione' AND genre IS NULL AND form_key IS NULL;

-- 1479 Iracundo → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1479 AND composer_id = 99 AND title = 'Iracundo' AND genre IS NULL AND form_key IS NULL;

-- 1145 Isa Rizzo → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1145 AND composer_id = 99 AND title = 'Isa Rizzo' AND genre IS NULL AND form_key IS NULL;

-- 2231 Jeanne y Paul → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2231 AND composer_id = 99 AND title = 'Jeanne y Paul' AND genre IS NULL AND form_key IS NULL;

-- 947 Jorge adiós → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 947 AND composer_id = 99 AND title = 'Jorge adiós' AND genre IS NULL AND form_key IS NULL;

-- 2850 L’Évasion → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2850 AND composer_id = 99 AND title = 'L’Évasion' AND genre IS NULL AND form_key IS NULL;

-- 1084 La Camorra → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1084 AND composer_id = 99 AND title = 'La Camorra' AND genre IS NULL AND form_key IS NULL;

-- 2525 La evasión → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2525 AND composer_id = 99 AND title = 'La evasión' AND genre IS NULL AND form_key IS NULL;

-- 1271 La Felure → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1271 AND composer_id = 99 AND title = 'La Felure' AND genre IS NULL AND form_key IS NULL;

-- 32884 La misma pena → vocal/song: es 위키 「Tango canción」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 32884 AND composer_id = 99 AND title = 'La misma pena' AND genre IS NULL AND form_key IS NULL;

-- 32885 La mufa → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32885 AND composer_id = 99 AND title = 'La mufa' AND genre IS NULL AND form_key IS NULL;

-- 1598 Largo Tangabile → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1598 AND composer_id = 99 AND title = 'Largo Tangabile' AND genre IS NULL AND form_key IS NULL;

-- 32887 Le Grand Tango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32887 AND composer_id = 99 AND title = 'Le Grand Tango' AND genre IS NULL AND form_key IS NULL;

-- 1849 Le Haut Mur → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 1849 AND composer_id = 99 AND title = 'Le Haut Mur' AND genre IS NULL AND form_key IS NULL;

-- 1493 Les Draps blancs → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 1493 AND composer_id = 99 AND title = 'Les Draps blancs' AND genre IS NULL AND form_key IS NULL;

-- 1317 Lo que vendrá → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1317 AND composer_id = 99 AND title = 'Lo que vendrá' AND genre IS NULL AND form_key IS NULL;

-- 2247 Look Out → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2247 AND composer_id = 99 AND title = 'Look Out' AND genre IS NULL AND form_key IS NULL;

-- 2265 Loving → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2265 AND composer_id = 99 AND title = 'Loving' AND genre IS NULL AND form_key IS NULL;

-- 890 Luna → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 890 AND composer_id = 99 AND title = 'Luna' AND genre IS NULL AND form_key IS NULL;

-- 800 Luz y sombra → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 800 AND composer_id = 99 AND title = 'Luz y sombra' AND genre IS NULL AND form_key IS NULL;

-- 1441 Mandat d'amener → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 1441 AND composer_id = 99 AND title = 'Mandat d''amener' AND genre IS NULL AND form_key IS NULL;

-- 1359 Marejadilla → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1359 AND composer_id = 99 AND title = 'Marejadilla' AND genre IS NULL AND form_key IS NULL;

-- 1986 Masque noir → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 1986 AND composer_id = 99 AND title = 'Masque noir' AND genre IS NULL AND form_key IS NULL;

-- 1559 Meditango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1559 AND composer_id = 99 AND title = 'Meditango' AND genre IS NULL AND form_key IS NULL;

-- 2029 Melancolico Buenos Aires → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2029 AND composer_id = 99 AND title = 'Melancolico Buenos Aires' AND genre IS NULL AND form_key IS NULL;

-- 2486 Melodía en la menor (Canto de octubre) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2486 AND composer_id = 99 AND title = 'Melodía en la menor (Canto de octubre)' AND genre IS NULL AND form_key IS NULL;

-- 32889 Milonga del ángel → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32889 AND composer_id = 99 AND title = 'Milonga del ángel' AND genre IS NULL AND form_key IS NULL;

-- 2657 Milonga del trovador → vocal/song: MB 언어=없음 작사=Horacio Ferrer
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 2657 AND composer_id = 99 AND title = 'Milonga del trovador' AND genre IS NULL AND form_key IS NULL;

-- 1776 Milonga en re → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1776 AND composer_id = 99 AND title = 'Milonga en re' AND genre IS NULL AND form_key IS NULL;

-- 1844 Milonga loca → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1844 AND composer_id = 99 AND title = 'Milonga loca' AND genre IS NULL AND form_key IS NULL;

-- 32890 Milonga sin palabras → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32890 AND composer_id = 99 AND title = 'Milonga sin palabras' AND genre IS NULL AND form_key IS NULL;

-- 2938 Milonga strip (Corner) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2938 AND composer_id = 99 AND title = 'Milonga strip (Corner)' AND genre IS NULL AND form_key IS NULL;

-- 2785 Moderato Tangabile → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2785 AND composer_id = 99 AND title = 'Moderato Tangabile' AND genre IS NULL AND form_key IS NULL;

-- 32891 Muerte → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32891 AND composer_id = 99 AND title = 'Muerte' AND genre IS NULL AND form_key IS NULL;

-- 868 Mufa sesenta y dos → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 868 AND composer_id = 99 AND title = 'Mufa sesenta y dos' AND genre IS NULL AND form_key IS NULL;

-- 1065 Murmullo sensual → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1065 AND composer_id = 99 AND title = 'Murmullo sensual' AND genre IS NULL AND form_key IS NULL;

-- 1994 Novitango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1994 AND composer_id = 99 AND title = 'Novitango' AND genre IS NULL AND form_key IS NULL;

-- 1608 Nuevo mondo → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1608 AND composer_id = 99 AND title = 'Nuevo mondo' AND genre IS NULL AND form_key IS NULL;

-- 617 Onda 9 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 617 AND composer_id = 99 AND title = 'Onda 9' AND genre IS NULL AND form_key IS NULL;

-- 1301 Orchestre Du Theatre → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1301 AND composer_id = 99 AND title = 'Orchestre Du Theatre' AND genre IS NULL AND form_key IS NULL;

-- 2885 Panic (Marcacion) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2885 AND composer_id = 99 AND title = 'Panic (Marcacion)' AND genre IS NULL AND form_key IS NULL;

-- 2597 Pedro y Pedro → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2597 AND composer_id = 99 AND title = 'Pedro y Pedro' AND genre IS NULL AND form_key IS NULL;

-- 2503 Persecuta → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2503 AND composer_id = 99 AND title = 'Persecuta' AND genre IS NULL AND form_key IS NULL;

-- 1350 Pia-Sol-La-Sol → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1350 AND composer_id = 99 AND title = 'Pia-Sol-La-Sol' AND genre IS NULL AND form_key IS NULL;

-- 32892 Picasso → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32892 AND composer_id = 99 AND title = 'Picasso' AND genre IS NULL AND form_key IS NULL;

-- 802 Prepárense → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 802 AND composer_id = 99 AND title = 'Prepárense' AND genre IS NULL AND form_key IS NULL;

-- 1091 Presagio → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1091 AND composer_id = 99 AND title = 'Presagio' AND genre IS NULL AND form_key IS NULL;

-- 1451 Pulsacion No. 2 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1451 AND composer_id = 99 AND title = 'Pulsacion No. 2' AND genre IS NULL AND form_key IS NULL;

-- 1806 Qui crie ? → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 1806 AND composer_id = 99 AND title = 'Qui crie ?' AND genre IS NULL AND form_key IS NULL;

-- 32894 Regreso al amor → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32894 AND composer_id = 99 AND title = 'Regreso al amor' AND genre IS NULL AND form_key IS NULL;

-- 2739 Remembrance → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2739 AND composer_id = 99 AND title = 'Remembrance' AND genre IS NULL AND form_key IS NULL;

-- 32895 Retrato de Alfredo Gobbi → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32895 AND composer_id = 99 AND title = 'Retrato de Alfredo Gobbi' AND genre IS NULL AND form_key IS NULL;

-- 2948 Revolucionario → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2948 AND composer_id = 99 AND title = 'Revolucionario' AND genre IS NULL AND form_key IS NULL;

-- 803 Río Sena → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 803 AND composer_id = 99 AND title = 'Río Sena' AND genre IS NULL AND form_key IS NULL;

-- 2323 Solo → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 2323 AND composer_id = 99 AND title = 'Solo' AND genre IS NULL AND form_key IS NULL;

-- 851 Tangata (Silfo y Ondina) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Suites」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 851 AND composer_id = 99 AND title = 'Tangata (Silfo y Ondina)' AND genre IS NULL AND form_key IS NULL;

-- 2126 Tangazo → orchestral/orchestral_other: es 위키 「Música para orquesta」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other', editor_locked = 1
WHERE id = 2126 AND composer_id = 99 AND title = 'Tangazo' AND genre IS NULL AND form_key IS NULL;

-- 2372 Tango blues (Campeon) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2372 AND composer_id = 99 AND title = 'Tango blues (Campeon)' AND genre IS NULL AND form_key IS NULL;

-- 1658 Tango Fever (Penalty) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1658 AND composer_id = 99 AND title = 'Tango Fever (Penalty)' AND genre IS NULL AND form_key IS NULL;

-- 2747 Tango seis → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2747 AND composer_id = 99 AND title = 'Tango seis' AND genre IS NULL AND form_key IS NULL;

-- 2068 Tangueria 1 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2068 AND composer_id = 99 AND title = 'Tangueria 1' AND genre IS NULL AND form_key IS NULL;

-- 2855 Tardecita pampeana → piano/character: es 위키 「Piano」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'piano', form_key = 'character', editor_locked = 1
WHERE id = 2855 AND composer_id = 99 AND title = 'Tardecita pampeana' AND genre IS NULL AND form_key IS NULL;

-- 2105 Tema di Grazia → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2105 AND composer_id = 99 AND title = 'Tema di Grazia' AND genre IS NULL AND form_key IS NULL;

-- 1923 Thriller (Mundial 78) → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1923 AND composer_id = 99 AND title = 'Thriller (Mundial 78)' AND genre IS NULL AND form_key IS NULL;

-- 2696 Tout va bien → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 2696 AND composer_id = 99 AND title = 'Tout va bien' AND genre IS NULL AND form_key IS NULL;

-- 1361 Tres minutos con la realidad → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1361 AND composer_id = 99 AND title = 'Tres minutos con la realidad' AND genre IS NULL AND form_key IS NULL;

-- 2164 Tres movimientos tanguísticos porteños → orchestral/orchestral_other: es 위키 「Música para orquesta」, MB 악장 3개; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other', editor_locked = 1
WHERE id = 2164 AND composer_id = 99 AND title = 'Tres movimientos tanguísticos porteños' AND genre IS NULL AND form_key IS NULL;

-- 1266 Tres tangos → concerto/concertante: MB 악장 녹음 제목 「Tres tangos para bandoneón y orquesta」(음반 Concierto para bandoneón / Tres tangos); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'concerto', form_key = 'concertante', editor_locked = 1
WHERE id = 1266 AND composer_id = 99 AND title = 'Tres tangos' AND genre IS NULL AND form_key IS NULL;

-- 2342 Tristango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2342 AND composer_id = 99 AND title = 'Tristango' AND genre IS NULL AND form_key IS NULL;

-- 2988 Triunfal → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2988 AND composer_id = 99 AND title = 'Triunfal' AND genre IS NULL AND form_key IS NULL;

-- 804 Tzigane tango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 804 AND composer_id = 99 AND title = 'Tzigane tango' AND genre IS NULL AND form_key IS NULL;

-- 1620 Undertango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1620 AND composer_id = 99 AND title = 'Undertango' AND genre IS NULL AND form_key IS NULL;

-- 1356 Vardarito → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1356 AND composer_id = 99 AND title = 'Vardarito' AND genre IS NULL AND form_key IS NULL;

-- 32901 Vayamos al diablo → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32901 AND composer_id = 99 AND title = 'Vayamos al diablo' AND genre IS NULL AND form_key IS NULL;

-- 1079 Viaje de bodas → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1079 AND composer_id = 99 AND title = 'Viaje de bodas' AND genre IS NULL AND form_key IS NULL;

-- 972 Vibraphonissimo → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 972 AND composer_id = 99 AND title = 'Vibraphonissimo' AND genre IS NULL AND form_key IS NULL;

-- 2296 Villeguita → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2296 AND composer_id = 99 AND title = 'Villeguita' AND genre IS NULL AND form_key IS NULL;

-- 32902 Violentango → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32902 AND composer_id = 99 AND title = 'Violentango' AND genre IS NULL AND form_key IS NULL;

-- 2652 Weidmann → vocal/song: MB 언어=없음 작사=Pierre Philippe
UPDATE pieces SET genre = 'vocal', form_key = 'song', editor_locked = 1
WHERE id = 2652 AND composer_id = 99 AND title = 'Weidmann' AND genre IS NULL AND form_key IS NULL;

-- 1549 Windy → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Conjunto electrónico」; MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1549 AND composer_id = 99 AND title = 'Windy' AND genre IS NULL AND form_key IS NULL;

-- 1557 밀롱가 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1557 AND composer_id = 99 AND title = '밀롱가' AND genre IS NULL AND form_key IS NULL;

-- 478 사랑 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 478 AND composer_id = 99 AND title = '사랑' AND genre IS NULL AND form_key IS NULL;

-- 1202 악마의 로망스 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1202 AND composer_id = 99 AND title = '악마의 로망스' AND genre IS NULL AND form_key IS NULL;

-- 2236 전주곡 1953 → piano/prelude_fugue: es 위키 「Piano」(Preludio "1953"); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'piano', form_key = 'prelude_fugue', editor_locked = 1
WHERE id = 2236 AND composer_id = 99 AND title = '전주곡 1953' AND genre IS NULL AND form_key IS NULL;

-- 1947 전주곡 9번 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1947 AND composer_id = 99 AND title = '전주곡 9번' AND genre IS NULL AND form_key IS NULL;

-- 2288 천사의 탱고 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2288 AND composer_id = 99 AND title = '천사의 탱고' AND genre IS NULL AND form_key IS NULL;

-- 32897 탱고 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32897 AND composer_id = 99 AND title = '탱고' AND genre IS NULL AND form_key IS NULL;

-- 32898 탱고 발레 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32898 AND composer_id = 99 AND title = '탱고 발레' AND genre IS NULL AND form_key IS NULL;

-- 32883 탱고의 역사 → chamber/chamber_other: F7 추천(탱고 5중주·8중주 곡 → 실내악); MB 언어=없음 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32883 AND composer_id = 99 AND title = '탱고의 역사' AND genre IS NULL AND form_key IS NULL;

-- 574 Milonga para tres → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 574 AND composer_id = 99 AND title = 'Milonga para tres' AND genre = 'vocal' AND form_key = 'song';

-- 1829 가곡 <20 Years After> → chamber/chamber_other: Summit(1974) 연주 음반 트랙; MB 언어=없음 작사=없음
UPDATE pieces SET title = '20 Years After', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1829 AND composer_id = 99 AND title = '가곡 <20 Years After>' AND genre = 'vocal' AND form_key = 'song';

-- 2103 가곡 <20 Years Ago> → chamber/chamber_other: Summit(1974) 연주 음반 트랙; MB 언어=없음 작사=없음
UPDATE pieces SET title = '20 Years Ago', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2103 AND composer_id = 99 AND title = '가곡 <20 Years Ago>' AND genre = 'vocal' AND form_key = 'song';

-- 2679 가곡 <Amelitango> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Conjunto electrónico」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Amelitango', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2679 AND composer_id = 99 AND title = '가곡 <Amelitango>' AND genre = 'vocal' AND form_key = 'song';

-- 2117 가곡 <Ausencias> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Ausencias', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2117 AND composer_id = 99 AND title = '가곡 <Ausencias>' AND genre = 'vocal' AND form_key = 'song';

-- 1153 가곡 <Bailongo> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Bailongo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1153 AND composer_id = 99 AND title = '가곡 <Bailongo>' AND genre = 'vocal' AND form_key = 'song';

-- 1467 가곡 <Biyuya> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Biyuya', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1467 AND composer_id = 99 AND title = '가곡 <Biyuya>' AND genre = 'vocal' AND form_key = 'song';

-- 637 가곡 <Buenos Aires hora cero> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Buenos Aires hora cero', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 637 AND composer_id = 99 AND title = '가곡 <Buenos Aires hora cero>' AND genre = 'vocal' AND form_key = 'song';

-- 992 가곡 <Butcher‘s Death> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Butcher‘s Death', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 992 AND composer_id = 99 AND title = '가곡 <Butcher‘s Death>' AND genre = 'vocal' AND form_key = 'song';

-- 2645 가곡 <Caliente> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Caliente', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2645 AND composer_id = 99 AND title = '가곡 <Caliente>' AND genre = 'vocal' AND form_key = 'song';

-- 544 가곡 <Camorra II> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Camorra II', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 544 AND composer_id = 99 AND title = '가곡 <Camorra II>' AND genre = 'vocal' AND form_key = 'song';

-- 808 가곡 <Chinchin> → chamber/chamber_other: es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Chinchin', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 808 AND composer_id = 99 AND title = '가곡 <Chinchin>' AND genre = 'vocal' AND form_key = 'song';

-- 615 가곡 <Close Your Eyes and Listen> → chamber/chamber_other: Summit(1974) 연주 음반 트랙; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Close Your Eyes and Listen', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 615 AND composer_id = 99 AND title = '가곡 <Close Your Eyes and Listen>' AND genre = 'vocal' AND form_key = 'song';

-- 1466 가곡 <Concierto para quinteto> → chamber/chamber_other: es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Concierto para quinteto', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1466 AND composer_id = 99 AND title = '가곡 <Concierto para quinteto>' AND genre = 'vocal' AND form_key = 'song';

-- 815 가곡 <Contrabajísimo> → chamber/chamber_other: es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Contrabajísimo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 815 AND composer_id = 99 AND title = '가곡 <Contrabajísimo>' AND genre = 'vocal' AND form_key = 'song';

-- 2973 가곡 <Decarísimo> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Decarísimo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2973 AND composer_id = 99 AND title = '가곡 <Decarísimo>' AND genre = 'vocal' AND form_key = 'song';

-- 1850 가곡 <Deus Xangô> → chamber/chamber_other: MB 가사 없음(zxx); Summit(1974) 연주 음반 트랙; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Deus Xangô', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1850 AND composer_id = 99 AND title = '가곡 <Deus Xangô>' AND genre = 'vocal' AND form_key = 'song';

-- 1591 가곡 <Dúo de amor> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Dúo de amor', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1591 AND composer_id = 99 AND title = '가곡 <Dúo de amor>' AND genre = 'vocal' AND form_key = 'song';

-- 32881 가곡 <Escualo> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Escualo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32881 AND composer_id = 99 AND title = '가곡 <Escualo>' AND genre = 'vocal' AND form_key = 'song';

-- 2051 가곡 <Éxtasis> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Éxtasis', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2051 AND composer_id = 99 AND title = '가곡 <Éxtasis>' AND genre = 'vocal' AND form_key = 'song';

-- 2816 가곡 <Finale (Tango apasionado)> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Finale (Tango apasionado)', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2816 AND composer_id = 99 AND title = '가곡 <Finale (Tango apasionado)>' AND genre = 'vocal' AND form_key = 'song';

-- 638 가곡 <Fuga 9> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Fuga 9', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 638 AND composer_id = 99 AND title = '가곡 <Fuga 9>' AND genre = 'vocal' AND form_key = 'song';

-- 1245 가곡 <Homenaje a Lieja> → concerto/other_concerto (숨김 duplicate): 1526 「Hommage à Liège」 이중 협주곡과 악장 셋(Introducción·Milonga·Tango)이 같음; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Homenaje a Lieja', genre = 'concerto', form_key = 'other_concerto', editor_locked = 1
WHERE id = 1245 AND composer_id = 99 AND title = '가곡 <Homenaje a Lieja>' AND genre = 'vocal' AND form_key = 'song';
UPDATE pieces piece SET piece.hidden_reason = 'duplicate'
WHERE piece.id = 1245 AND piece.composer_id = 99 AND piece.hidden_reason IS NULL
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);

-- 2918 가곡 <Imágenes 676> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Imágenes 676', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2918 AND composer_id = 99 AND title = '가곡 <Imágenes 676>' AND genre = 'vocal' AND form_key = 'song';

-- 807 가곡 <Kicho> → chamber/chamber_other: es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Kicho', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 807 AND composer_id = 99 AND title = '가곡 <Kicho>' AND genre = 'vocal' AND form_key = 'song';

-- 2568 가곡 <Knife Fight> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Knife Fight', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2568 AND composer_id = 99 AND title = '가곡 <Knife Fight>' AND genre = 'vocal' AND form_key = 'song';

-- 1074 가곡 <Laura's Dream> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Laura''s Dream', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1074 AND composer_id = 99 AND title = '가곡 <Laura''s Dream>' AND genre = 'vocal' AND form_key = 'song';

-- 1176 가곡 <Leijia’s Game> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Leijia’s Game', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1176 AND composer_id = 99 AND title = '가곡 <Leijia’s Game>' AND genre = 'vocal' AND form_key = 'song';

-- 1968 가곡 <Leonora's Love Theme> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Leonora''s Love Theme', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1968 AND composer_id = 99 AND title = '가곡 <Leonora''s Love Theme>' AND genre = 'vocal' AND form_key = 'song';

-- 1952 가곡 <Leonora’s Song> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Leonora’s Song', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1952 AND composer_id = 99 AND title = '가곡 <Leonora’s Song>' AND genre = 'vocal' AND form_key = 'song';

-- 2040 가곡 <Los sueños> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Los sueños', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2040 AND composer_id = 99 AND title = '가곡 <Los sueños>' AND genre = 'vocal' AND form_key = 'song';

-- 727 가곡 <Lunfardo> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Lunfardo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 727 AND composer_id = 99 AND title = '가곡 <Lunfardo>' AND genre = 'vocal' AND form_key = 'song';

-- 801 가곡 <Marrón y azul> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Marrón y azul', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 801 AND composer_id = 99 AND title = '가곡 <Marrón y azul>' AND genre = 'vocal' AND form_key = 'song';

-- 2423 가곡 <Michelangelo ’70> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Michelangelo ’70', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2423 AND composer_id = 99 AND title = '가곡 <Michelangelo ’70>' AND genre = 'vocal' AND form_key = 'song';

-- 1580 가곡 <Milonga picaresque> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Milonga picaresque', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1580 AND composer_id = 99 AND title = '가곡 <Milonga picaresque>' AND genre = 'vocal' AND form_key = 'song';

-- 2239 가곡 <Movimiento continuo> → chamber/chamber_other: es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Movimiento continuo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2239 AND composer_id = 99 AND title = '가곡 <Movimiento continuo>' AND genre = 'vocal' AND form_key = 'song';

-- 1229 가곡 <Nuestro tiempo> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Nuestro tiempo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1229 AND composer_id = 99 AND title = '가곡 <Nuestro tiempo>' AND genre = 'vocal' AND form_key = 'song';

-- 950 가곡 <Nuevo tango> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Nuevo tango', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 950 AND composer_id = 99 AND title = '가곡 <Nuevo tango>' AND genre = 'vocal' AND form_key = 'song';

-- 1352 가곡 <Prelude to the Cyclical Night, Part One> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Prelude to the Cyclical Night, Part One', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1352 AND composer_id = 99 AND title = '가곡 <Prelude to the Cyclical Night, Part One>' AND genre = 'vocal' AND form_key = 'song';

-- 1020 가곡 <Prelude to the Cyclical Night, Part Two> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Prelude to the Cyclical Night, Part Two', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1020 AND composer_id = 99 AND title = '가곡 <Prelude to the Cyclical Night, Part Two>' AND genre = 'vocal' AND form_key = 'song';

-- 1126 가곡 <Prologue (Tango apasionado)> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Prologue (Tango apasionado)', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1126 AND composer_id = 99 AND title = '가곡 <Prologue (Tango apasionado)>' AND genre = 'vocal' AND form_key = 'song';

-- 643 가곡 <Realidad> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Realidad', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 643 AND composer_id = 99 AND title = '가곡 <Realidad>' AND genre = 'vocal' AND form_key = 'song';

-- 2243 가곡 <Reminiscence> → chamber/chamber_other: Summit(1974) 연주 음반 트랙; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Reminiscence', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2243 AND composer_id = 99 AND title = '가곡 <Reminiscence>' AND genre = 'vocal' AND form_key = 'song';

-- 1726 가곡 <Revirado> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Revirado', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1726 AND composer_id = 99 AND title = '가곡 <Revirado>' AND genre = 'vocal' AND form_key = 'song';

-- 1474 가곡 <Street Tango> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Street Tango', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1474 AND composer_id = 99 AND title = '가곡 <Street Tango>' AND genre = 'vocal' AND form_key = 'song';

-- 1080 가곡 <Summit> → chamber/chamber_other: Summit(1974) 연주 음반 트랙; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Summit', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1080 AND composer_id = 99 AND title = '가곡 <Summit>' AND genre = 'vocal' AND form_key = 'song';

-- 1034 가곡 <Tango del Diablo> → chamber/chamber_other: es 위키 「Quinteto」; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Tango del Diablo', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1034 AND composer_id = 99 AND title = '가곡 <Tango del Diablo>' AND genre = 'vocal' AND form_key = 'song';

-- 2619 가곡 <Tanguedia I> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Tanguedia I', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2619 AND composer_id = 99 AND title = '가곡 <Tanguedia I>' AND genre = 'vocal' AND form_key = 'song';

-- 2923 가곡 <Tanguedia II> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Tanguedia II', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2923 AND composer_id = 99 AND title = '가곡 <Tanguedia II>' AND genre = 'vocal' AND form_key = 'song';

-- 2038 가곡 <Tanguedia Ⅲ> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Tanguedia Ⅲ', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2038 AND composer_id = 99 AND title = '가곡 <Tanguedia Ⅲ>' AND genre = 'vocal' AND form_key = 'song';

-- 32900 가곡 <Tanti anni prima> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Tanti anni prima', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32900 AND composer_id = 99 AND title = '가곡 <Tanti anni prima>' AND genre = 'vocal' AND form_key = 'song';

-- 1353 가곡 <Tristeza, separación> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Tristeza, separación', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 1353 AND composer_id = 99 AND title = '가곡 <Tristeza, separación>' AND genre = 'vocal' AND form_key = 'song';

-- 809 가곡 <Tristezas de un doble A> → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Tristezas de un doble A', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 809 AND composer_id = 99 AND title = '가곡 <Tristezas de un doble A>' AND genre = 'vocal' AND form_key = 'song';

-- 32903 가곡 <Years of Solitude> → chamber/chamber_other: Summit(1974) 연주 음반 트랙; MB 언어=없음 작사=없음
UPDATE pieces SET title = 'Years of Solitude', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 32903 AND composer_id = 99 AND title = '가곡 <Years of Solitude>' AND genre = 'vocal' AND form_key = 'song';

-- 2797 가곡 <Zum> → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET title = 'Zum', genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 2797 AND composer_id = 99 AND title = '가곡 <Zum>' AND genre = 'vocal' AND form_key = 'song';

-- 568 도시를 위한 탱고 1부 → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 568 AND composer_id = 99 AND title = '도시를 위한 탱고 1부' AND genre = 'vocal' AND form_key = 'song';

-- 526 도시를 위한 탱고 2부 → chamber/chamber_other: MB 가사 없음(zxx); MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 526 AND composer_id = 99 AND title = '도시를 위한 탱고 2부' AND genre = 'vocal' AND form_key = 'song';

-- 498 무무키 → chamber/chamber_other: MB 가사 없음(zxx); es 위키 「Quinteto」; MB 언어=zxx 작사=없음
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other', editor_locked = 1
WHERE id = 498 AND composer_id = 99 AND title = '무무키' AND genre = 'vocal' AND form_key = 'song';
