-- 베토벤 피아노 소나타 8번 「비창」(작품 79) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-79/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 21줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The passage that closes the recapitulation of the first movement. The closing theme, now back in C minor, begins quietly and stops on a diminished-seventh chord under a fermata, and then the Grave of the introduction returns in the coda. The performances differ in **how long they pause after the last chord**: from the diminished-seventh chord to the coda takes from 5 to 10 sec.'
WHERE piece_id = 79 AND sector_key = 'mv1-recap-closing'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '40ca106ddd5c96ff0c676dab7881a53e1bcb83a4e05c6afbf3c88a54a2bd708c';

-- mv1-recap-closing 백건우
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An even pace to the close',
    n.note_en = 'It takes the closing theme at the same pace as Cho. From the last diminished-seventh chord to the coda it takes about 7 sec, about 3 sec shorter than Cho.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv1-recap-closing'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TqtdehDHz_4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ed66a0373cb1a05e1f11eeeeb2129145d929463342c4368f05f72bc7585a9f2a'
  AND SHA2(n.note, 256) = '140d80b493b89dccb4c37616a9adff119c4d855510ae0c7ab05bddce8d9eae90';

-- mv1-recap-closing 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A drawn-out closing theme',
    n.note_en = 'It draws out the closing theme about 3 sec longer than Paik. The pause after the last diminished-seventh chord is similar for both.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv1-recap-closing'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-Vn0imk60CA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '82a74bc1e0762fef9ad560a461d2d8740fbe4e1fc14e3b542cd0aee77cbb60b6'
  AND SHA2(n.note, 256) = 'e43939364c3c6eebf14515df98948778da8449abde1df7603146df8c1875875e';

-- mv1-recap-closing 아슈케나지
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A spacious close and pause',
    n.note_en = 'It takes the closing theme about 3 sec longer than Lisitsa, and after the last diminished-seventh chord it waits about 3 sec longer too.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv1-recap-closing'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '_deujLjHAk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9dd7d87129625cf489738357fff827f7e9ffa98e99057dd4576f28de9763da3f'
  AND SHA2(n.note, 256) = '70e53d6095c27961c85414676c36d313982734eedad2e98be0114f9bb6a59e04';

-- mv1-recap-closing 리시차
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Straight on to the coda',
    n.note_en = 'Of the five, it moves on to the coda the soonest. The closing theme is about 4 sec shorter than Barenboim''s, and the pause after the last chord is about half of Cho''s.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv1-recap-closing'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qO8yfBLNVjU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a71eb9bb9a017cedf057c4921d1769a19e3cedb67c03e57f4d6841c1525562f3'
  AND SHA2(n.note, 256) = 'f320571bf842c7563b53bd6cca6913c929b91adeae7a40462bcce9d60ebfc572';

-- mv1-recap-closing 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long fermata',
    n.note_en = 'From the last diminished-seventh chord to the coda it takes about 10 sec, about twice as long as Lisitsa. Its pace through the closing theme is the same as Paik''s.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv1-recap-closing'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '8bkh6jHNCsk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1f5de7df79c816dd902c55ce1515aa3d6dfff7ac967909f11fd0228437245030'
  AND SHA2(n.note, 256) = 'dafe0d0acd508aeca73b3cc39f2eabff667dfa09e0c00325a8da4ec8f2e0224a';

-- mv1-recap-closing 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Cho who waits, Lisitsa who moves on',
    fp.note_en = 'From the last diminished-seventh chord to the coda, Cho takes about 5 sec longer than Lisitsa. Before that, the two take the closing theme at a similar pace.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv1-recap-closing'
  AND SHA2(fp.title, 256) = '8e0874fae8abb4500198d7141490c07e4ad0e25d0e18d9a5c248c03c4ea5ef26'
  AND SHA2(fp.note, 256) = '2b1fb99a01c1b4714b8f7336ca92556b5ef486d2ababb82c903a6496695eade1';

UPDATE performance_sectors
SET description_en = 'The whole second movement, Adagio cantabile. The A♭ major theme is heard three times, with passages in F minor and A♭ minor in between. At the end the theme returns over a triplet accompaniment. The performances differ widely in **tempo**: from the first note to the last chord takes from 4 min 33 sec to 5 min 26 sec.'
WHERE piece_id = 79 AND sector_key = 'mv2-adagio'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '4e067c58e3b267effcd0e06646d55852246b16ae9bc1af9dbdcc1e756318cee1';

-- mv2-adagio 백건우
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A briskly finished Adagio',
    n.note_en = 'At 4 min 33 sec it is, together with Lisitsa, the shortest. It moves through the F minor passage about 10 sec faster than Barenboim.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv2-adagio'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TqtdehDHz_4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '573328716ee6181e938ed6def9a6a531e8bb79c960da3e9c74971694c01d1737'
  AND SHA2(n.note, 256) = '68ce7e41b8be432561524feabc8811c9e164ce357db39af3b4db63d73ceca6e9';

-- mv2-adagio 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long F minor passage',
    n.note_en = 'It takes the F minor passage about 10 sec longer than Paik. It sings the opening theme about 6 sec shorter than Cho, and the whole movement takes 5 min 1 sec.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv2-adagio'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-Vn0imk60CA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3c7b1db0388582ca396b7e755a091f8138d77c744a6c7f68a41bd2403eed64e6'
  AND SHA2(n.note, 256) = '0135a044fa51aaa62fcdbdf78a71f48c88aa239cb143e35328595e88f8c4c89a';

