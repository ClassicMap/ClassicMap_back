-- 쇼팽 피아노 협주곡 1번(작품 132) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 #151 의 fullperf-2026-12-12-132/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 24줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The passage where the piano enters for the first time in the first movement. After the orchestra has presented the three themes, the piano comes in with the first theme and then sings the lyrical second theme, with a motif from the first theme following in the bass. The performances differ in **how long they take over the second theme**: from 1 min 25 sec to 1 min 34 sec to the end of the passage.'
WHERE piece_id = 132 AND sector_key = 'mv1-piano-entry'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '9184815087b8dabdda9dfd971b44ef3efd65c9d9ebee3b53ac1af88d539c3504';

-- mv1-piano-entry 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A second theme that keeps moving',
    n.note_en = 'It does not slow down while singing the second theme. From the second theme to the end of the passage it is about 8 sec shorter than Kissin.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '614oSsDS734'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a40c1447f33af3b576eb985fe9540b5ecd2508bddb5c624d3bbb81df772c68ad'
  AND SHA2(n.note, 256) = '5a03675387612eff6ac3a9faec8ef588982822685196f83675748d73b0884739';

-- mv1-piano-entry 리우
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace close to Cho''s',
    n.note_en = 'The flow from the first theme into the second is almost the same as Cho''s. It sings the second theme about 8 sec shorter than Argerich.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UcOjKXIR8Iw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f31264ab658ecceb7b7a2059a4eeda30ccc85f860b20b6ab7543af106f928c0b'
  AND SHA2(n.note, 256) = '5d1343483bc7084a5f5e4d9b7c1eff9c3f149063f9239ea40e2f6840e5ac6d54';

-- mv1-piano-entry 루
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried first theme',
    n.note_en = 'From the piano''s entry to the second theme it takes about 4 sec more than Cho. It takes 2 min 1 sec to the end of the passage.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'GI4kddnwrSY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '961ad762d8c659e67189b2449d97942791a844a35f6284920b691cb246231208'
  AND SHA2(n.note, 256) = '7ef685f132e00db1c3347e034d312c020ae72b58a4b78fae737e97d3591613af';

-- mv1-piano-entry 키신
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long-sung second theme',
    n.note_en = 'It sings the second theme about 9 sec longer than Liu. From the piano''s entry to the end of the passage it takes 2 min 3 sec.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'ZR9HayZcZ2o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6f0453e2c8a48f8bf09c047d14277ac25ddf6b5d8afba80a6594b99405be8c7c'
  AND SHA2(n.note, 256) = 'cc581e0c52355bc88832bcecc9c57983b491acc3547f596322eef8dadd32b1b0';

-- mv1-piano-entry 아르헤리치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Taking time over the second theme',
    n.note_en = 'It sings the second theme about 7 sec longer than Cho. The flow is almost the same as Kissin''s.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qmhg5v9nk-k'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7efebfecc121d62f99281394623020c0e40c1b69dff952d2b25f963295a8e1e9'
  AND SHA2(n.note, 256) = 'c8d3533db2d652734829895a01c6af0e67f32f6322b307f9a0c627ea38d4a008';

-- mv1-piano-entry 랑랑
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A slightly more relaxed pace',
    n.note_en = 'It takes about 3 sec more than Cho to reach the second theme. It sings the second theme about 6 sec longer than Liu.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'gSoK988NAiM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ed82704f963bc614c18c634fa182ac64b115f057133ebecfce6a84784da45c72'
  AND SHA2(n.note, 256) = 'd308312c45f67a448fe6ac84738d73f16014fa4ed0709282a614e68c01665cd4';

-- mv1-piano-entry 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Direct Liu, long-singing Kissin',
    fp.note_en = 'Kissin sings the second theme about 9 sec longer than Liu. From the piano''s entry to the second theme, the two are close.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv1-piano-entry'
  AND SHA2(fp.title, 256) = '243e0c330d288cb7df81d6590db16db4b5fc9d30bc685d3d1ea3cf828fac241a'
  AND SHA2(fp.note, 256) = '61351a9f7e0df68d8327c6b7efa49673c5d1929a94e641b6d4c3449906c86cf2';

