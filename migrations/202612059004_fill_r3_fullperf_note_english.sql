-- 라흐마니노프 피아노 협주곡 3번(작품 226) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 #122 의 fullperf-2026-12-05-226/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 34줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.
-- 처음 #122 에 있던 9003(구간 80~83·노트 224·225·구간 80 추천 비교 영어)은 여기에 합쳤다.

UPDATE performance_sectors
SET description_en = 'The opening of the first-movement cadenza, where the orchestra stops and the piano begins alone. Rachmaninoff left two versions of this cadenza (only the first part differs), and on his own recording he played this lighter one. The performances differ in how long they take over **the later part, where both versions are the same**: from 36 to 43 seconds.'
WHERE piece_id = 226 AND sector_key = 'mv1-cadenza'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'b9d71993fbf11fa76d9f013e738dec09ca16fb91fa2aa6bafbf87efdb6c60caf';

-- mv1-cadenza 루간스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Unhurried in the later part',
    n.note_en = 'It takes 43 sec over the later part, where both versions are the same, 7 sec longer than Yuja Wang. The whole section is also 1 min 45 sec, 12 sec longer than Yuja Wang.',
    n.facts_en = '["Lighter version"]'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'v7QALY4aBK4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f5ebcccce2b0c7936049155ff391ee542a5b09c77f3af67132840561b3ef0c46'
  AND SHA2(n.note, 256) = '95701f05a43a475c037dc7ca5b8d1ff7a2d897deef453dbd1b87e4bb7106a48a';

-- mv1-cadenza 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Hurrying the later part',
    n.note_en = 'It plays the part where the versions differ in almost the same time as Yunchan Lim. It finishes the later part, where both versions are the same, in 36 sec, the shortest of the three.',
    n.facts_en = '["Lighter version"]'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '5bX_yRzCuM4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c44f0548d6cceaa78f5e1065bd138803e351e1c461e44cac829ecb64f429bcc9'
  AND SHA2(n.note, 256) = '1563d5f439aee49b266762ceefa04cb73d3d83efec898f9a69c9cc7d24930d0b';

-- mv1-cadenza 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Sinking in the middle',
    n.note_en = 'It sinks to its softest in the middle of the part where the versions differ. It spends 42 sec on the later part, where both versions are the same, 6 sec longer than Yuja Wang.',
    n.facts_en = '["Lighter version"]'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'DPJL488cfRw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '62adefbf370020c77aa0b071582b6fae7923d594ad0a43050b8dc6975194c59f'
  AND SHA2(n.note, 256) = '6b950e569847848505b8dde3d7147df5190469f2d803191a96227bbfbd7becd2';

-- mv1-cadenza 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Lugansky builds early, Yuja Wang holds back',
    fp.note_en = 'Lugansky plays loudest in the part where the versions differ. Yuja Wang saves its loudest for the later part, where both versions are the same, and finishes that part 7 sec sooner.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza'
  AND SHA2(fp.title, 256) = '74fa645bd92c722a25841996665fcd96c5f44625096698c622e2d8a735e66172'
  AND SHA2(fp.note, 256) = '68f64a5fc316107b63fbc869d91a42349e130bed691e826a4d9c5fa15dfe1aab';

UPDATE performance_sectors
SET description_en = 'The large first-movement cadenza, played by the piano alone after the orchestra stops. Rachmaninoff left two versions of the cadenza''s first part, and this section gathers the 75-bar version he wrote first (the ossia). The performances differ in **how long they take over this dense, chordal part**: from 100 to 131 seconds.'
WHERE piece_id = 226 AND sector_key = 'mv1-cadenza-ossia'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '7398d0cf787e3490d0860eacbaafef3de6060c6cbfa862b680d099e04911b84e';

-- mv1-cadenza-ossia 부니아티슈빌리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Loudest where the versions meet',
    n.note_en = 'It finishes the part where the versions differ in 100 sec, 7 sec sooner than Andsnes. It plays loudest right where the two versions become the same music.',
    n.facts_en = '["Ossia"]'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza-ossia'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TLpufG9s0QY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7277c7b4f457f20d481fd0df946682d9490461cd4051f14e5b1add84f6253157'
  AND SHA2(n.note, 256) = 'c5624cd9fe57624b5f450363e4e91186143bafb052122598b22a02bfca52b517';

-- mv1-cadenza-ossia 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A long first part',
    n.note_en = 'It spends 131 sec on the part where the versions differ, the longest of the three. After the versions meet, it also plays 6 sec longer than Buniatishvili.',
    n.facts_en = '["Ossia"]'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza-ossia'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1TJvJXyWDYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '39676c3f8b3529a1dac3df87bc795c2e8e610ffc0a99ef24bb7588e3b431736f'
  AND SHA2(n.note, 256) = '2415ddda0962b391db3e734349b12a07a19ffb63b60770cc11e8538c5d616efb';

