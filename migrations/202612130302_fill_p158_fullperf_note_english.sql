-- 차이콥스키 교향곡 6번 「비창」(작품 158) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-13-158/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 28줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The passage where the first movement''s exposition ends and the development begins. The second theme continues softly, a solo instrument descends to a very quiet sound, and then the whole orchestra suddenly bursts in. The performances differ in **how long they hold back before the burst**: from 41 sec to 63 sec from the start of the passage to the burst.'
WHERE piece_id = 158 AND sector_key = 'mv1-development-burst'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '0140c35127ad558f032ea31b2cfb371f66301ece07c8a9b4820483aeac07ef85';

-- mv1-development-burst 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The earliest burst',
    n.note_en = 'It reaches the burst in 41 sec, the shortest of the five. From the start of the fade to the burst it also takes 20 sec, more than 8 sec shorter than the other four.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv1-development-burst'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'JdzMAL8xvfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '023bac79457cf6370c0936d4024b2b3f3a5c9cfc4c832b4da981cb403ae6867c'
  AND SHA2(n.note, 256) = 'ae34bb89e657f58f6b5cd44e5ccaa8e78d4345dfc9307746df1608a24bf36eea';

-- mv1-development-burst 넬손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '16 sec more waiting than Karajan',
    n.note_en = 'It reaches the burst in 57 sec, 16 sec longer than Karajan. From the burst to the end of the passage it takes 66 sec, almost the same as Karajan.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv1-development-burst'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'OfbQLOCCpQE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '67f0fdbe43c3a66cf0820ef09978bdff0693a76fc91ab37aa0b5e5f33f1ef0e2'
  AND SHA2(n.note, 256) = '9537c3a2e9c60c51cd12bdf1eec58224e9e40a0efb6b430bc584255be440273b';

-- mv1-development-burst 게르기예프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A late burst',
    n.note_en = 'It reaches the burst in 63 sec, about 3 sec longer than Chung. After the burst it takes 59 sec, about 10 sec shorter than Chung.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv1-development-burst'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'EHgHgbZ8YB8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0fc8ef7af9ccae5657c9bf498116898e006a4705d2af03d110ee9a6d3fd8a879'
  AND SHA2(n.note, 256) = '16f71bed4f72fa349543c3f478ed4675762ab74d95712a70c790e53b21f45c14';

-- mv1-development-burst 정명훈
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long stretch after the burst',
    n.note_en = 'From the burst to the end of the passage it takes 68 sec, 11 sec longer than Bernstein. It reaches the end of the passage in 2 min 9 sec, the longest of the five.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv1-development-burst'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '65nvqmVhZ3g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5179a83192d08d2a55b708cc2d6afc4ad3a18ca9bbb39e57c4e0c8a89c7fbac9'
  AND SHA2(n.note, 256) = 'e5a032454cfaec8457e7cae7c040397e6c16a048a82dc3461d51d6f09998562f';

-- mv1-development-burst 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The second-earliest burst',
    n.note_en = 'It reaches the burst in 53 sec, 12 sec longer than Karajan and about 4 sec shorter than Nelsons. After the burst it takes 57 sec, close to Gergiev.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv1-development-burst'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'o147jpVKFCI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2b5c31bcb2629d20cafbe9f9255696805b3330c431fea0a70ce2e69637d3c1df'
  AND SHA2(n.note, 256) = 'ff194246e2c49d08c30e53d7275903492b5f5e8121e3193ca908660cf97d3ab0';

-- mv1-development-burst 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Early Karajan, long-held Gergiev',
    fp.note_en = 'Gergiev takes about 23 sec longer to reach the burst. From the start of the fade to the burst the gap is about 12 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv1-development-burst'
  AND SHA2(fp.title, 256) = 'f9b606e07a147fdca1e0cde351284a8135ef595d66d1b1ac68a2b5a6f0332263'
  AND SHA2(fp.note, 256) = '56fdeaad5aad48add02ee6feb1c507e1ca90a0e3b2ed98c12547335f7cdde54d';

UPDATE performance_sectors
SET description_en = 'The second movement is a waltz with five beats to the bar. The cellos present the first theme in D major, and the woodwinds and strings pass it back and forth. The performances differ in **the pace of the waltz**: from 1 min 31 sec to 1 min 46 sec to the end of the passage.'
WHERE piece_id = 158 AND sector_key = 'mv2-waltz-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'a015f77471c59e89922633f800fcb859a066f0a3602891a1af73c63999527f9d';

-- mv2-waltz-opening 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried waltz, like Nelsons',
    n.note_en = 'It reaches the end of the passage in 1 min 46 sec, close to Nelsons. That is 15 sec longer than Gergiev.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv2-waltz-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'JdzMAL8xvfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b80b60de92b026c648edba0d3cf29e2ccbc5e3139c2c5814989d060c06c38669'
  AND SHA2(n.note, 256) = 'a18e9dddaff38e84c095b5e33fd5f8abbb96cc6b902643faa3ff928062db8410';