UPDATE performance_sectors
SET description_en = 'The opening of the slow movement of Chopin''s Concerto No. 1, the Romance (Larghetto, E major). Muted strings quietly lead the way, then the piano enters singing the theme in E major. Chopin described this movement as something like "a reverie in the moonlight on a beautiful spring evening". The performances differ in **how long the piano takes to sing the theme**: from 48 sec to 1 min 2 sec up to the first cadence.'
WHERE piece_id = 132 AND sector_key = 'mv2-romance'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'e6afd355bc51a9f0808fc68674695b7cf26f7e83fb1066ca6deab0e6ecad434a';

-- mv2-romance 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A piano that comes straight in',
    n.note_en = 'The muted-string introduction is about 5 sec shorter than Argerich''s. It sings the piano theme about 8 sec shorter than Lu.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '614oSsDS734'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3fd2e57b3a64bf36b77924325f9dfe7707c278534787389d688e979c9600a72c'
  AND SHA2(n.note, 256) = 'd47ccf146e0353c1b91f471a4846ffe89697c8e738fb6bc1fea32aa3f6314e7b';

-- mv2-romance 리우
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Cho',
    n.note_en = 'The introduction and the piano theme flow almost the same as Cho''s. It sings the piano theme about 4 sec shorter than Lang Lang.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UcOjKXIR8Iw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a6cb896c1632ccd0a8bdcc75d291216e6ed2ca631c71bc00eda188d9baa5a426'
  AND SHA2(n.note, 256) = 'ba644878f222739b62edc638b85ac6ef5676b70f8fb542d435b71b88cc297d57';

-- mv2-romance 루
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest Romance',
    n.note_en = 'Even the muted-string introduction is about 6 sec longer than Argerich''s. From the piano''s entry to the first cadence it sings for 1 min 2 sec.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'GI4kddnwrSY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'af1e85908c81c9c3eef9297d3893047ac8fc6b0edc7beac8ac9b2c0a4f21ffdd'
  AND SHA2(n.note, 256) = '42aa42d4420e0d9c8db60ed309a150c2b5da06768c7152423a55fe9fb4c7f101';

-- mv2-romance 키신
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A Romance that moves forward',
    n.note_en = 'From the piano''s entry to the first cadence it takes 48 sec, about 15 sec shorter than Lu. It does not hold on to the theme for long and keeps moving.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'ZR9HayZcZ2o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd714b7b08e1338e7612b401caedb99fded156699d974814652aed0d3c975808b'
  AND SHA2(n.note, 256) = '2fda8480c16d63d9faf2b091421d4a3f5f290d036bc9e90ef63f5dbce8bb9062';

-- mv2-romance 아르헤리치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long-held introduction',
    n.note_en = 'It holds the muted-string introduction about 5 sec longer than Cho. Once the piano is in, it sings for about as long as Liu.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qmhg5v9nk-k'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9d5247a56761853174d283a0a6e7bed4398e6c5cfe5d80e28ae4fac221cea88a'
  AND SHA2(n.note, 256) = 'adab21443430ef2bd884d0bfd301d058ed2b0a72b7223c8ed68ab0569e93c38c';

-- mv2-romance 랑랑
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A theme sung at length',
    n.note_en = 'From the piano''s entry to the first cadence it takes 57 sec, about 10 sec longer than Kissin. After Lu, it sings the piano theme the longest.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'gSoK988NAiM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '08c6461fd0f82184ab68a1e6fe0c04fd3511b193cffa5090bce9c7ec91c93d40'
  AND SHA2(n.note, 256) = '37f6493b49d78622f1671400bbbfced1db3b12470c2044df81b7a21345e7f3fc';

-- mv2-romance 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Forward-moving Kissin, long-singing Lu',
    fp.note_en = 'From the piano''s entry to the first cadence, Lu takes about 15 sec longer than Kissin. Kissin does not hold on to the theme for long.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv2-romance'
  AND SHA2(fp.title, 256) = '4cc9430d90ff0cc8dc06ffb922c8e9ad4cd4ebbcac6456550eb14b0d8862e659'
  AND SHA2(fp.note, 256) = 'e8407e6fcb7331502419a37f7bfb246caad639bb24a30d65a738930eb9a2e1ee';

