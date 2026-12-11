-- 라흐마니노프 피아노 협주곡 2번(작품 225) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 #128 의 fullperf-2026-12-09-225/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 32줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The opening of the first movement, from the piano''s chords to the first theme. The piano sounds bell-like chords that move chromatically and build tension, then the violins, violas and first clarinet play the first theme while the piano accompanies in its lowest register. The performances differ widely in **how long they let the bell-like chords ring**: from 17 to 34 sec.'
WHERE piece_id = 225 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '087a9bb07708ffc2694c754a3357ef05f8193e4fd3f69e43585de42cfd2ce249';

-- mv1-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Long bell-like chords',
    n.note_en = 'It lets the chords ring for 34 sec before the first theme, the longest of the six. After the first theme it also runs 15 sec longer than Zimerman.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YviN1tuXbzc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a2f8584de7913ae7138216cba2d4bb361d567165fee8dca165dfdb867565c58b'
  AND SHA2(n.note, 256) = 'b479b1ac032a80b9d7ed7ec00cfa9cc9e4eb64317a3fc5dee5dd232eba7c7aa6';

-- mv1-opening 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Straight to the first theme',
    n.note_en = 'It keeps the bell-like chords short and moves straight to the first theme. The chords ring for 17 sec, half as long as Cho.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'IWZR9be0Fgc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ded4f79caf7137642fd8e46ededfb70686c6ee2f5a69939c622b99b0bb9e24d2'
  AND SHA2(n.note, 256) = 'c9097ce69095c63791dcca3843de6cda1fb66499c323ac11aaadac1f0935c8a7';

-- mv1-opening 짐머만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Long chords, a hurried theme',
    n.note_en = 'It lets the bell-like chords ring long, then hurries from the first theme on. Compared with Fedorova, the chords are 10 sec longer and the part after the first theme 11 sec shorter.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w3g-q6G7f5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a2f60fae2565bfa3e22c83d69332ab19a6479cea5005d2e00b1e328fb7c4cfab'
  AND SHA2(n.note, 256) = '1c7cc61e64539942e59ce9d4c18609eeaa6320f494a9e344d84a07b0fc9817a7';

-- mv1-opening 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Unhurried after the first theme',
    n.note_en = 'It moves past the chords early and takes its time after the first theme. From the first theme to the end of the passage it runs 10 sec longer than Yunchan Lim.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'rEGOihjqO9w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '562dcd2c479564f68349f2df7aa8a5ae194e15aa2db5c55ac51525d824f71397'
  AND SHA2(n.note, 256) = '30ebde4c0a126d9fe124e4c987de58fb44fd4454ac1453dc31cac9cd7f0d8e44';

-- mv1-opening 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An earlier first theme than Zimerman',
    n.note_en = 'It lets the bell-like chords ring for 23 sec, then enters the first theme. The first theme comes 9 sec earlier than Zimerman, and the rest runs 6 sec longer.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'bj7MPRG7Zn0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e4901328e210dccfb6cd984fdcdd60394fe7aacb985720999e28dcc8ffb9e7e8'
  AND SHA2(n.note, 256) = '1b3adee1796ddfd9b0f16a6fdc1b5bbfa51c10b81dbfca7f3091dbe1da7e1d5b';

-- mv1-opening 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Longer chords than Trifonov',
    n.note_en = 'It lets the bell-like chords ring 6 sec longer than Trifonov. After the first theme the two run at a similar length.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'NsqXCO0ADwM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9c6b4b48ccdddba32f6124a024455cdf9c32795f18975c7e344a1759926aeb2b'
  AND SHA2(n.note, 256) = '7045892b920d6575e3d4e8a38a0d241b8f25bfcdfb8b4fb5804c3e4f1fa17bea';

-- mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Cho holding the chords, Yunchan Lim moving on',
    fp.note_en = 'Cho lets the bell-like chords ring for 34 sec before bringing in the first theme. Yunchan Lim moves to the first theme in half that time, 17 sec.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = '7e2b681d5b218621f331751ab99b7a36467888122b509334ac90c174236c7ac0'
  AND SHA2(fp.note, 256) = '4b87f517e0f2165069782c3f4f8926181639dd0cdcfe14dcd8795b9f5af66d05';