-- mv1-cadenza-ossia 안스네스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Shorter than Fedorova',
    n.note_en = 'It finishes the part where the versions differ in 107 sec, 24 sec sooner than Fedorova. After the versions meet, it closes in 34 sec, 9 sec sooner than Fedorova.',
    n.facts_en = '["Ossia"]'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza-ossia'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'D2XmAkB8mk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7f120eb061c48b07edc12d32a9480f75485b8d1fa3da35ec9021f982c649afd8'
  AND SHA2(n.note, 256) = 'e333d811ed3745c2d7fd1afde59637427ba2cfbfcd7b5ff86f7b0b6adac462dc';

-- mv1-cadenza-ossia 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Buniatishvili presses on, Fedorova takes time',
    fp.note_en = 'The part where the versions differ takes Buniatishvili 100 sec and Fedorova 131 sec. After the versions meet, Fedorova is also 6 sec longer.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv1-cadenza-ossia'
  AND SHA2(fp.title, 256) = '73a36fcae367d6ad3c38b015f7e9788321143b2e6f5b91fb2ea7263fa09838ba'
  AND SHA2(fp.note, 256) = 'db3100c0a4f2cf99aeaa1f4be341fa480bfb580b3b9a182ecc2d5843372bae9e';

UPDATE performance_sectors
SET description_en = 'One of the variations that follow the piano''s entry. In this movement the orchestra alone plays the theme, introduced by the oboe, and its first two variations over some thirty bars before the piano comes in, and the theme is developed in the remote key of D-flat. The performances differ widely in **tempo**: this passage takes from 1 min 23 sec to 1 min 43 sec.'
WHERE piece_id = 226 AND sector_key = 'mv2-highlight'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '613f1ef1168250da2bce87fa10d3959b0ea73a8c54d4e3201d0bd015e3dec9da';

-- mv2-highlight 루간스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried pace',
    n.note_en = 'At 1 min 43 sec, it is 15 sec longer than Andsnes. It falls a little further behind at each matching point and is already more than 6 sec behind by the middle.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'v7QALY4aBK4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'eb262cb1873523ae44ee27484d6ea423fa659b61f458b6e4a5b4e7cdf865ca36'
  AND SHA2(n.note, 256) = 'd6f392da7852123626b1e5e5a9529d462e345a390632ba64ee837ed0ddf5507b';

-- mv2-highlight 부니아티슈빌리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A hurried close',
    n.note_en = 'The shortest of the six at 1 min 23 sec, 5 sec shorter than Andsnes. Half of that difference comes in the very last passage.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TLpufG9s0QY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6a5946fd2d7116e1d3aa470a5c7555273478bbbe79d54600db3ee1079227f0ac'
  AND SHA2(n.note, 256) = 'a306e28ace89f91fa2316b992926b09abe00cc35f5c47268ae9ae110bef9c6a6';

-- mv2-highlight 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A soft, sinking close',
    n.note_en = 'It falls gradually behind Andsnes and finishes 7 sec later. It spends 4 sec more than Buniatishvili on the final passage and takes it down to its softest.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1TJvJXyWDYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'be7313d5834097c97f536fa8e599608229ff16cc4c700d82b38d957a694cec79'
  AND SHA2(n.note, 256) = 'd887c34805a57316ffc29ea630294d75f3c5a912b3c560e55fdff6bff98cb10d';

-- mv2-highlight 안스네스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '1:28, the same as Yunchan Lim',
    n.note_en = 'At 1 min 28 sec, it is the same length as Yunchan Lim. It reaches its loudest spot 9 sec before Yuja Wang does.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'D2XmAkB8mk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd99c77c7dea0c655df615d42e896c6e878e7c74f1cc9282ac964934511ca3dfb'
  AND SHA2(n.note, 256) = '34143ee26e66896cd44ab17c54fab9c041bfa5db51ff43893da3862bfdec386e';

-- mv2-highlight 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Hurrying the early part',
    n.note_en = 'It hurries the early part and runs 3 sec ahead of Andsnes. It reaches its loudest spot 12 sec before Yuja Wang does.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'DPJL488cfRw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9972bfb13b4f57f2d321cd4952adcd2fc73943572610d932cf2f576e372d831a'
  AND SHA2(n.note, 256) = '47ecf427254a23926556fa452ebdab3ac029ae4cfd5c7f81cf7a20e9ae7bd36a';

