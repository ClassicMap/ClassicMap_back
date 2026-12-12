-- 드보르자크 교향곡 9번 「신세계로부터」(작품 197) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-197/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 28줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The passage in the first movement where the slow introduction ends, a short pause follows, and the fast Allegro molto begins. The horns quietly present the E minor first theme, the woodwinds answer, and the full orchestra carries the theme on loudly. The performances differ in **pace**: from 50 sec to 57 sec to the end of the passage.'
WHERE piece_id = 197 AND sector_key = 'mv1-allegro-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '83ed8c1bad2b33997270ef323ffe1f8f5e7006969d32b68549f3e70ac8ba1fda';

-- mv1-allegro-opening 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The most unhurried first theme',
    n.note_en = 'It reaches the end of the passage in 57 sec, the longest of the five. The part after the second build takes 29 sec, about 4 sec longer than Orozco-Estrada.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv1-allegro-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Mktup3NgjPk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e1a976e426f6ebaa306b12523eb0c36389299077f12d89efdfd99b9676f85a10'
  AND SHA2(n.note, 256) = '4c9329fb85e51755898dc800738c7cf28c0489ee61619d2ff627026020f8a431';

-- mv1-allegro-opening 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '7 sec shorter than Karajan',
    n.note_en = 'It reaches the end of the passage in 50 sec, 7 sec shorter than Karajan. The part after the second build is about 4 sec shorter.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv1-allegro-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'jOofzffyDSA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '60f85fd555daa0d8f89f46daab0de53d2e6953bcd094a3fe652d8491eaa25540'
  AND SHA2(n.note, 256) = 'fa09141584ac181227708dca46220387e52dc15d88fa18a1a0e49034fe3d991a';

-- mv1-allegro-opening 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Close to Karajan''s pace',
    n.note_en = 'From the first build to the second takes 15 sec, almost the same as Karajan. It reaches the end of the passage in 54 sec, 3 sec shorter than Karajan.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv1-allegro-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'L3qnOrOfcAw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6aa952b008336462a4dca15b1a0080f8b8acecbe8136d3ada5c9fd78aa297dd6'
  AND SHA2(n.note, 256) = '6ab90e7b7b8089e9f7cad8cb7060094ae0a67894cb6f2a4324bb929513779fe8';

-- mv1-allegro-opening 예르비
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The middle pace of the five',
    n.note_en = 'It reaches the end of the passage in 52 sec, 5 sec shorter than Karajan and 2 sec longer than Orozco-Estrada. Up to the first build, all five are close.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv1-allegro-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'uOmaQSqnPfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'df1144245f3d0229d4f8d49948e88c43a12638fbd8377ca004a61ac3e78cfaba'
  AND SHA2(n.note, 256) = 'fb73568fcf6d4b3eea84d14d4aa47ddb17377abb1610f63d5e77b1e3c1eff7e0';

-- mv1-allegro-opening 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Same length as Orozco-Estrada',
    n.note_en = 'It reaches the end of the passage in 50 sec, the same as Orozco-Estrada. Up to the first build it is close to Karajan.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv1-allegro-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'nJ4i-bPIzNY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5eef342fea4eca20d54b6c17e8137586bd03a3e555fb509b5cc2cf51f13b7ff4'
  AND SHA2(n.note, 256) = '5f9650bb56e504ae521c3841bd99f89a529d55b01335ab714eb9e81752cc832b';

-- mv1-allegro-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Karajan, fast Orozco-Estrada',
    fp.note_en = 'Karajan takes 7 sec longer to the end of the passage. The part after the second build differs by about 4 sec.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv1-allegro-opening'
  AND SHA2(fp.title, 256) = 'de6f1d15c5ddae6871b74d0432959c702022ed758f344cf7b990f4304b336ef5'
  AND SHA2(fp.note, 256) = 'c4a3486d20433f5d84749df3502e2efeb4e23968aee334a3cc99486faf0bf7fd';

UPDATE performance_sectors
SET description_en = 'The opening of the slow movement of the "New World" Symphony. Slow chords in the brass and woodwinds swell once and settle, then the English horn sings the first theme over muted strings. The performances differ in **how long they take to sing the theme**: from 1 min 54 sec to 2 min 8 sec to the end of the passage.'
WHERE piece_id = 197 AND sector_key = 'mv2-largo'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'c039176323fb39f8acc98df37711750570b7d580316578a64314ce599daf3032';

-- mv2-largo 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The shortest Largo',
    n.note_en = 'From the chords swelling and settling to the next build takes 86 sec, the shortest of the five. It takes 1 min 54 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv2-largo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Mktup3NgjPk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b1620b61b0b470b1077865f31e0c20f2da47fd89658651b59d5ba76bf7c6ca0e'
  AND SHA2(n.note, 256) = 'f901292f603e8713f0f28f19b46373d809df49d1fa47f505dc3506011b377e0e';