UPDATE performance_sectors
SET description_en = 'A passage of almost two minutes in the middle of the first movement, starting about five minutes in. The movement runs from the second theme, introduced by the piano, to a climax reached on the piano''s dissonant fortissimo chords, and on to the recapitulation, where the piano plays the theme as a march. The performances differ in **tempo**: this passage takes from 1 min 47 sec to 1 min 59 sec.'
WHERE piece_id = 225 AND sector_key = 'mv1-excerpt'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '16d3b182effbf12470225dc0f3a5476ed1c42c3079f5c5028b9226b4a4513284';

-- mv1-excerpt 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Dropping once and running ahead',
    n.note_en = 'It brings the sound right down once early in the passage. It reaches the midpoint about 5 sec before Yunchan Lim.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'NsqXCO0ADwM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '34472eebb1dbcdf1f8b61da47429d334f98049598ff73e5674a36abc5230228b'
  AND SHA2(n.note, 256) = '70a8f3b41b909f08618b2bdbf68b1588ebdfb7b2e615fa90730ea806261775d2';

-- mv1-excerpt 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long last third',
    n.note_en = 'After the midpoint it slows the last third. The gap with Zimerman grows from 3 sec at the midpoint to 10 sec at the end.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YviN1tuXbzc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4aa0f248002126ad4d1dc338d234bef27707c28308848d378f1fe42f2b31db38'
  AND SHA2(n.note, 256) = 'c083daa0baa9b77870b95e0d831a37b6b592400ba3cace4bab69f65c707631fb';

-- mv1-excerpt 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long 1:58',
    n.note_en = 'It reaches the middle of the passage 6 sec after Yuja Wang. By the close the gap has grown to 11 sec, at 1 min 58 sec.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'rEGOihjqO9w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8972ee9c94f17d076c2879e1bb38503f601ef3200d1fc91fe3aaae9e5b0645e1'
  AND SHA2(n.note, 256) = '9f334d35c2400548cb3607526c46be816a12e6bfed10f00b7c0cd7212964237b';

-- mv1-excerpt 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A medium-paced 1:54',
    n.note_en = 'Up to two-thirds of the way it passes the same points as Cho. At 1 min 54 sec it is 7 sec longer than Yuja Wang and Zimerman.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'IWZR9be0Fgc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fc29de7f2c1a33b065a227e7677849afcdf853f2e47a08432ac6ec78fa3045a2'
  AND SHA2(n.note, 256) = 'd1281b81bacdc6da4b8d80accd0abd2d3e78ee78cc2eaafc396c8eac70bd1a63';

-- mv1-excerpt 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Slowing after the midpoint',
    n.note_en = 'Up to the middle of the passage it keeps the same pace as Yunchan Lim. It slows after that and reaches the four-fifths point 5 sec later.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'bj7MPRG7Zn0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ef39d31029c6df31d5e154267f7a21b36a779e38dfc668cb718d9241b879be06'
  AND SHA2(n.note, 256) = '3c10606e21468dcabef74cd330083a93bdb3f027c0427393b0db232f07a84a66';

-- mv1-excerpt 짐머만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An early-arriving 1:47',
    n.note_en = 'It reaches the four-fifths point 7 sec before Fedorova. At 1 min 47 sec it is the same length as Yuja Wang.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w3g-q6G7f5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6e6fd7e761b4d2184fbf79d5956ffcec927f59b2df263ec720d47930656aea09'
  AND SHA2(n.note, 256) = '1ddee4b31d7fe34d37342fdf81fd51b49e05fd0ec32264b0af5929d2a807a1ce';

-- mv1-excerpt 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Yuja Wang running ahead, Trifonov slowing',
    fp.note_en = 'There is already a 5-sec gap at the middle of the passage. Trifonov slows further after that and ends 12 sec longer than Yuja Wang.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv1-excerpt'
  AND SHA2(fp.title, 256) = '9500f1be16edd3789d3dc3bdd17dd9f8473fc5cd2995e16244e1b0186d9d88d5'
  AND SHA2(fp.note, 256) = 'c416bc6dcc12c9e76967ef9fe40968e2f34f2530d7aafded229153f9e25166f1';