-- mv2-highlight 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Slowing after the loudest spot',
    n.note_en = 'It slows markedly after its loudest spot, spending 6 sec more than Buniatishvili on that passage alone. It takes the ending down to its softest and closes at 1 min 41 sec.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '5bX_yRzCuM4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f70c5013e7d9e19e842966790d8e4bec69de7b3018d753bbe4f1e74798578852'
  AND SHA2(n.note, 256) = 'a1b34e057dc565ff6102711a0975e26bc16ff67c2bd8fa7b52da3249998796d4';

-- mv2-highlight 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Brief Buniatishvili, slowing Yuja Wang',
    fp.note_en = 'Buniatishvili places its loudest point early, Yuja Wang late. The gap at matching points grows from 5 sec in the middle to 18 sec at the end.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv2-highlight'
  AND SHA2(fp.title, 256) = '782c59730f9e7502fbdb279c67cd1c8960ca6db33f0de69e62a0619bb05dc829'
  AND SHA2(fp.note, 256) = '8f92a31ce858a2d8133f14c421bb6a56a8cb4d4a8d218a967372f7275f212770';

UPDATE performance_sectors
SET description_en = 'The opening of the third movement, where the piano presents the heroic first theme. It follows the second movement without a break, and the piano plays the first theme over a powerful rhythm that recalls drums and fanfares. The performances differ in **tempo**: this passage takes from 1 min 9 sec to 1 min 21 sec.'
WHERE piece_id = 226 AND sector_key = 'mv3-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '566b96868527241a278545cf2cf44ebe161d2153080af150b435c14209530df1';

-- mv3-opening 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Hurrying from the start',
    n.note_en = 'It hurries from the very start, reaching the same point 3 sec before Fedorova. At 1 min 9 sec, it is the shortest of the six.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '5bX_yRzCuM4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '53f9f2d94e3e175d2ad2f930ae4500caba366a3ec91ce788da3d33c403e26c81'
  AND SHA2(n.note, 256) = 'b6229ea5dbaaa606730f942730945386e1c172f4b062b2481c4018633e44786d';

-- mv3-opening 안스네스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A gradually slowing pace',
    n.note_en = 'It is 8 sec behind Yuja Wang by the halfway point and 12 sec behind at the end. It falls a little further behind at each matching point.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'D2XmAkB8mk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3b261f55185c99ca3c975eb712f169de5bedee4514e75bf400e0361cdd854d0f'
  AND SHA2(n.note, 256) = '8abbdd52cf6ca9300b11dd55998bd222217738a6d64b00ee62b0ac06baab0646';

-- mv3-opening 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Slowing as it goes',
    n.note_en = 'It slows as it goes, reaching the same point 6 sec after Buniatishvili. It takes 1 min 20 sec over this passage.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1TJvJXyWDYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c9a2e3dde93e7e373e6ff051b4b9a72e4c588e4c8b343cf70253d8f7e664cca9'
  AND SHA2(n.note, 256) = '556484ea8c9391162d9fd3157f13a7be61e44f27448c98236f816bc7e7e90d31';

-- mv3-opening 부니아티슈빌리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The gap opens in the second half',
    n.note_en = 'At 1 min 14 sec, it is 7 sec shorter than Andsnes. The 4-sec gap in the first half widens to 7 sec in the second.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TLpufG9s0QY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '071bd0c0ab8680f1d9ef25fbf8651512f52cbfc76d3ea4bfc59cca57f8679f9a'
  AND SHA2(n.note, 256) = '805cc6f1f99e03801108898d949a9cbb958b8935c4043cbdd1ffbb116eaadea6';

-- mv3-opening 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Ahead from the first half',
    n.note_en = 'At 1 min 13 sec, it is 7 sec shorter than Fedorova. It is already 4 sec ahead of Fedorova in the first half.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'DPJL488cfRw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8e89655342963e3727e57f9bfbfc30198820b52ae1441ddf17641386d74c713e'
  AND SHA2(n.note, 256) = '9eb9672bbf54f8f09e09f494a0cc5d6e86f546b9f3cdb5c8a68b6d12851d552f';

-- mv3-opening 루간스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '4 sec longer than Yunchan Lim',
    n.note_en = 'At 1 min 17 sec, it is 4 sec longer than Yunchan Lim. It slows a little through the second half, reaching the same point 7 sec after Yuja Wang.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'v7QALY4aBK4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a91b1d3b7cb2ef331bd37bc0c77ba504596a1b9bdbd8164328a50b7b4340d0bf'
  AND SHA2(n.note, 256) = '01aabbd275cbf74bf0576369f13175b7f43f12d47d4d8975c9a70b7259b19ca9';

