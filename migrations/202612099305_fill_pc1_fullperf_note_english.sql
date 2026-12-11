-- 차이콥스키 피아노 협주곡 1번(작품 159) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 #127 의 fullperf-2026-12-09-159/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 24줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The opening of Piano Concerto No. 1, where a theme in D-flat major unfolds rather than the B-flat minor of the work''s title. The horns play a short theme in B-flat minor, the orchestral chords soon move to a lyrical theme in D-flat major, and the piano plays big chords while the orchestra plays the theme. The performances differ in **how long they take to unfold the theme the first time**: it takes from 46 to 52 sec before the theme starts a second time.'
WHERE piece_id = 159 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'b85861a05eb24dc63c0bfc7082e68c8fff0ad1db08bb7aebdd5bf91848dbe166';

-- mv1-opening 키신
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried theme',
    n.note_en = 'It takes 52 sec from the start of the theme to its second entry, the longest of the six. Counting from the first horn note, it uses about 6 sec more than Trifonov.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'sGJfHwSe7Sg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '13b26791c9552faa389b0c6a8a99d5aca80150918238ddb3c2fe9be1af1467e6'
  AND SHA2(n.note, 256) = 'dad9bd6ca68e33da1b83d4c7deddf8de8f1ab2da391a42736e7230d059098129';

-- mv1-opening 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A theme that moves forward',
    n.note_en = 'It never slows as it first unfolds the theme. It reaches the second start in 46 sec, about 6 sec sooner than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '03i3EfH3CVo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6cc46dcba4cfc6d655af5c2eb08c3dff5accb81b14990e309f00de3b68455190'
  AND SHA2(n.note, 256) = '6ba2c6a96a5e1c8ad121c81d6a7525de0ac323333cd1333efc17a202e6f97f05';

-- mv1-opening 아르헤리치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Reopening the theme softly',
    n.note_en = 'Where the theme starts a second time, it brings the sound right down and reopens it. It gets there about 4 sec sooner than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2DmfJu3oNDM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ebb322d7288db158c09e2a37aba12b184e010af739061f1f38cafce7c346fa84'
  AND SHA2(n.note, 256) = 'd96120dbfb607ac8a274768e0180163679a2c754bb92ec8c187f1ac042c9cdd8';

-- mv1-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A theme with a light step',
    n.note_en = 'It spends about 4 sec less than Kissin unfolding the theme the first time. From the first horn note to the second start it is about 3 sec shorter than Cliburn.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '_dUj6lRclok'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8da5af346d5641270dd689375d25a213d6e8eb68348d382628b929fba24719aa'
  AND SHA2(n.note, 256) = 'b42d5dc22a9354664cfa073ae457a47eb693fdc045347fc96364312e2be13d3d';

-- mv1-opening 손열음
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Reaching the second entry a step early',
    n.note_en = 'It opens the theme together with the piano chords and takes about 49 sec to reach the second entry. It gets there about 3 sec sooner than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w2xGStX7ppU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '43b3ac86a26fb136dfbcccf553e39597d0719f3b125e699d4591308d7fafebef'
  AND SHA2(n.note, 256) = '044fa9017fc00af7154b7f32c1e0d6d68bdf20a1a022cd3cfda26440e250f228';

-- mv1-opening 클라이번
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A broad step',
    n.note_en = 'It unfolds the D-flat major theme broadly. It reaches the second start at about 51 sec, about 4 sec later than Trifonov.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '6qROema2MDI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8e9bd014b4ecd8a68cee81376a17f9c05b915e9b38c683a1d2298acde15924d5'
  AND SHA2(n.note, 256) = '675be10002335d8b1f3d0ad5be8ef751c1a52bf9654e53f4297e8115b59783a6';

-- mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Quick-stepping Trifonov, spacious Kissin',
    fp.note_en = 'Trifonov takes 46 sec and Kissin 52 sec before the theme enters a second time. Trifonov moves through the theme without slowing, while Kissin unfolds it at leisure.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = '206c8e86d525bc15b68459f4581113a8dc1f5754f396a0eac9b908ae2ea0e4dc'
  AND SHA2(fp.note, 256) = '387ab767987785f1d7d0abb99708e197a60506edf5a694b50ea5c9005637029d';