UPDATE performance_sectors
SET description_en = 'A passage of 45 to 55 sec that ends 25 to 55 sec before the close of the second movement. In this movement the flute introduces the theme and the clarinet continues it; after a short climax and a piano cadenza, it ends in E major with the piano left alone. The performances differ in **tempo**: the time to pass through the same music differs by more than 8 sec.'
WHERE piece_id = 225 AND sector_key = 'mv2-excerpt'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'd00fb50bc99237f4eda00aa5f7c5b1a38eeebe2520f26cad0ad44ec0a475e427';

-- mv2-excerpt 짐머만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Slowing from the start',
    n.note_en = 'It slows from the very start and reaches each point later and later than Cho. At 55 sec it is the longest of the six, 10 sec longer than Cho.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w3g-q6G7f5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '87e03ae6aed059984ac3fe155f2d19a272648dc57186ca71dbf88bdc696e304c'
  AND SHA2(n.note, 256) = 'a93db6b0623a9411ff427279eeee82e0a7384465eda864f2512b7d033a9ed276';

-- mv2-excerpt 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried middle pace',
    n.note_en = 'It reaches the same points around the middle of the six. It comes about 3 sec ahead of Fedorova and about 7 sec ahead of Zimerman.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YviN1tuXbzc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '696c66aad415fdae1a412218ff70a58f3c400ad0bdd1ef8354bfb7dcf30443cc'
  AND SHA2(n.note, 256) = '56efa6d84ff46622abf22dbe19896772102b127fe897ca9bc416a089f7bd5cbc';

-- mv2-excerpt 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace that pushes ahead',
    n.note_en = 'In the later part of the passage it reaches the same musical point about 9 sec before Zimerman and about 6 sec before Fedorova. At 45 sec it is 10 sec shorter than Zimerman.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'IWZR9be0Fgc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b6f98045279bdc667bc697dbe133a2ef3f74499e60179ba1ee7cb538e6cbd00d'
  AND SHA2(n.note, 256) = '93caac5af4f810f9fa371793c7ab86e534bd19cd1f0d4def334dd658ca4f939f';

-- mv2-excerpt 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Earlier than Zimerman',
    n.note_en = 'It reaches the same musical points about 7 sec before Zimerman. The passage takes 47 sec, 2 sec longer than Cho.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'bj7MPRG7Zn0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '51367eee92e19ac3ac33289ddc609632147a9ba5109441bcfd35786c825f07f5'
  AND SHA2(n.note, 256) = 'ec56d63c1f4c21a0090d85a7eb511a735bd3362fef96b7f828e6f2ca3393938f';

-- mv2-excerpt 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Side by side with Cho',
    n.note_en = 'It reaches the same points about 6 sec before Zimerman. To the end of the passage it stays within a second of Cho.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'NsqXCO0ADwM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ac7349be66cfeb201abf4ecd66e02cab04a7ea7365e13d4c0658ff4efaf96d03'
  AND SHA2(n.note, 256) = 'ed918496a09f120506b71b855c757df4f645147ac193444b9dc6460ee19bfbd3';

-- mv2-excerpt 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Lingering at the start',
    n.note_en = 'It lingers at the start and falls about 3 sec behind Yunchan Lim within the first few seconds. After that it keeps about 3 sec from Cho.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'rEGOihjqO9w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ca280a5ccc2add569a8ae255218b6862597fe018619ff7ded5f3a3fef3f35275'
  AND SHA2(n.note, 256) = 'c4227ae2fd6fc3ff59dbd8e1a7f9bb5114e594261a40eaa8e54e2ca0506fab21';

-- mv2-excerpt 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Trifonov moving ahead, Zimerman slowing',
    fp.note_en = 'Trifonov passes through the same passage in 47 sec, Zimerman in 55. Zimerman gradually slows and reaches the same musical point about 7 sec after Trifonov.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv2-excerpt'
  AND SHA2(fp.title, 256) = '7f6ed7f3a5dc09fa4bb0e07598fb338e3c673c70da2bb74b0ea40f67f4e79293'
  AND SHA2(fp.note, 256) = '91da8cd11c1e84b93fe3a0ab35473e06ab9f548cdc197a2082ac56b42303057f';