-- mv2-waltz-opening 넬손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A waltz at Karajan''s pace',
    n.note_en = 'It takes 36 sec to the first fall, the same as Karajan. It reaches the end of the passage in 1 min 44 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv2-waltz-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'OfbQLOCCpQE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '705b5fd775f16ea1d07c96c78be53a41700fdbae61eddf3e8c2cdaeb61d40585'
  AND SHA2(n.note, 256) = 'bc795c9dfeb3eac2fd9a052c1ddcd6de3c8241f18de58f145a7dedcc42f8c46d';

-- mv2-waltz-opening 게르기예프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A quick waltz, close to Chung',
    n.note_en = 'It reaches the end of the passage in 1 min 31 sec, 15 sec shorter than Karajan. It takes 31 sec to the first fall, close to Chung.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv2-waltz-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'EHgHgbZ8YB8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5506cb103848834a5b4811fba8da721c07be0d357454716ca57e08071626a446'
  AND SHA2(n.note, 256) = 'a9b8dea3fd7b659826e0a80142adf5e6d047db7ad7c359d998c433b8e7c9ce79';

-- mv2-waltz-opening 정명훈
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Gergiev',
    n.note_en = 'From the fall to the pull-back it takes 46 sec, close to Gergiev. It reaches the end of the passage in 1 min 34 sec, 12 sec shorter than Karajan.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv2-waltz-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '65nvqmVhZ3g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd15c457e8b6664ab3a6024108a33b4befb1d4d4e7cf541fa2437735f737eba3b'
  AND SHA2(n.note, 256) = '14840388c53660692fa77c73291c86ee1cb9caee3f99d5d906e2bcbcfa48bd15';

-- mv2-waltz-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The middle pace of the five',
    n.note_en = 'It reaches the end of the passage in 1 min 41 sec, 5 sec shorter than Karajan and 10 sec longer than Gergiev. It takes 84 sec to the pull-back.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv2-waltz-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'o147jpVKFCI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'df1144245f3d0229d4f8d49948e88c43a12638fbd8377ca004a61ac3e78cfaba'
  AND SHA2(n.note, 256) = '05bf290ebf2243bb116ed69b26c97016f9284a3495ba0e5d2fdf3319c88bb18a';

-- mv2-waltz-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Karajan, quick Gergiev',
    fp.note_en = 'Karajan takes 15 sec longer to the end of the passage. The gap to the pull-back is more than 12 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv2-waltz-opening'
  AND SHA2(fp.title, 256) = 'b660fcc1bc8a83e79196270df4afb38c4df639ca65d94213130c7ba601020ac0'
  AND SHA2(fp.note, 256) = '5b3687e3f5f108b0ffc6b0250540147a2d0e7c6260191329b80ed6c35240381e';

UPDATE performance_sectors
SET description_en = 'The opening of the third movement. A march rhythm gradually emerges from quick, light figures, then grows into the full orchestra. The performances differ in **tempo**: from 1 min 36 sec to 1 min 47 sec to the end of the passage.'
WHERE piece_id = 158 AND sector_key = 'mv3-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'ae7cb0b2e1b31c11ad39aef834361ba5b9b2442d4c41e37a319e865091b2f692';

-- mv3-opening 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Exactly Chung''s length',
    n.note_en = 'It reaches the end of the passage in 1 min 40 sec, the same as Chung. It also takes 76 sec to the second build, almost the same.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'JdzMAL8xvfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f2e31b0727aab88ccee98634613540871e8cf91a45c1a896f7ef50384e688afe'
  AND SHA2(n.note, 256) = 'edb5c277aae31cb9a96fd759470fd5fd85884f970bc567af2393483cde585d45';

-- mv3-opening 넬손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Spacious, like Bernstein',
    n.note_en = 'It reaches the end of the passage in 1 min 46 sec, close to Bernstein. That is 10 sec longer than Gergiev.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'OfbQLOCCpQE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9a55a1808bf9b76aab3fa92d57f8e638f352ad6ee7aa3ec3c4700ef62431ba6d'
  AND SHA2(n.note, 256) = 'd24da8d4fbf9f42992d49deac914c208597992dc1b5d9e09dfa6a431ba57740d';

-- mv3-opening 게르기예프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '4 sec shorter than Karajan',
    n.note_en = 'It reaches the end of the passage in 1 min 36 sec, 11 sec shorter than Bernstein. From the first build to the second it takes 60 sec, about 7 sec shorter than Bernstein.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'EHgHgbZ8YB8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2a5bc5892cdfb5edfdce1bcffda91a7685d52791be3b2bb1009e790aae025d91'
  AND SHA2(n.note, 256) = 'b03c8bb5c0ecd8990561322aa56af3f03177138c829162f68b4e91f09bfaa755';

-- mv3-opening 정명훈
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Overlapping with Karajan',
    n.note_en = 'It takes 76 sec to the second build, almost the same as Karajan. From there to the end of the passage all five are close, at 23 to 26 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '65nvqmVhZ3g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fb96c3964449fd232423da17b6cb9016a15c1bbb6dc98f2fcedcfefa8dbc02f7'
  AND SHA2(n.note, 256) = 'aaac8cfbc3307ab0fb8740ac55d30d4ee3c6102a92ef4c783257c97c0d937f59';

