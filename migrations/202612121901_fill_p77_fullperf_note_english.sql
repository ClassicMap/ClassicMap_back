-- 베토벤 교향곡 3번 「영웅」(작품 77) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-77/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 30줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The first 44 bars of the first movement of the "Eroica." The full orchestra strikes two loud (f) E♭ chords, then the cellos quietly (p) bring in the theme, which slips aside to C♯ in the seventh bar. Accents (sf) pile up until the full orchestra sounds the theme very loudly (ff) at bar 37. The six performances cover **the same 44 bars in 51 to 58 sec**.'
WHERE piece_id = 77 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '2d00ba709fc8e625e96ca49d5c52d8f6349d35e23c06675be6f0d702f1f7da30';

-- mv1-opening 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Building the 44 bars at leisure',
    n.note_en = '58 sec to the end of the passage, 7 sec longer than Herreweghe. From where it starts growing to the end takes 32 sec, about 4 sec longer than Herreweghe.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-hO9iiy5zGQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f16ca0820549a872e3d8fbe0f095ab7dbed15fa2f6a4887a1b20542714c12d50'
  AND SHA2(n.note, 256) = '82dba59718ada5950713efa8ee3230e650b6593f126a8d8327047679eb8df727';

-- mv1-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Close to Haitink''s pace',
    n.note_en = '56 sec to the end of the passage, 3 sec longer than Jansons. From where it starts growing to the end takes 31 sec, almost the same as Haitink.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RkP33esCi5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'aa3e5f0e85e881ff11638f1c56210205ee7963c6330f5d1b5d5ae778c3f6bb7e'
  AND SHA2(n.note, 256) = '0c9cc977c5b89db4e9907003f35bf73cd5d9a18749fc156f83d430179feb89a0';

-- mv1-opening 카라얀(옛 1악장 하이라이트)
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An opening 5 sec shorter than Bernstein',
    n.note_en = '51 sec to the end of the passage, almost the same as Herreweghe. From the quiet turn to growing again takes 18 sec, 3 sec shorter than Haitink.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'jrlAyokyKGU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9271d35a743cf816673ffc77a81afcec66a1bf13bdd47a750e5164d8d01f5483'
  AND SHA2(n.note, 256) = 'b9f88b011a7dda0fae9f37197e0051d1478c2dad5dddccb50dc4abc53d9bd9ad';

-- mv1-opening 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A middle pace among the six',
    n.note_en = '53 sec to the end of the passage, 5 sec shorter than Haitink. From the quiet turn to growing again takes 20 sec, within 1 sec of Bernstein.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-LzmsGVvqJ8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '80a5150cece18783204fdb0c0149996cd3b66465889c6089e53a046c4f4168cb'
  AND SHA2(n.note, 256) = 'fd9895488ece2cb4f405e42836524764e3ebe2e12fe6c4a9019d0e92d04e3446';

-- mv1-opening 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Side by side with Herreweghe',
    n.note_en = '52 sec to the end of the passage, 1 sec apart from Herreweghe. From where it starts growing to the end takes 28 sec, 3 sec shorter than Bernstein.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'udSKnFutySs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b27f47014884881736ce4fe541e96268dc1d1f6ad8671a32fd2cb39afbb304ef'
  AND SHA2(n.note, 256) = 'b625b8070a03d9af9be9041f219f42084e0dfa009a7183a162c52cfc7b6918b3';

-- mv1-opening 헤레베허
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '7 sec quicker than Haitink',
    n.note_en = '51 sec to the end of the passage, 7 sec shorter than Haitink. From the quiet turn to growing again takes 19 sec, almost the same as Abbado.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'kwRVR-TmKYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4ea773195c11b228c419f63b0940833da64ecac8c52e0aa5d69fef730bda4f10'
  AND SHA2(n.note, 256) = 'c31f160af5b6d1daf00c9f78c272f50509679cc13820beaac9ed83a4c9a0eea5';

-- mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Haitink, quick Herreweghe',
    fp.note_en = 'Haitink covers the same 44 bars in 58 sec, Herreweghe in 51 sec. About 4 sec of the gap opens after the music starts growing.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = '7548aba890ff27ce14bbbb8357ad027131797fb6a053dcec50567e316796c599'
  AND SHA2(fp.note, 256) = '8d08768b28ce503e5d983f943ed4d45819526344235e8a693f4889810d6feaa1';

UPDATE performance_sectors
SET description_en = 'The opening of the "Eroica" second movement, the funeral march. The first violins present the C minor march theme under their breath, while short grace notes in the double basses support it like a drum. The oboe soon takes up the same theme. The passage rises once to a loud peak, settles quietly, and ends just before the music grows loud again. The performances differ widely in **pace**: from 1 min 34 sec to 2 min 16 sec to the end of the passage.'
WHERE piece_id = 77 AND sector_key = 'mv2-marcia-funebre'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '3994e72a64975052708a916dbd817023472a21bd42be5e5e0e541a8a4310cebf';

-- mv2-marcia-funebre 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A march with a heavy tread',
    n.note_en = '2 min 16 sec to the end of the passage, the longest of the six. It is 42 sec longer than Jansons.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RkP33esCi5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b2f0bfa4d7397e057ee5ef4377f36371d977df4e896026ff620a65abe21d3b92'
  AND SHA2(n.note, 256) = 'a78067dee3b6fab3bb038732032a6f2dab148175f4bfb063324b5c63d6311e13';

-- mv2-marcia-funebre 카라얀(옛 2악장 하이라이트)
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A march in step with Abbado',
    n.note_en = '2 min 1 sec to the end of the passage, 15 sec shorter than Bernstein. From the first growth to growing again takes 46 sec, within 1 sec of Abbado.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'MwmupVj_qxg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1196c6a557ab35b652f7cea83b76799dfae968d871523ac686b09865e3077538'
  AND SHA2(n.note, 256) = 'ff8e15dde140bd4df1e833bfb5e7d3469d215f92d52f67aef2ee3bb693cb56f0';

-- mv2-marcia-funebre 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A march alongside Karajan',
    n.note_en = '20 sec until it starts growing and 45 sec until it grows again, each within 1 sec of Karajan. The whole passage is 2 sec shorter than Karajan''s.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'udSKnFutySs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd8181ede4764fe7fda11515298ffd503a644169713c0ed155f9cd37c4d2d8e12'
  AND SHA2(n.note, 256) = '7664e2ab2f19b00f3a482bb4f47c2dd4d083b6be8e929a8eda7121998c283810';

-- mv2-marcia-funebre 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A march 15 sec shorter than Abbado',
    n.note_en = '1 min 44 sec to the end of the passage, 15 sec shorter than Abbado. From the first growth to growing again takes 40 sec, 5 sec shorter than Abbado.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-hO9iiy5zGQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '65478f948df2bef2087258d166567ded2c839db7a34afe80160ce55083b1282d'
  AND SHA2(n.note, 256) = '50a3af6ef3de2087e6d110b0f5219ad5ae032d4045408617c69ffb774b9ff7bd';

-- mv2-marcia-funebre 헤레베허
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Close to Jansons'' pace',
    n.note_en = '1 min 37 sec to the end of the passage, 3 sec apart from Jansons. It is 39 sec shorter than Bernstein.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'kwRVR-TmKYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '836a26c3306b7f8dd3689b6ddeb7830e0facd9d0ce62d3c7b9af8e8d0e33f9fa'
  AND SHA2(n.note, 256) = 'a9d76ba1982d7342e2e9a995290d6a9c853658e2c1b42dac8418ae707752e1ba';

-- mv2-marcia-funebre 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The quickest march',
    n.note_en = '1 min 34 sec to the end of the passage, 42 sec shorter than Bernstein. From the first growth to growing again takes 35 sec, 5 sec shorter than Haitink.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-LzmsGVvqJ8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ba78630724a022997778cdf95d4b8074b06d99dfe2b1d0479a44081e03e20006'
  AND SHA2(n.note, 256) = '2c1caff9ceb644b14ac54cdf4d82702f987d08c9de18d97cbbf171c5ae70cfc0';

