-- 베토벤 바이올린 협주곡 D장조(작품 81) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-13-81/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 줄들과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'Although this is a concerto, the solo violin has not yet entered here: the orchestra opens the first movement. The timpani tap D softly, the woodwinds sing the first theme, then the violins touch an unexpected D♯ and the full orchestra bursts out. The performances differ in **tempo**: from the first timpani stroke to the same point takes from 2 min 1 sec to 2 min 17 sec.'
WHERE piece_id = 81 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'dc6fab0cce8b65e2742aef70e10d118b73c1efa74068ad280e17e8ff2a694443';

-- mv1-opening 한
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The fastest opening',
    n.note_en = 'The shortest of the five at 2 min 1 sec. It also reaches the orchestral outburst first, about 4 sec ahead of Kang.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'hb0BaqptoLo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0cbc787532a14ff7266dcce7ad9d3b3e1910b3d50656eda8bc00a62a1790152b'
  AND SHA2(n.note, 256) = 'e94e03c50229f97ebbf5874d0e813071293b09a47db4245d8b733691a36aef77';

-- mv1-opening 강주미
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The second-shortest opening',
    n.note_en = 'At 2 min 9 sec it is about 9 sec longer than Hahn and about 7 sec shorter than Mutter.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YrtNB5v4Vs0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4d7fb2f732ba6cd8e6e412aa4cd61372c492bbbc54d6a345d3c8b0dc1aca3c44'
  AND SHA2(n.note, 256) = 'd42e13eeeb7be65919bbce9172a49dbd88b1466edabf93f0752ab63124bc7d2b';

-- mv1-opening 정경화
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Side by side with Perlman',
    n.note_en = 'At 2 min 13 sec it is almost the same as Perlman. The two also take the same time to reach the orchestral outburst.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'opQYmwJu6rw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '44b5392ea6652015599a55ca8d2c8f603a55ea0805d1bdd74fbd8e0dbb978751'
  AND SHA2(n.note, 256) = '62e1893a6a254045941207ff8f3030a282f1e58cfc80399cade7dc3293e3cb7e';

-- mv1-opening 무터
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The most unhurried opening',
    n.note_en = 'The longest of the five at 2 min 17 sec, about 16 sec longer than Hahn.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Sk8LjKcI_Z0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c0f651c3220dfa8bbe4b8d63d4f26bb64d3e1448165a23187caf4cadc6428996'
  AND SHA2(n.note, 256) = 'a130f5b9ad0b9dca81e46ca651b5bc00d3b7823abda9e36c31c0e6b6e67d2dd1';

-- mv1-opening 펄만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Kyung Wha Chung',
    n.note_en = 'At 2 min 13 sec it is almost the same as Kyung Wha Chung, and about 12 sec longer than Hahn.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'b2fL_3LSsxA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a0cad4cebcd71aa521bb8720d10a0a981a1e4ca74d0e8f128dbac9a6023f4930'
  AND SHA2(n.note, 256) = '4c1fc55466223cb1b3570eb90025a50e6bbfed27f8f218eeaea41fdcd6e29b01';

-- mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Hahn, unhurried Mutter',
    fp.note_en = 'Mutter is about 16 sec longer than Hahn. Up to the orchestral outburst alone the gap is about 8 sec.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = '815a2f0533df450317077215c61085bbdae66039bbdb5191ce24aa7a253aab5f'
  AND SHA2(fp.note, 256) = '376ce8d91bc42875579036d406e6fa41961cb32c6bdb4f6157d483db32b4d733';

UPDATE performance_sectors
SET description_en = 'The opening of the second movement, Larghetto. The muted strings present the G major theme softly. The performances differ widely in **tempo**: from the first note to the same point takes from 1 min 29 sec to 1 min 54 sec.'
WHERE piece_id = 81 AND sector_key = 'mv2-larghetto-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '2115e1b52132988bcdbdb85f7cdf551f66bf3bf94e26675a186c3847c959685e';

-- mv2-larghetto-opening 한
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Kang and Perlman',
    n.note_en = 'At 1 min 30 sec it is almost the same as Kang and Perlman, and about 24 sec shorter than Kyung Wha Chung.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv2-larghetto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'hb0BaqptoLo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '83197a9819a5cee1484a9cf0e22a31181f3c92436beb15704580f415886bae23'
  AND SHA2(n.note, 256) = '326751c962ca780c9fc09134c280bdd2326463a20d35a8e716bc638b795c6acd';

-- mv2-larghetto-opening 강주미
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Hahn',
    n.note_en = 'At 1 min 30 sec it is almost the same as Hahn and Perlman, and about 18 sec shorter than Mutter.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv2-larghetto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YrtNB5v4Vs0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e2f4b4c8fd49ce2ed561167b836de2fb3086f9a609775f34ecf529d18a4589dd'
  AND SHA2(n.note, 256) = 'cb6968e71d63956a3bd771770da675e4695c7dd12b147433fa0cab0595c1aa13';

-- mv2-larghetto-opening 정경화
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest Larghetto',
    n.note_en = 'The longest of the five at 1 min 54 sec, about 6 sec longer even than Mutter.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv2-larghetto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'opQYmwJu6rw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fa50f92a19eb1a88708d54355f4ede15e0136381e71ae61a52db96c2f49d392a'
  AND SHA2(n.note, 256) = '5555cc390ad41edc5a8975dd8b3d3989c5821ea11514a87b92856f2e30516f37';