UPDATE performance_sectors
SET description_en = 'The end of the third movement, which closes Rachmaninoff''s Piano Concerto No. 2, running a little over a minute to the final chord. The movement begins in E major, passes through C minor, and reaches a C major climax in the coda before closing in the major. What divides the performances most is **tempo**: the same passage takes from 1 min 8 sec to about 1 min 20 sec.'
WHERE piece_id = 225 AND sector_key = 'mv3-excerpt'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '011e52d0bf1f2ac2de2b08c485ed4f9bea5d00669d29d2555ea7bd5db7c16427';

-- mv3-excerpt 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A fast close',
    n.note_en = 'It hurries from the start and finishes at the final chord in 1 min 8 sec. It reaches in 39 sec the point Cho reaches in 47.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'NsqXCO0ADwM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '67f4aaa58e277405ee452c0d512ef8b360f0801395141aad4de61fe392b9c3b8'
  AND SHA2(n.note, 256) = 'a7a4360673ca85122fac95c3aa2b7d60e28269315c560c594a1657251c551715';

-- mv3-excerpt 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Side by side with Fedorova',
    n.note_en = 'It passes the same points 1 to 2 sec from Fedorova and closes with her on the final chord. At 1 min 19 sec it is 11 sec longer than Yuja Wang.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YviN1tuXbzc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3d8bf5b503595c2fd69df8840be9969dd55236829ab2d40d5554739129cf47f4'
  AND SHA2(n.note, 256) = '8e6c662192d72a49bd75a80d55fde46026051486517422f7b6c2001c4eefe5fc';

-- mv3-excerpt 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Loud playing up front',
    n.note_en = 'It plays loud in the first half of the passage, then reaches the same points as Cho later on. It reaches the final chord 9 sec later than Yunchan Lim.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'rEGOihjqO9w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1fa774e527071a03d2b50a348d193e93fd5f6a21b54afab5e37c6817f5349e08'
  AND SHA2(n.note, 256) = 'b4b1c7750b0bbf363e5610a1a2403762c88cf7311ac70c41c10dd20e81f15dd8';

-- mv3-excerpt 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Yuja Wang',
    n.note_en = 'It passes the same points 1 to 2 sec from Yuja Wang. It reaches the final chord in 1 min 10 sec, 9 sec sooner than Cho.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'IWZR9be0Fgc'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '72febc0d19405224d8596f9b7f9f4371a90a8b487710640242bef75724b8f3e7'
  AND SHA2(n.note, 256) = 'f95939a576f1de38d76356e7b9a008490174151e7202f0c9f82bfbbe594d4f58';

-- mv3-excerpt 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A broad middle',
    n.note_en = 'It takes the middle broadly and reaches the same point about 3 sec after Zimerman. It reaches the final chord at about 1 min 20 sec, 12 sec longer than Yuja Wang.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'bj7MPRG7Zn0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f99a7b25d82010364156273d69815e72103a6dbc4de8bdf392deac95c6ef7455'
  AND SHA2(n.note, 256) = 'b87f5ae08f3e80a73fc950dd638e0b22dcaa3f771f07269ed09e9df51fe1fda3';

-- mv3-excerpt 짐머만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Slowing at the end',
    n.note_en = 'In the middle it runs about 3 sec ahead of Trifonov, then slows before the final chord. It takes about 1 min 18 sec until the sound dies away.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w3g-q6G7f5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'daf39be34202359cf1a6556ebb45855e6b4e09ea2fac30268d2929482b344333'
  AND SHA2(n.note, 256) = '7fd004cb7b098a4d7c67a640038e8597b6cfa7986b61bec7edc95063815d72d4';

-- mv3-excerpt 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Hurrying Yuja Wang, broad Trifonov',
    fp.note_en = 'Yuja Wang finishes the same passage in 1 min 8 sec, Trifonov in about 1 min 20 sec. In the middle section Trifonov takes 5 sec more.'
WHERE s.piece_id = 225 AND s.sector_key = 'mv3-excerpt'
  AND SHA2(fp.title, 256) = '06d456ba07973594b3e26333a28020d4e077cf585614beccb6afed33f4b90ad5'
  AND SHA2(fp.note, 256) = '2219d14a644108646180ba0b1ede2de22d87f6b994daf3a92fc96c3a52de8bc7';