-- mv2-largo 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The longest singing',
    n.note_en = 'From the first chords swelling to the next build takes 97 sec, about 12 sec longer than Karajan. It takes 2 min 8 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv2-largo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'jOofzffyDSA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2f10b56aa0f0b9122b75fa0ca1d1dd2b83304dc553d197d23039f9dcd48e737a'
  AND SHA2(n.note, 256) = '29bbeb1d62f0417eb0ed1a042b4f09b70486dd4c1c99f9cbea289fc25f4f357b';

-- mv2-largo 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Brief opening chords',
    n.note_en = 'The first chords take 13 sec to swell, about 5 sec shorter than Järvi. The theme that follows takes 93 sec, close to Järvi.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv2-largo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'L3qnOrOfcAw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'afc0ac8dc3cd6a29b22f9d50109f4e25eb6c0dfb92b1b197ed407177f0c6e2e2'
  AND SHA2(n.note, 256) = '86df9cae04608f88a1dbc57d64de0ded4c37414ee594b617bba7a6da9f316a79';

-- mv2-largo 예르비
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Long opening chords',
    n.note_en = 'The first chords take 18 sec to swell, about 5 sec longer than Jansons. The theme that follows is close to Jansons.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv2-largo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'uOmaQSqnPfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ea354a73ac237b6d58de8c79043aa6c8af7ef60eacf2b1118ae558210a44ba56'
  AND SHA2(n.note, 256) = '81cb22e36b9fb3638fcdefcf3e8f73c8cb56ec35d2625ad40804e75fde66c5b0';

-- mv2-largo 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A generous theme',
    n.note_en = 'From the first chords swelling to the next build takes 95 sec, about 2 sec shorter than Orozco-Estrada. It is about 9 sec longer than Karajan.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv2-largo'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'nJ4i-bPIzNY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '50872ff760582494dc47bd63715651775bd1b86bf7a924e27f504e42e6c20936'
  AND SHA2(n.note, 256) = '4f0605799bd550d2cfae2c128d7faea54df5cfa50aec0f64a2d9592fe9ea3f9d';

-- mv2-largo 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Short Karajan, long-singing Orozco-Estrada',
    fp.note_en = 'From the first chords swelling to the next build, Orozco-Estrada takes about 12 sec longer. To the end of the passage the gap is 14 sec.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv2-largo'
  AND SHA2(fp.title, 256) = '6282a5c9c65b8e37bde6ba617b449401e2ab93547d25cef232719a55705a87cc'
  AND SHA2(fp.note, 256) = '1806ccb9070c5ab56ed613c71e9fa1dc972a3f43aab1365adac2e5d021f16f4e';

UPDATE performance_sectors
SET description_en = 'The opening of the third-movement Scherzo. After a loud start in fast triple time, the woodwinds trade a short theme, then the full orchestra builds again. The performances differ in **tempo**: from 45 sec to 51 sec to the end of the passage.'
WHERE piece_id = 197 AND sector_key = 'mv3-scherzo-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'ad7540e49aedc79fa0b407e003afcc1a92921cd2fbb6bb7a78725e79bee6a3f1';

-- mv3-scherzo-opening 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A spacious Scherzo',
    n.note_en = 'It reaches the end of the passage in 51 sec, 6 sec longer than Orozco-Estrada. The part after the second build is also about 3 sec longer than Orozco-Estrada.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Mktup3NgjPk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '535c78cb5f5e27ea681e2795124c4979e9501e5f09aff5cc1550d6b11fedb7cf'
  AND SHA2(n.note, 256) = '64f2f13159ef103f8b49064ce3fd7223ae8ea10fb3068f3baf3c27056cd014af';

-- mv3-scherzo-opening 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '6 sec shorter than Karajan',
    n.note_en = 'It reaches the end of the passage in 45 sec, 6 sec shorter than Karajan. From the softening to the next build takes 12 sec, almost the same as Jansons.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'jOofzffyDSA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a592de2b9efcdc8a4b858dacff5e589df7c836102a054f2fd9a5db9356c59001'
  AND SHA2(n.note, 256) = '0c3a18c6aa53dfbead17b39ae2ec6298912555f86adb55b8f0307f336738c916';

-- mv3-scherzo-opening 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Like Orozco-Estrada',
    n.note_en = 'The part after the second build takes 26 sec, almost the same as Orozco-Estrada. It takes 46 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'L3qnOrOfcAw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '19c7c3d391d61297a965e1b404276702b368cde1965fd8991afe4b3be02fb0ac'
  AND SHA2(n.note, 256) = '40a99d9f4130d6008b15d9b7260615b599aab99297cdf5b112be0398ce7520cd';