-- mv3-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Hurrying Yuja Wang, slowing Andsnes',
    fp.note_en = 'Yuja Wang hurries from the start and finishes in 1 min 9 sec. Andsnes falls behind at each matching point and reaches the loudest point 11 sec later.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-opening'
  AND SHA2(fp.title, 256) = '361757026c3d713e3733f77fd4854e8575655424fa17f3e8f870ca71126f430c'
  AND SHA2(fp.note, 256) = '502f5d6d504ecf9c14bb97cd45bd66fe8242ef21a1ede6062f9e40c56ba7d5b9';

UPDATE performance_sectors
SET description_en = 'The final passage that closes the whole concerto. At the height of the second theme the orchestra suddenly breaks off and a tense crescendo follows; the piano then announces the climax of the second theme with powerful chords and closes in D major with thick staccato chords and a four-note rhythm. The performances differ in **how long they take from the orchestra''s break to the final chord**: from about 1 min 40 sec to about 2 min 5 sec.'
WHERE piece_id = 226 AND sector_key = 'mv3-climax'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '793bf8c7f0be8c552c32a0400ad68d631195148a32422572529c118f7753de82';

-- mv3-climax 임윤찬
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Reaching the break early',
    n.note_en = 'It reaches the orchestra''s break 21 sec sooner than Andsnes. From the break to the final chord, it takes about 13 sec longer than Andsnes.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'DPJL488cfRw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e1ebcbfa580cd56d14390ccc772f4b14c9b8e1a2a4f27e6eff4c06bf98cf84df'
  AND SHA2(n.note, 256) = '72533e72728809d8785ea64e323c13791d01384905943cd9e664fb5a32e5a658';

-- mv3-climax 안스네스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Long before, short after',
    n.note_en = 'It takes 3 min 15 sec to reach the orchestra''s break. From the break to the final chord it takes 1 min 39 sec, more than 25 sec shorter than Lugansky.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'D2XmAkB8mk0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'bc183f9287aa223d2b12046715811e2fae78b09a5a98601920a700a7c97855a6'
  AND SHA2(n.note, 256) = 'b0deb56bc80ab87e4db6efec816bf4476dc54e195a3be79273e96fcc5144dc0e';

-- mv3-climax 루간스키
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Over two minutes after the break',
    n.note_en = 'It reaches the break at about the same pace as Andsnes. From the orchestra''s break to the final chord it takes 2 min 6 sec, about 23 sec longer than Buniatishvili.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'v7QALY4aBK4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'cd8c147b50c8db77c1e4397d54d6be01c9a4222668e8ea612a36c8cc52b69202'
  AND SHA2(n.note, 256) = '99c10b67b90341b8dcfc2caf8fee28b310051e8fd4dc282b84bc0cea4d9f2674';

-- mv3-climax 부니아티슈빌리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Hurrying on both sides',
    n.note_en = 'It hurries both before and after the break, finishing nearly 40 sec before Lugansky. From the orchestra''s break to the final chord it takes 1 min 43 sec.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'TLpufG9s0QY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd7c9d497a153d5f8a1cf73b6b3e16e0d64a047235678ffde6a53c1e226b804f4'
  AND SHA2(n.note, 256) = '11eb7c56af8d20026db229a2de2f8044d5e49dbbc9d491a56cbae2e7f47ee286';

-- mv3-climax 유자 왕
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Saving power for the end',
    n.note_en = 'Unlike the other five, it is loudest on the final four-note rhythm. After the orchestra''s break it takes about 22 sec longer than Buniatishvili.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '5bX_yRzCuM4'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1fa5676af88c3cf042e430d887b1eaa72cc6bf4c07145038ff096792c153feb4'
  AND SHA2(n.note, 256) = '2246432ec9c1cab83f240b899546abad07c47caa3351cf0f77bf78879c0b074d';

-- mv3-climax 페도로바
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '20 sec more after the break',
    n.note_en = 'It reaches the orchestra''s break 12 sec later than Yunchan Lim. After the break it takes about 20 sec longer than Andsnes to reach the final chord.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1TJvJXyWDYw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd7a958e961355381447ab1a2334818460888cf295811a76a3b7c7c64140dd5cc'
  AND SHA2(n.note, 256) = 'bf183f7c64ba638a6b87417c8032c2c1f543f8b18de97729c6008482ba374d88';

-- mv3-climax 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Lim hurries the first part, Andsnes takes it long',
    fp.note_en = 'Yunchan Lim reaches the orchestra''s break 21 sec before Andsnes. After the break it reverses: Andsnes closes on the final chord about 13 sec sooner.'
WHERE s.piece_id = 226 AND s.sector_key = 'mv3-climax'
  AND SHA2(fp.title, 256) = '3e2a00d0a244d62defe9dd60ca34d3ebacb33384cfc389aff5589f2fb1f53619'
  AND SHA2(fp.note, 256) = '0b1b4fb6b0706219c8c4067b6e7bc8b1545ca13e98131fc7d3ddf690d5884922';