-- mv2-marcia-funebre 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Heavy Bernstein, quick Jansons',
    fp.note_en = 'Bernstein takes 2 min 16 sec over the same passage, Jansons 1 min 34 sec. 22 sec of that gap opens after the music starts growing again.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv2-marcia-funebre'
  AND SHA2(fp.title, 256) = 'fbe6ae6c5e7c89553ce002090e2ebb9d99b687835d12b2b11e62b690b4642c65'
  AND SHA2(fp.note, 256) = '6c1f9c9e86c1f48d0563c428c61f2103c3ad9289739d3620b25ad447696cb3f6';

UPDATE performance_sectors
SET description_en = 'The opening of the third-movement Scherzo. The strings tick off a fast triple time very quietly, and the oboe adds a short theme. After a long quiet stretch the full orchestra bursts out loudly for the first time, and the passage ends where the sound drops back. The performances differ in **how long they take from the first slight growth to that first loud burst**: from 43 sec to 48 sec.'
WHERE piece_id = 77 AND sector_key = 'mv3-scherzo-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '375a7b88c8a1e257d0517cd0177b07bbb58735865e5e28ddd5aeeaf2330f2014';

-- mv3-scherzo-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried quiet stretch',
    n.note_en = 'From where it starts growing to the first loud burst takes 48 sec, about 5 sec longer than Abbado. After the burst it takes 23 sec to the end of the passage, almost the same as Haitink.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RkP33esCi5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6895c285409c1b3dc293afb146a8905c458a8fa512e661db00d0ea714a36a816'
  AND SHA2(n.note, 256) = '771a6844abcd10373ade89e6ee5b536dd566909d13996d71be6a915f87108a9a';

-- mv3-scherzo-opening 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A scherzo at a middle pace',
    n.note_en = '46 sec from the first growth to the first loud burst, about 1 sec longer than Jansons. After the burst it takes 23 sec to the end of the passage, almost the same as Jansons.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-hO9iiy5zGQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '161b7936e16cb2ee56e1ddb72df8f889b65fe05eccebda259082a4bf021001db'
  AND SHA2(n.note, 256) = '8efb3b43f5ae227e1f271e39670239b28f7bf3bfdbf203d7a4f80148d3929220';

-- mv3-scherzo-opening 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'First tutti 3 sec sooner',
    n.note_en = '45 sec from the first growth to the first loud burst, about 3 sec shorter than Bernstein. From the burst to the end it is almost the same as Haitink.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-LzmsGVvqJ8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '28e6489db8e35ffb24bea5ae0bf6732ed95dbd3e890843182bb8c800a826409b'
  AND SHA2(n.note, 256) = '6e81a35f585fe4feba4a146d944e680dad8c467f16fa82d23a366aacc26fda15';

-- mv3-scherzo-opening 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Same pace as Herreweghe',
    n.note_en = '43 sec from the first growth to the first loud burst, almost the same as Herreweghe. That is about 5 sec shorter than Bernstein.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'udSKnFutySs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0a2af76f843cbf8cf305baaf68ee4cdd0fd47b7da98c73f44bec674ae5cbaf31'
  AND SHA2(n.note, 256) = 'c41e71a4abbf8b5fba61b129e4b4975491a8bce68370d59dae9652c2b9ce3860';

-- mv3-scherzo-opening 헤레베허
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A quiet stretch 4 sec quicker',
    n.note_en = '44 sec from the first growth to the first loud burst, about 4 sec shorter than Bernstein. After the burst it takes 22 sec to the end of the passage, about 1 sec shorter than Haitink.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'kwRVR-TmKYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e2db2a10a70a6bc96e2bb4f10ade79e1020cfde7c8fb8c4f9ee6d8d31575fc9d'
  AND SHA2(n.note, 256) = '9c16e37b28e10b5e549bb05b1682f2ce804570db2f7d63474bbd770abd5f6098';

