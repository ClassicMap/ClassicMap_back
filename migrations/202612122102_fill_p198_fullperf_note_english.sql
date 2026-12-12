-- 드보르자크 첼로 협주곡 B단조(작품 198) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR(#179)의 fullperf-2026-12-12-198/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 24줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The orchestral introduction that opens the first movement. The clarinets quietly bring in the B minor first theme, the orchestra builds into a big tutti, and then it grows quiet again. The cello has not yet entered, so the six performances differ by conductor and orchestra. They split on **how long the big tutti lasts**, from 45 sec to 50 sec, and take 1 min 58 sec to 2 min 8 sec to the end of the passage.'
WHERE piece_id = 198 AND sector_key = 'mv1-allegro'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'a438b91ceb604b9747a6e9585590ec277192b51fb2035c4c269dccc17fe4d3cc';

-- mv1-allegro 로스트로포비치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A big tutti that ends early',
    n.note_en = 'It holds the big tutti for 45 sec, 5 sec shorter than Moser. It reaches the end of the passage in 1 min 58 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'gvYZ9Npy-DQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5db53cb9977d6d2e9377bd4e8824896bc358eb28f5367f5c5a4b92447be37ea1'
  AND SHA2(n.note, 256) = 'ece191ce727f8e0cb1d2551af4923d359d2eea23706af3398eae1bf573ff7dd6';

-- mv1-allegro 문태국
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An introduction like Yo-Yo Ma''s',
    n.note_en = 'The big tutti lasts 47 sec, about the same as Yo-Yo Ma. It reaches the end of the passage in 2 min 1 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RPYCKewOv_s'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '434eceaf37c057d1ba2201cbdfe0396f86fced16c27671c895cae83d2fee1cde'
  AND SHA2(n.note, 256) = '1887cde7f3e98e5d598d05d9cdf5346cc5ecc9a34edd8ba9dc74fbf87ae2ed36';

-- mv1-allegro 요요 마
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An introduction at an even pace',
    n.note_en = 'It takes 31 sec to start building, and the big tutti lasts 47 sec. Both are within 1 sec of Taeguk Mun.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '190faUQ7xJg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '87c0628630c062e1bab42fdd98133a727d55acbc8f4cb82ef863078f800a5702'
  AND SHA2(n.note, 256) = 'cb7263e66a6dfe97de02857d4078e69eff7d62a3f24d34e3f92a8ee73ec3e529';

-- mv1-allegro 마이스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An introduction that builds early',
    n.note_en = 'It starts building at 29 sec, about 2 sec earlier than Ferrández. The big tutti lasts 48 sec, about the same as Ferrández.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'm1Ry8orGX78'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6e850a946424f26b1c56bfa09e60cbbaceff94124c525c6ccc5aa423a85d55e2'
  AND SHA2(n.note, 256) = 'abadae56846d6c9f38a90daa6084805067722806e2fb38c318333cfe5c0786be';

-- mv1-allegro 페란데스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An introduction that builds late',
    n.note_en = 'It starts building at 32 sec, about 2 sec later than Maisky. It reaches the end of the passage in 2 min 6 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1-YiERbdGsQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3a60fb51b27f8ab31c84a33f8ccdb93dd89a610bc7765dacd418d4db5e71325b'
  AND SHA2(n.note, 256) = '345463488659bbeba9a0bc29726b2dcdd68bd535c926a6995379d2ba02ec32b0';

-- mv1-allegro 모저
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A big tutti held long',
    n.note_en = 'It holds the big tutti for 50 sec, 5 sec longer than Rostropovich. It reaches the end of the passage in 2 min 8 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-cZhbxnkxaU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fb40bccdb64e467d7efec680b22e437ef93109e815fabb1fe8d18de1189cf302'
  AND SHA2(n.note, 256) = '48c181e490c0025cd169bea675ff00a6acf1be367286c9525815def17bd6e2b9';

-- mv1-allegro 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Rostropovich''s short tutti, Moser''s long tutti',
    fp.note_en = 'Moser holds the big tutti 5 sec longer. To the end of the passage Moser is also 10 sec longer.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv1-allegro'
  AND SHA2(fp.title, 256) = '8c290abc0fd11a2e5df3832fd893fc0e352cfcf7b02c5fff53f4260ed543a50d'
  AND SHA2(fp.note, 256) = '60a5790cf95e545a13504cf21646c4ae9a92c5fb3e1d8882e272c68bb7d33822';

UPDATE performance_sectors
SET description_en = 'The opening of the second movement. The woodwinds quietly open the G major first theme and the cello takes it up and sings it. It grows deeply quiet once, swells again, and ends just before the orchestra bursts out loudly in G minor. Each performance sings at its own **pace**: from 2 min 35 sec to 2 min 51 sec to the end of the passage.'
WHERE piece_id = 198 AND sector_key = 'mv2-adagio-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'dadac207e0b37b818a8c65dd925cf9c4c6dbf15cf7f152a6c6063c9a9960841c';

-- mv2-adagio-opening 로스트로포비치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A quiet stretch that lingers',
    n.note_en = 'From growing quiet to swelling again takes 19 sec, about the same as Ferrández. It reaches the end of the passage in 2 min 41 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'gvYZ9Npy-DQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '272d494fa7acfedc5bb941a65ea0aa82e2b5754828abe1c6969a625654327f85'
  AND SHA2(n.note, 256) = '3cf7e627ea5dc5a1b5c96d8209d08247c45c8d0af3fc3346c4059da0e831ca6f';

-- mv2-adagio-opening 문태국
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A short quiet stretch',
    n.note_en = 'The quiet stretch lasts 15 sec, about 4 sec shorter than Rostropovich. It reaches the end of the passage in 2 min 36 sec, about the same as Maisky.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RPYCKewOv_s'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b61c36f8486ee595b45239765eafde7ba1b2d3ce9b13de2113dd849e59ffb6a9'
  AND SHA2(n.note, 256) = '7b391034a383015c1b10602b0601eb45b6a9fd19c73b1acc7f66eef898573b3e';

-- mv2-adagio-opening 요요 마
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An Adagio at an even pace',
    n.note_en = 'It takes 89 sec to grow quiet and 16 sec more to swell again. It reaches the end of the passage in 2 min 43 sec, 2 sec off Rostropovich.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '190faUQ7xJg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c74f529f92cabff1d97fe6bf440bde71b3d41d09ad4bfbf112307749361659ed'
  AND SHA2(n.note, 256) = 'ce6225a797973d4dc3214fd28190798889888cc8b566a3d4de495d3188be7a90';

-- mv2-adagio-opening 마이스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A song that moves forward',
    n.note_en = 'From the start to growing quiet takes 85 sec, about 10 sec shorter than Moser. It reaches the end of the passage in 2 min 35 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'm1Ry8orGX78'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7dc3b75ac15c15b16c0ee1d71f1680e293d15b9beb155c0a3d3c113c9871e83e'
  AND SHA2(n.note, 256) = 'e79d3717c3e954ade05e9d31e68752a5e8a38a90014459a4018315d1c1ebbf4a';

-- mv2-adagio-opening 페란데스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An Adagio that closes unhurried',
    n.note_en = 'After swelling again it takes 61 sec to the end, 7 sec longer than Taeguk Mun. The whole passage lasts 2 min 51 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1-YiERbdGsQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '02b6b675a34fb8c9e6ae89d63ad3b577dbf7fcbc2546842d7c0acb249e980790'
  AND SHA2(n.note, 256) = 'daa818fa42e2b7026ae746e0660b42cf9849558914643323a47b361709b04112';

-- mv2-adagio-opening 모저
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The most unhurried first theme',
    n.note_en = 'From the start to growing quiet takes 95 sec, the longest of the six. It reaches the end of the passage in 2 min 51 sec, the same as Ferrández.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-cZhbxnkxaU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e1a976e426f6ebaa306b12523eb0c36389299077f12d89efdfd99b9676f85a10'
  AND SHA2(n.note, 256) = '0d604046891d98dfa5413e7a68e901b67c51e9e36bc60181c39a271508ad831a';

-- mv2-adagio-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Maisky pressing on, Moser unhurried',
    fp.note_en = 'Moser takes about 10 sec longer to grow quiet. To the end of the passage the gap is 16 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv2-adagio-opening'
  AND SHA2(fp.title, 256) = 'f0ac6b86e34fe7207d4d9e0e3f82a7722cdb3a575849ac910e81706c1b0cedb6'
  AND SHA2(fp.note, 256) = '6448cf31aa4c5108ec59aeb80c8ec4bf5f44fd2d76b3882f3f3efaee0cec0591';

UPDATE performance_sectors
SET description_en = 'The opening of the third-movement finale. The quiet introduction builds, the cello presents the rondo theme forcefully, and the orchestra answers loudly. The performances differ in **pace**: from 1 min 55 sec to 2 min 9 sec to the end of the passage.'
WHERE piece_id = 198 AND sector_key = 'mv3-finale-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '6487a43e43d3728481d36c1b082c2d962542ddc11279845a4463957de904a69c';

-- mv3-finale-opening 로스트로포비치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Maisky',
    n.note_en = 'From the start of the build to the next build takes 68 sec, about the same as Maisky. It reaches the end of the passage in 2 min 1 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'gvYZ9Npy-DQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '24b9293b3cc7c0445d7676472e44097106ceced7fc1d8867e2f809e76334b853'
  AND SHA2(n.note, 256) = 'a5c0375472d9a2aefff31c5a54e6b59201699659f269414fc07d61926f2d1e94';

-- mv3-finale-opening 문태국
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Rostropovich',
    n.note_en = 'It takes 19 sec to start building, then 67 sec to the next build. Both are about the same as Rostropovich.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RPYCKewOv_s'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '381b1d92628209cc4aaacab34cb5701a15bcbaa088baf8f0124f8e12ea124977'
  AND SHA2(n.note, 256) = '563102ff17b614c2c15dd63626779304f5b61117f88ba11b5c26c77d16860383';

-- mv3-finale-opening 요요 마
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale that drives straight on',
    n.note_en = 'From the start of the build to the next build takes 64 sec, about 7 sec shorter than Moser. It reaches the end of the passage in 1 min 55 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '190faUQ7xJg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1ed245eb23c84e2510b0fb18d02738b1e9944cc12b6aed0be668233cf071acf9'
  AND SHA2(n.note, 256) = '22f2b042a076b9af98883b85aacc5fa7b622acc7a439cff0bf77c552e2ed8c7c';

-- mv3-finale-opening 마이스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale at an even pace',
    n.note_en = 'After the second build it takes 35 sec to the end, the same as Rostropovich. The whole passage lasts 2 min 1 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'm1Ry8orGX78'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd4e29c736a07f3940c7c37499493409f23c47bd6cfff6cb47de984e976a62240'
  AND SHA2(n.note, 256) = '6886403e823b1bb9929733abcd2c2e357f559ef22dc742a377046a82e5bae9a4';

-- mv3-finale-opening 페란데스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale like Yo-Yo Ma''s',
    n.note_en = 'It takes 64 sec to the next build, about the same as Yo-Yo Ma. It reaches the end of the passage in 1 min 55 sec, 14 sec shorter than Moser.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1-YiERbdGsQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '10711fcd9acecf36eb339d67d63033b704415d6a5f30317d98e7b26a49f4080b'
  AND SHA2(n.note, 256) = 'af7363e1e60a9dce24789973521bbeeec674cec824c156633c95d9acf2d61667';

-- mv3-finale-opening 모저
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The most spacious finale',
    n.note_en = 'From the start of the build to the next build takes 71 sec, the longest of the six. It reaches the end of the passage in 2 min 9 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-cZhbxnkxaU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '31103ff0c29742cadee6a23674b55116fcdfaf89bca0b3a87d0a1f8b69000852'
  AND SHA2(n.note, 256) = 'fbd2edec463b2642682e1c2569e95584e1679e813ac989a512ce06c7eae5880f';

-- mv3-finale-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Yo-Yo Ma driving on, Moser spacious',
    fp.note_en = 'From the start of the build to the next build, Moser takes about 7 sec longer. To the end of the passage the gap is 14 sec.'
WHERE s.piece_id = 198 AND s.sector_key = 'mv3-finale-opening'
  AND SHA2(fp.title, 256) = '33fa82d74de17abd7e158020349199be5d5c4e0ba79653fd1e6cc66cfe98050d'
  AND SHA2(fp.note, 256) = '9593319e79204d9d9b2724f32ef8f0c5e88e52a25c67c8a744cc5ed3e1129a99';