UPDATE performance_sectors
SET description_en = 'The opening of the last movement of Chopin''s Piano Concerto No. 1, the Rondo (Vivace, E major). After a short orchestral opening, the piano presents for the first time the rondo theme, with the rhythm of the krakowiak, a dance from Kraków. The performances differ in **tempo**: from the first note to the close of the theme takes from 43 to 47 sec.'
WHERE piece_id = 132 AND sector_key = 'mv3-rondo-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '6df820774e4e890697b7022feba160d430c78e119091dff1b631c968292d8207';

-- mv3-rondo-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An even-paced Rondo',
    n.note_en = 'The pace of the orchestral opening and the piano theme is almost the same as Liu''s and Lang Lang''s. It takes about 3 sec longer than Argerich to round off the theme.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '614oSsDS734'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'efb634df74e3d27af60ed23cdc97a803413632b69f8ebb902e8b0db278ab8359'
  AND SHA2(n.note, 256) = '0a0ac082c61960de45a1fa2b1d13ed62dfa4048cda238e903d88b5d85c899a2e';

-- mv3-rondo-opening 리우
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A spacious rondo theme',
    n.note_en = 'The piano takes about 3 sec more than Argerich to round off the theme. From the first note to the close of the theme it takes 47 sec.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UcOjKXIR8Iw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'cdddd02742f12b50fc298f5566ea45d70f8f5d7f2684664076a53c83952c0486'
  AND SHA2(n.note, 256) = 'ea0f18cb321711c297712e51e101aac49040ce6561b39017dbd9058c4a7d7d44';

-- mv3-rondo-opening 루
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace that overlaps Liu''s',
    n.note_en = 'After the orchestral opening, the piano takes 33 sec to round off the theme, about 3 sec longer than Argerich. The pace is almost the same as Liu''s.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'GI4kddnwrSY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'cb7053c84c73f1acd2013982271e4ccc2d1c9cbf918a298fc7411886be1437c5'
  AND SHA2(n.note, 256) = '8d85ef5fa4836c1a7a55060621dd49ba504c25c02df323cda96a2cfa32aece9c';

-- mv3-rondo-opening 키신
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A Rondo brought forward',
    n.note_en = 'From the first note to the close of the theme it takes 44 sec, about 3 sec shorter than Lu. The length of the piano theme is close to Cho''s.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'ZR9HayZcZ2o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'caea9630f99edb2cce1d2d075fe4e6c7150c4a2d1c94e16d21afb3598c2c4a3e'
  AND SHA2(n.note, 256) = 'ae973c060fd0faa7a98c5e1121d460d22d1ad9a4486c19e7dd6791c7c19def5c';

-- mv3-rondo-opening 아르헤리치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A rondo theme that presses on',
    n.note_en = 'The piano rounds off the rondo theme about 3 sec sooner than Cho. Counted from the first note it is also 43 sec, about 4 sec shorter than Lu.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qmhg5v9nk-k'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7cf047bf315a21e15157887bb1a6258d8c749491b0de96f1490aece89ec7c630'
  AND SHA2(n.note, 256) = 'cb40ddbcff375d224648f27d930690868e56af722b3055a8e83f9d2d7e1f29cd';

-- mv3-rondo-opening 랑랑
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace that overlaps Cho''s',
    n.note_en = 'From the first note to the close of the theme it takes 47 sec, about 4 sec longer than Argerich. The lengths of the introduction and the theme are almost the same as Cho''s.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'gSoK988NAiM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0f6fcbc1088dcf2773adeecdc3970bddc855680a79c7c6043d48e55259a569bd'
  AND SHA2(n.note, 256) = '805a03a05a1bf6b3a9b386d3ccefd8d39387f74ed8ea3d0d55cd5f6c7e76b7d5';

-- mv3-rondo-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Pressing Argerich, spacious Liu',
    fp.note_en = 'Liu takes about 3 sec longer than Argerich for the piano to round off the rondo theme. Counted from the first note, the gap is about 4 sec.'
WHERE s.piece_id = 132 AND s.sector_key = 'mv3-rondo-opening'
  AND SHA2(fp.title, 256) = 'b49ab4b33addbcebf6078a4379dcf95693767d79229771463a297910f3f34c02'
  AND SHA2(fp.note, 256) = 'c591a667b934d63654aacf9fbce5c35993cfe131004be03cbafeb1b38febc1c3';