UPDATE performance_sectors
SET description_en = 'The start of the second movement, where the flute first plays the theme. It is an Andantino semplice in D-flat major and 6/8 time: after a short pizzicato introduction the flute plays the theme and the piano takes it over. The performances differ in **how long the flute takes over the theme**, from 25 to 36 sec, so the point where the piano enters varies widely.'
WHERE piece_id = 159 AND sector_key = 'mv2-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '68ff9e7af072cc952ab496418be0bf282f92ff5f38469f00f390d46fe53795f8';

-- mv2-opening 키신
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Plenty of time for the flute',
    n.note_en = 'It lets the flute play the theme for 36 sec, the longest of the six. The piano''s turn also takes 33 sec, about 4 sec longer than Son.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'sGJfHwSe7Sg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '51f748092d10af0cd3b9d95cc871e967c6447657945f51a158548349388f94a8'
  AND SHA2(n.note, 256) = '7192b913b6f33c182ec3dc15e4c36fec743ef8e8ccff3c4f1882d9e919ed38b6';

-- mv2-opening 아르헤리치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The piano comes straight in',
    n.note_en = 'The flute hands over the theme after 25 sec, so the piano enters 11 sec sooner than with Kissin. The piano''s turn is also 26 sec, about 4 sec shorter than Son.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2DmfJu3oNDM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'abf76c3ac3d46d51eb2e6f2b2d897565e8de4a2f0dd5ad7844e4ef219843d464'
  AND SHA2(n.note, 256) = 'c0a609988c11d3985ff0659536d534a76d48f56eafdeecd76369a90155a0e4ef';

-- mv2-opening 클라이번
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Only the flute is short',
    n.note_en = 'The flute''s turn is 25 sec, 6 sec shorter than Cho. Once the piano takes over, it spends 27 sec, the same as Cho.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '6qROema2MDI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '14a1435c7195b8d985538bdd334d9e0cc7459e3e219b4781a308d38f08f9e3e2'
  AND SHA2(n.note, 256) = '9b1ee35868fa586a2bdbd9e2680d9008799a02c65db88bd4a03bab71b6e99943';

-- mv2-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Trifonov',
    n.note_en = 'Both turns are almost the same length as Trifonov''s, under the same conductor. The piano''s turn is 27 sec, 6 sec shorter than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '_dUj6lRclok'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '344c05ce3083176a660d787307bc2209fe46607b9453c0b2e6fc92570b65f8f4'
  AND SHA2(n.note, 256) = '7543dd81c44679ed0848579711cb66c44bf15734e5788b09963b67fc707878c8';

-- mv2-opening 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '30 sec for the flute',
    n.note_en = 'It gives the flute''s turn 30 sec, 5 sec longer than Argerich. From the flute''s entry to the end of the passage it takes 58 sec, 12 sec less than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '03i3EfH3CVo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '698a0fea40223d356f9f3b85284a088a9c432f3f21f825d60747ac1a7d182944'
  AND SHA2(n.note, 256) = 'cbd90fc427c12371a2095d04d94e366b8a17303312bb2f47e3f800852e61c7e3';

-- mv2-opening 손열음
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Two turns of equal length',
    n.note_en = 'It gives the flute''s turn and the piano''s turn the same length, about 29 sec each. The piano''s turn is 4 sec longer than Argerich and 4 sec shorter than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w2xGStX7ppU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '278fef69598d8ee659017962074919abaff243233e6d9bf7197e911e542b99cd'
  AND SHA2(n.note, 256) = '50a3e6459b5b5050809302e966591abc7bbf364f3b3fd6c7cb8abd41423175c3';

-- mv2-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Relaxed Kissin, hurrying Argerich',
    fp.note_en = 'Kissin gives the flute 36 sec for the theme, Argerich 25 sec. After the piano takes over, Kissin still runs about 8 sec longer.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv2-opening'
  AND SHA2(fp.title, 256) = '79b5be6d853be71b0d60a59a596332b1f5844cebed0dec803dbcbe647415ffcc'
  AND SHA2(fp.note, 256) = '3c1412b377f5f0e5e3a69c3572b3e33144add401bd9c87a019c6dc90c0bedab7';