-- mv2-larghetto-opening 무터
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Slowest after Kyung Wha Chung',
    n.note_en = 'At 1 min 48 sec it is the longest after Kyung Wha Chung, about 18 sec longer than Hahn.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv2-larghetto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Sk8LjKcI_Z0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '096f4236bdfce5ae0c3423287ebf2e61a5cdda0cf4f933eaa90c544cd7b84280'
  AND SHA2(n.note, 256) = '82622ee14a071964dba19b4351d1b243621274a582f557fbb789b483a730f21c';

-- mv2-larghetto-opening 펄만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A Larghetto on the faster side',
    n.note_en = 'At 1 min 29 sec it is almost the same as Hahn and Kang, and about 25 sec shorter than Kyung Wha Chung.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv2-larghetto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'b2fL_3LSsxA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9fbf0007864382fedceef35b2581ca2b528d0041cba1ee5b8a462e739b86c4ca'
  AND SHA2(n.note, 256) = '5912f7ba7e6515165e1b5956837edbb3ba793ec2a771d1c57ab709b35a4ccbcd';

-- mv2-larghetto-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Slow Kyung Wha Chung, fast Perlman',
    fp.note_en = 'Kyung Wha Chung is about 25 sec longer than Perlman, playing the same theme much more slowly.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv2-larghetto-opening'
  AND SHA2(fp.title, 256) = 'a604dc0ea6e69906ede6964633fca97897481c6aaaee0eb9675212e18fa32cdf'
  AND SHA2(fp.note, 256) = '4fa1ea78d16ccbb545d90f3b53f8825b5fe01b51302b1f9bb65a1f54895426e6';

UPDATE performance_sectors
SET description_en = 'The opening of the third movement, a Rondo. Continuing without a break from the cadenza at the end of the second movement, the solo violin presents the rondo theme softly, and the full orchestra answers with the same theme loudly. From the first note to the same point takes from 1 min 1 sec to 1 min 7 sec.'
WHERE piece_id = 81 AND sector_key = 'mv3-rondo-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'a18b23b1c487f4bd1a843ba47319d63c4ca8d2190c98c93b80de807334751b47';

-- mv3-rondo-opening 한
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A rondo on the faster side',
    n.note_en = 'At 1 min 2 sec it is almost the same as Mutter, and about 4 sec shorter than Perlman.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'hb0BaqptoLo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a487b92a525ebdb85508a0ed0c25e36b28ffd83f920530c4b0fa30a9475bbfa7'
  AND SHA2(n.note, 256) = 'cc8dd55fbdfc60416231d9f79ca5936abc43b79d53af3575cb79a40849f4b7bd';

-- mv3-rondo-opening 강주미
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A rondo on the unhurried side',
    n.note_en = 'At 1 min 6 sec it is almost the same as Kyung Wha Chung and Perlman, and about 5 sec longer than Mutter.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'YrtNB5v4Vs0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4e856c3fc135b0c0f55fd608d6b05761f6215db14898bc181522544d8e2487b5'
  AND SHA2(n.note, 256) = '3eabf9a1cb6cb8c1330235372c33bb530611295908d0835f2b4383abacc65af9';

-- mv3-rondo-opening 정경화
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Kang',
    n.note_en = 'At 1 min 6 sec it is almost the same as Kang, and about 5 sec longer than Mutter.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'opQYmwJu6rw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7e5f621ed1601d4799bd89f0c3fc4a404cde448bf41e5c77393991346956c1cd'
  AND SHA2(n.note, 256) = '6694ac97c1a2cc8acfa15c94eced2fd94ba5ec197bd2a468e2db51a92bf9d14f';

-- mv3-rondo-opening 무터
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A rondo alongside Hahn',
    n.note_en = 'At 1 min 1 sec it is almost the same as Hahn. It reaches the orchestral outburst about 2 sec before Perlman.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Sk8LjKcI_Z0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2d483e3c1b8c6037746a1a6381673d696d13308804e21d0f715a01d43181fb0b'
  AND SHA2(n.note, 256) = '87a18f42f876524fe523cad1cbc04ddf5a8b5c8365baadd6d78e978db39a591c';

-- mv3-rondo-opening 펄만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A spacious rondo opening',
    n.note_en = 'At 1 min 7 sec it is almost the same as Kang and Kyung Wha Chung, and about 6 sec longer than Mutter.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'b2fL_3LSsxA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fd563374c1f92f47a4c88eb5ebb78d169cc15ba167b05f9a494e77ae01994669'
  AND SHA2(n.note, 256) = 'aeb9e68e19bb8974b87f7a2f735815826f48c1ba5324a8bff741192c1c2cf32f';

-- mv3-rondo-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Mutter, spacious Perlman',
    fp.note_en = 'Perlman is about 6 sec longer than Mutter. Mutter reaches the orchestral outburst about 2 sec earlier.'
WHERE s.piece_id = 81 AND s.sector_key = 'mv3-rondo-opening'
  AND SHA2(fp.title, 256) = 'aea4b329ca44abbe1fc77970bbcf066406781bb41276acd213ea01aff79eeebf'
  AND SHA2(fp.note, 256) = 'a59020fcca2e98447930f1a5bf1aadf261c1b228eeb5359e7670faf2b7c2228e';