-- mv2-adagio 아슈케나지
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest Adagio',
    n.note_en = 'At 5 min 26 sec it is the longest of the five. After the theme returns for the last time, it takes about 16 sec more than Cho.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv2-adagio'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '_deujLjHAk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '29c00dd1b91256705c53ba003d74cec0005d877f438f47c590ce9f088f0394c7'
  AND SHA2(n.note, 256) = '6cc420b3a239bc755ac928bf0e12365ef799cae3fa1e9d11ff1cab3f8ff5932f';

-- mv2-adagio 리시차
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A brisk minor-key passage',
    n.note_en = 'It moves through the A♭ minor passage the fastest of the five. The whole movement takes 4 min 35 sec, close to Paik.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv2-adagio'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qO8yfBLNVjU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9fe9d106b930ef9ce08291dac8ceec75711b16ec406816155d608e31c6cf5f7f'
  AND SHA2(n.note, 256) = '3d591fe90b62ed197c8dcd8297cd776d4e02c4604e9bf12e15b846855921cb8b';

-- mv2-adagio 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long-sung opening theme',
    n.note_en = 'It sings the opening theme the longest of the five, about 11 sec longer than Paik. The whole movement takes 5 min 7 sec.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv2-adagio'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '8bkh6jHNCsk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9330f326b6b4e207cc01f665e46efdfc3f6412d88daa293d23e9252ce97f9f85'
  AND SHA2(n.note, 256) = '4b483d0a759c915a31c7f369d021cdb49c9afad144b653548eb541ee13493742';

-- mv2-adagio 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Short Paik, slow Ashkenazy',
    fp.note_en = 'Ashkenazy plays about 53 sec longer than Paik. About 25 sec of that gap comes after the theme returns for the last time.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv2-adagio'
  AND SHA2(fp.title, 256) = '2455a29c09f9bacb50b0d5a57aef4a0f7febae4005a98d0aa33227c094e076eb'
  AND SHA2(fp.note, 256) = '3dd632ed74695dfa2bd638cf06d64b0fc79b47b08f45c6fdba5b28921df0880b';

UPDATE performance_sectors
SET description_en = 'The whole third movement, a Rondo (Allegro, C minor). Between the four statements of the rondo theme come a second theme in E♭ major and a passage in A♭ major, and the coda drives home in C minor. The performances differ in **tempo**: from the first note to the last chord takes from 4 min 10 sec to 4 min 46 sec.'
WHERE piece_id = 79 AND sector_key = 'mv3-rondo'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '0a80326a00c14ed0c030875800f182ff860871c5a065444149d9d67695a5edc7';

-- mv3-rondo 백건우
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The most relaxed Rondo',
    n.note_en = 'At 4 min 46 sec it is the longest of the five. It takes about 10 sec more than Barenboim to reach the A♭ major passage.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv3-rondo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TqtdehDHz_4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '46740c3aa5482409e69b1f3143a994c2b53fef18df69489122192cb1a1c82f6d'
  AND SHA2(n.note, 256) = '8b62cecb8da99d42f78632ace3d48e48dc80e820c2557cebfd03f5946d9b602e';

-- mv3-rondo 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A Rondo level with Cho''s',
    n.note_en = 'At 4 min 28 sec its pace is almost the same as Cho''s. It is about 18 sec longer than Lisitsa.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv3-rondo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-Vn0imk60CA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8c92014a518fac413230815f1fd30e9735eae1de360da5ee403d52aeae6fcb54'
  AND SHA2(n.note, 256) = 'd29a3ffbeba2edd7053bf5283bfa7e5489864a732ece9a86637fa7686f0fd9a2';

-- mv3-rondo 아슈케나지
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried pace',
    n.note_en = 'At 4 min 38 sec it is the second longest after Paik. It is about 28 sec longer than Lisitsa.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv3-rondo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '_deujLjHAk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b68387beb99815d1e5705d1a081724732f166383566fe18a2041a90e1e2b8769'
  AND SHA2(n.note, 256) = '0c53e9b8ffd11557862ca77b8922350fcdfc93424fb6f79bc63ebd73efe0c51d';

-- mv3-rondo 리시차
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The fastest Rondo',
    n.note_en = 'At 4 min 10 sec it is the fastest of the five. After the A♭ major passage it is about 8 sec shorter than Cho and about 16 sec shorter than Paik.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv3-rondo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qO8yfBLNVjU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '76ec47a140f1b8e71f35f6da5b19d6e71e3641ccbf93981e2315f41fc7e36abf'
  AND SHA2(n.note, 256) = 'be52af3fc6fdadd7ff99484468cd9e49c9ebb0b5c9e1630a2a9f9f93a96e67ff';

-- mv3-rondo 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A Rondo that keeps moving',
    n.note_en = 'At 4 min 25 sec it is almost the same as Barenboim. It is about 20 sec shorter than Paik.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv3-rondo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '8bkh6jHNCsk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5eb359a677fbbcd066805dbe6a7b913aec97527a517a10d7bd69d75cbc6f6cf9'
  AND SHA2(n.note, 256) = 'e21df88efc17a442a3dfacf08af7e89b880d61c5f04c9bd2fa65da981400871f';

-- mv3-rondo 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Lisitsa, relaxed Paik',
    fp.note_en = 'Paik plays about 36 sec longer than Lisitsa. About 16 sec of that gap opens up before the A♭ major passage.'
WHERE s.piece_id = 79 AND s.sector_key = 'mv3-rondo'
  AND SHA2(fp.title, 256) = '3570fd778eb9d5efe4d0ce4d2f6f9aaf3a05150df8648b2aad332a5cfd93847c'
  AND SHA2(fp.note, 256) = '5e82380870e5f30a9b2a00ded7d3d3f9102b8072fc5fe199979cc097fffe0f2a';