UPDATE performance_sectors
SET description_en = 'The coda that closes the third movement, reached in B-flat major after a short general pause. The last B-flat major melody comes with the orchestra, then the music speeds up to Allegro vivo and ends on a full cadence. The performances differ in **length**: this passage takes from 1 min 11 sec to 1 min 24 sec.'
WHERE piece_id = 159 AND sector_key = 'mv3-coda'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '05a432225c14fa2d4d91aee8cd4b17072a46d8a585c12ae4ad9ded05ae10f92f';

-- mv3-coda 트리포노프
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '9 sec shorter than Kissin',
    n.note_en = 'It takes about 38 sec to reach the soft middle passage, 5 sec later than Cliburn. It reaches the final chord 9 sec sooner than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '03i3EfH3CVo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b7e461df45604db52b3fda0699b3428a0f6c826fe02e79fbb89f2145b83b4205'
  AND SHA2(n.note, 256) = '0c1efc64bb4f653b169c6cf1cb8eb35f010a8e2bf178571d5803c4cf91c63849';

-- mv3-coda 클라이번
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Hurrying to the soft passage',
    n.note_en = 'It reaches the soft middle passage at about 33 sec, 5 sec ahead of Trifonov. From there to the final chord it takes about 37 sec, the same as Trifonov.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '6qROema2MDI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a0fdd8f69b8521bbd53fbc12d7c09d8702e352b692664245e7847da73a27e79a'
  AND SHA2(n.note, 256) = '344d41dc2a6746e0aab9ec718297c88df7ef709e3c656bed8b8face032463ad0';

-- mv3-coda 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Level with Trifonov at first',
    n.note_en = 'It takes about 39 sec to reach the soft middle passage, 6 sec later than Cliburn. From there to the final chord it uses about 4 sec more than Argerich.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '_dUj6lRclok'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '89a678079bc172d5250f9c8e4b8718aa174ec51e25985e0b0a2c187f1f2d27f0'
  AND SHA2(n.note, 256) = 'acad5309e128d82be9f9d4c2c457b700a0f41b7aecde558496f9d60611965284';

-- mv3-coda 키신
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A coda held long',
    n.note_en = 'At 1 min 24 sec it is the longest of the six. Both before and after the soft middle passage it uses 4 sec more than Trifonov.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'sGJfHwSe7Sg'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '22175ccc6b1d83e82ef9071d3c6b1734473d555788c9be6c317a94c063fe9265'
  AND SHA2(n.note, 256) = 'cb02efec078765bd55ddacd171822faee35c82199509968e9b8376e66a8d07a8';

-- mv3-coda 아르헤리치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Short after the soft passage',
    n.note_en = 'It reaches the soft middle passage at about 38 sec, the same as Trifonov. From there to the final chord it takes about 35 sec, 7 sec faster than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2DmfJu3oNDM'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7073ee76f19d91c0758cbe2e001dacec8461331d3cbff7be4d13b066750bc4a5'
  AND SHA2(n.note, 256) = '67cd25e20b2106e33f0efb2f0cfbce33d55a2e28370d26b6a6c2cc65bc33a580';

-- mv3-coda 손열음
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Cho',
    n.note_en = 'At every point it stays within a second of Cho. It reaches the final chord at 1 min 18 sec, 7 sec longer than Cliburn.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'w2xGStX7ppU'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a6cb896c1632ccd0a8bdcc75d291216e6ed2ca631c71bc00eda188d9baa5a426'
  AND SHA2(n.note, 256) = '2d30b60d2c300f2fd8d2c6f392563b5d4c5e083d953106069a58a80ca4bd9c42';

-- mv3-coda 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Kissin holding on, Cliburn hurrying',
    fp.note_en = 'Cliburn reaches the soft middle passage 9 sec before Kissin. He reaches the final chord in 1 min 11 sec, 13 sec sooner than Kissin.'
WHERE s.piece_id = 159 AND s.sector_key = 'mv3-coda'
  AND SHA2(fp.title, 256) = '74cabf55340cf09553a61a727af5d8c27802be85b96efe3824a0ecf4b416259f'
  AND SHA2(fp.note, 256) = '537ae06751747cb7a4eff8fe6dd2d36255001d9294d0eac5b218799b8653f176';