-- mv3-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Spacious, alongside Nelsons',
    n.note_en = 'It reaches the end of the passage in 1 min 47 sec, close to Nelsons. It takes 81 sec to the second build, about 8 sec longer than Gergiev.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'o147jpVKFCI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '99820ee1623948415fcd7d4502f1d4253ca81ec07884e11487753c63c167622a'
  AND SHA2(n.note, 256) = 'e345ed8a85381f7cfea5b519225a45b6fe0c18719643e33d8a8aee321b53e277';

-- mv3-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Quick Gergiev, spacious Bernstein',
    fp.note_en = 'Bernstein takes 11 sec longer to the end of the passage. From the first build to the second the gap is about 7 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv3-opening'
  AND SHA2(fp.title, 256) = '550734d7c5d1f9164709cf53db0622976f20f7232f426aa560ca3e316173a0f1'
  AND SHA2(fp.note, 256) = '2bc5da17963af84078fe4778fa28b89179976015c63345c4923cf1c4575b6843';

UPDATE performance_sectors
SET description_en = 'The opening of the finale, which closes the symphony with a slow lament. The strings bring out a lament theme descending in B minor; the first and second violins share this melody note by note. The passage ends in the pause before the second theme. The performances differ widely in **tempo**: from 2 min 14 sec to 3 min 36 sec to the end of the passage.'
WHERE piece_id = 158 AND sector_key = 'mv4-adagio-lamentoso'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '896ea9c1dee329cac85296cf2fd2f99021d3e710f19b4dec9b1fedc2f06b4c75';

-- mv4-adagio-lamentoso 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The fastest lament',
    n.note_en = 'It reaches the end of the passage in 2 min 14 sec, the shortest of the five. It takes 63 sec to the second build, 12 sec shorter than Nelsons.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv4-adagio-lamentoso'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'JdzMAL8xvfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd09b417a5f5788180b3cb64e39acd05a9921cdb58d8f1450f23ab0a029cb9b94'
  AND SHA2(n.note, 256) = '8caaf25175c5431c859e55dffe43bb28da4f271eac5b31abeb5dc3961c862749';

-- mv4-adagio-lamentoso 넬손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Second-fastest after Karajan',
    n.note_en = 'It reaches the end of the passage in 2 min 38 sec, 24 sec longer than Karajan. The gap to Chung is 6 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv4-adagio-lamentoso'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'OfbQLOCCpQE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ea12fb552a512c3fe596ac41b16535532c876309b0741b30cf9de992be0ccaff'
  AND SHA2(n.note, 256) = '91e5efa1d225b725b25ec7426f378e0718ba5a3cdb7b3aec81e7ddc9c903ff10';

-- mv4-adagio-lamentoso 게르기예프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest lament',
    n.note_en = 'It reaches the end of the passage in 3 min 36 sec, 82 sec longer than Karajan. The second build alone takes 1 min 43 sec to arrive.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv4-adagio-lamentoso'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'EHgHgbZ8YB8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0122160deb8f84d097dc9d365448c1af7ef872a3122d9a0f8ee70001943f33ee'
  AND SHA2(n.note, 256) = 'f5268a7c0f814d2dcf20dcd768c436d84d3ffbe486e65af0e4b48f8014c195eb';

-- mv4-adagio-lamentoso 정명훈
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Close to Nelsons',
    n.note_en = 'It reaches the end of the passage in 2 min 44 sec, 6 sec longer than Nelsons. It takes 79 sec to the second build, about 4 sec longer than Nelsons.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv4-adagio-lamentoso'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '65nvqmVhZ3g'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5f39c29e0b06e0ad56727c2e77f5a3b73a9c23836a47a88a0219754544f23a79'
  AND SHA2(n.note, 256) = '3fa87b84eda8ee8a93521b3834c987076810bcbc61a61c9fc6b2e4a8bdf4cfba';

-- mv4-adagio-lamentoso 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Second-slowest after Gergiev',
    n.note_en = 'It reaches the end of the passage in 3 min 4 sec, 50 sec longer than Karajan. It takes 2 min 37 sec until it starts to fall.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv4-adagio-lamentoso'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'o147jpVKFCI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '44c0749a32fe4b14759bd2cdc94e8b8db901396dea3042d50a9a4a7bdff1c5aa'
  AND SHA2(n.note, 256) = 'c7c1d63c25ce44f08e2b88b2761f478e89d0f8fd07f4e60a85042c759be6e477';

-- mv4-adagio-lamentoso 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Karajan, slow Gergiev',
    fp.note_en = 'Gergiev takes 82 sec longer to the end of the passage. The gap to the second build alone is 40 sec.'
WHERE s.piece_id = 158 AND s.sector_key = 'mv4-adagio-lamentoso'
  AND SHA2(fp.title, 256) = 'd653af5c8ca6a542f42f9145345cab6be14727fed76884df858b6b8f225313fa'
  AND SHA2(fp.note, 256) = '07182a02d226ec32f3988b881d3f7419e2e1c8f369303c46dfd5b598ca42f78e';