-- mv3-scherzo-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Bernstein, quick Abbado',
    fp.note_en = 'From the first growth to the first loud burst Bernstein takes 48 sec, Abbado 43 sec. After the burst both take about 23 sec to the end of the passage.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv3-scherzo-opening'
  AND SHA2(fp.title, 256) = '4b1e2d13e7e84bbe6948abe65b154e951250d80e5abb48db1bfac0df6871e905'
  AND SHA2(fp.note, 256) = '00f1d979f3e90a50c9bd17f91fbcf0d7917ca171fd2cc71f2c3bccdf98a87b80';

UPDATE performance_sectors
SET description_en = 'The opening of the "Eroica" finale. After a fast rushing descent in the strings, the strings quietly present the bass theme pizzicato, then add voices on top of it one by one. The performances differ slightly in **how they carry the theme forward**: from 1 min 6 sec to 1 min 11 sec to the end of the passage.'
WHERE piece_id = 77 AND sector_key = 'mv4-finale-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '37c0fc75f00edf034b7c8005be94d7c910cdd58e67686dd9a8248da6aa797547';

-- mv4-finale-opening 헤레베허
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The longest-drawn bass theme',
    n.note_en = 'From the quiet turn to growing again takes 25 sec, about 3 sec longer than Abbado. The whole passage takes 1 min 11 sec.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'kwRVR-TmKYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5cc61dd3d429fcaa22f02760d9dcd5689c54b15cd09b2123b58bc9e99cebca54'
  AND SHA2(n.note, 256) = '8d9f53593e97f2164f4fca56fa7d52d0e15c58f9d8f34f34cecf73603712ecad';

-- mv4-finale-opening 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale 5 sec shorter than Herreweghe',
    n.note_en = '1 min 6 sec to the end of the passage, 5 sec shorter than Herreweghe. From the quiet turn to growing again takes 21 sec, within 1 sec of Bernstein.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-LzmsGVvqJ8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fdd30316e5346ca6117a3bc79e83919cf19a047935847ce8ea89e5ea9307d08c'
  AND SHA2(n.note, 256) = 'f3a532b07c34bf6418d05dc39e75a53dc4b47077822876b198d217cd7f9b0bfe';

-- mv4-finale-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale at a middle pace',
    n.note_en = '1 min 7 sec to the end of the passage, 1 sec apart from Jansons. From the quiet turn to growing again takes 22 sec, almost the same as Abbado.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RkP33esCi5g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f61d96c7197a9d17de0a082c07fab0bbbb3d6807e6610731a7b61739c2a2ac1f'
  AND SHA2(n.note, 256) = '192aea430e08e151d3445958dea5c1704de045a4c04e00e0c5cc57f6505562ac';

-- mv4-finale-opening 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long stretch after the growth',
    n.note_en = 'From where it starts growing to the end takes 32 sec, about 2 sec longer than Bernstein. From the quiet turn to growing again it is almost the same as Abbado.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '-hO9iiy5zGQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6aa2286a164faf0e4997d127e47d454ba788f37da08f69aa55647df2ef5d9044'
  AND SHA2(n.note, 256) = '48c9de6b6ae3adc80aa2ee6b9ec509798061fb515a49428ec4cc91d938e6aca6';

-- mv4-finale-opening 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale as long as Haitink''s',
    n.note_en = '1 min 8 sec to the end of the passage, the same as Haitink. From the quiet turn to growing again the two are also within 1 sec.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'udSKnFutySs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4d2913419b42ffd94699e7cd15fd37b94da7dee4c180873e8a0bd0b79add2e49'
  AND SHA2(n.note, 256) = '437ce22f525eaf80fc8d2b26619a7c48a2df436a2cb2cf1aa1f07be1b80448a3';

-- mv4-finale-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Long-drawn Herreweghe, straight-ahead Jansons',
    fp.note_en = 'From the quiet turn to growing again Herreweghe takes 25 sec, Jansons 21 sec. Herreweghe takes 5 sec longer to the end of the passage.'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND SHA2(fp.title, 256) = 'a3c461eb2faf968472fe216c451a776f712815661a101ab2feb7f6bd1942d9c1'
  AND SHA2(fp.note, 256) = '14c2ec35873cb3dd5a714d251a252b26027027767ee82abda18211f20590d535';