-- mv3-scherzo-opening 예르비
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An even-paced Scherzo',
    n.note_en = 'It reaches the end of the passage in 47 sec, 4 sec shorter than Karajan. From the softening to the next build is almost the same as Orozco-Estrada.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'uOmaQSqnPfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f53362dc25349564096bca162b12fc5d517abe5e1aae5d0cc50dbb7a9752382b'
  AND SHA2(n.note, 256) = '579e545378ab234c6410430338ed76191c9f2888b29c0143104d7d84051f8c3b';

-- mv3-scherzo-opening 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A late softening',
    n.note_en = 'The loud opening lasts 10 sec, about 2 sec longer than Orozco-Estrada. It takes 48 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv3-scherzo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'nJ4i-bPIzNY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4f0349c397a0612899aa2365515c8e605135d1022ac1199ae2da5f0694bbdb3c'
  AND SHA2(n.note, 256) = '16f33ae125143ba364662666fb812d2398a3057a7158d10a26c12fad23653c82';

-- mv3-scherzo-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Orozco-Estrada, spacious Karajan',
    fp.note_en = 'Karajan takes 6 sec longer to the end of the passage. The part after the second build differs by about 3 sec.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv3-scherzo-opening'
  AND SHA2(fp.title, 256) = '4e2a6d2809f04d245d49f193e7ece63f4e76fd361918a3dcb00fa7a3809b449e'
  AND SHA2(fp.note, 256) = 'c54bd68f4b1d79c2ac0a3668c9c90deb1062682a8ba4990478bd52c8da7a0ac7';

UPDATE performance_sectors
SET description_en = 'The opening of the finale of the "New World" Symphony. The strings repeat a rising two-note half-step figure and grow louder, then the horns and trumpets present the E minor theme loudly. The performances differ in **the pace at which they carry the theme on**: from 1 min 46 sec to 1 min 56 sec to the end of the passage.'
WHERE piece_id = 197 AND sector_key = 'mv4-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '923c9b3b65e5cd05dc07cf4bca287ee2c2902a45d7d981eb23e59bbbaf51eff1';

-- mv4-opening 카라얀
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Same pace as Orozco-Estrada',
    n.note_en = 'Up to the next build takes 44 sec, almost the same as Orozco-Estrada. It takes 1 min 47 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Mktup3NgjPk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6169276bc8e19871bd5bc13dd7c6c9f7864cd3ad5f8240506c0bd128f972097b'
  AND SHA2(n.note, 256) = '6bd81455d849eac257d66663e819101261edfa358cde626e0347020c8222dbfe';

-- mv4-opening 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = '10 sec shorter than Jansons',
    n.note_en = 'It reaches the end of the passage in 1 min 46 sec, 10 sec shorter than Jansons. It is close to Karajan.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'jOofzffyDSA'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4565cbf81a78360b4b81beeb207c5eb415d7633191956e09eed64c44e88967b6'
  AND SHA2(n.note, 256) = '1be0d2ecb114945a8c812539b0ff6cf1b45858bd562c994a1430a706a4dbdc72';

-- mv4-opening 얀손스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The most spacious finale',
    n.note_en = 'From the theme to the next build takes 48 sec, about 5 sec longer than Karajan. It reaches the end of the passage in 1 min 56 sec, the longest of the five.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'L3qnOrOfcAw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '31103ff0c29742cadee6a23674b55116fcdfaf89bca0b3a87d0a1f8b69000852'
  AND SHA2(n.note, 256) = '4408a44b50f1f636e801b098f9a5e860824b717c44c1d1c80796b3c36618cab0';

-- mv4-opening 예르비
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A middle-paced finale',
    n.note_en = 'Up to the next build takes 45 sec, close to Karajan. It takes 1 min 50 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'uOmaQSqnPfw'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c327ef6dadbd81197481c754c80d60fb5f6701e1aa71ee5e2b0297e5ce6117c0'
  AND SHA2(n.note, 256) = '81fdfcb815a7575d05c33a7df77a627b03517fbd5e742acbce43bc3294dc2eae';

-- mv4-opening 아바도
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Järvi',
    n.note_en = 'Both the build and what follows are close to Järvi. It takes 1 min 49 sec to the end of the passage.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'nJ4i-bPIzNY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8809e8334a70b39aaad77a2b501fba22d36737ee245b6fbabd25e82c724985ca'
  AND SHA2(n.note, 256) = '0bf53e732f30ef18bdd042928560830e7488e1182e3d9c7545493dfda6237348';

-- mv4-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Orozco-Estrada, spacious Jansons',
    fp.note_en = 'Jansons takes 10 sec longer to the end of the passage. The gap is 5 sec up to the next build and about 4 sec after it.'
WHERE s.piece_id = 197 AND s.sector_key = 'mv4-opening'
  AND SHA2(fp.title, 256) = '03a0d2724a7089147c118398e329fbcc44a0b9f3060a9fe78f15fa9dc3341d79'
  AND SHA2(fp.note, 256) = 'a5c983835b8290a846208fd4baf2d4a4034913c449ee8f69db8ed2e10680d89e';
