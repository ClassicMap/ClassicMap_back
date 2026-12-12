-- 노트 없던 2026-09 시드 12구간(listening-notes-backfill-2026-12-12)의 듣기 노트 영어.
-- 한국어는 짝 PR 의 seed_pipeline/curation/listening-notes-backfill-2026-12-12/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다. 이 마이그레이션은 그 노트 적재 직후에 배포한다.
-- 한국어가 그 60줄과 똑같을 때만 영어를 넣으므로, 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 구간은 작품·구간 키로, 연주는 영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'A nocturne in which the right hand sings the same song again and again with more and more ornament, over a wide left-hand accompaniment in 12/8. Just before the end it surges once, passes through a short cadenza and closes quietly. **The overall pace** differs most: the moment they reach the surge varies by up to 16 sec.'
WHERE piece_id = 131 AND sector_key = 'whole-work'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '5c9d962f20dd15693f9078fc3c1817ad0a0da7f91269abafb41233f64e9343b6';

-- 131 whole-work 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Brisk Cho, unhurried Rubinstein',
    fp.note_en = 'Cho is about 17 sec shorter. He also reaches the big surge 16 sec earlier.'
WHERE s.piece_id = 131 AND s.sector_key = 'whole-work'
  AND SHA2(fp.title, 256) = '0faeb0be026992a8f0de9fa06205a890a7f7dd044368c1969eba7edbc773c23f'
  AND SHA2(fp.note, 256) = '42c570a33f5cab1f95e9a898710294aa04a678f46b5f9a1c6013f8b85a97f53c';

-- 131 whole-work EvNsPyp5O2I
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Same length as Rubinstein',
    n.note_en = 'At 3 min 54 sec, the same length as Rubinstein. Just before the surge it holds back less than Rubinstein.'
WHERE s.piece_id = 131 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'EvNsPyp5O2I'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '93a28f8c5d2a9ae15d4ff862970a11064819f61509f88425bd749e7097cef629'
  AND SHA2(n.note, 256) = '65e9ccea70c7cc2aad2f52b025724235e073a39f021851e393a0a2e21dcbc786';

-- 131 whole-work Nu48Z45ibxQ
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The deepest drop before the surge',
    n.note_en = 'Just before the surge it drops the quietest of the three, then builds at once. At 3 min 54 sec, the same length as Lang Lang.'
WHERE s.piece_id = 131 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Nu48Z45ibxQ'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f7b2073a8ab54c2339efd5fa3eb33d67e1f200e1097968279295c66dab3c02bd'
  AND SHA2(n.note, 256) = 'b6f7fc54c859e83fb0443f7313464c9e15eb9668b6d85467f50fe9848d08bdb8';

-- 131 whole-work QR10Od1cLaM
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Reaching the climax 16 sec earlier',
    n.note_en = 'At about 3 min 37 sec, about 17 sec shorter than the other two. It also reaches the surge 16 sec earlier.'
WHERE s.piece_id = 131 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'QR10Od1cLaM'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8cf3ed238107b57569974c33198349260f3c8088a945271e9eb0b6070dcb3d7a'
  AND SHA2(n.note, 256) = 'd3c8240bb43ca175dde091f401d4b0b641b32de5a15db70c25ab813a01df44f8';

UPDATE performance_sectors
SET description_en = 'A prelude that repeats A♭ like falling raindrops throughout. After the D♭ major song, the C♯ minor middle section starts low and surges twice, then the opening song returns and ends quietly. They differ most in **how long they draw out the music after the opening song returns**: from 1 min 31 sec to 2 min 33 sec.'
WHERE piece_id = 446 AND sector_key = 'whole-work'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '537cfcca4ad84df7b4eefc744efd5f1855012c206a7210997aab3fc76f3db353';

-- 446 whole-work 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Long Lang Lang, short Horowitz',
    fp.note_en = 'Lang Lang is 1 min 38 sec longer. More than half of that difference comes after the opening song returns.'
WHERE s.piece_id = 446 AND s.sector_key = 'whole-work'
  AND SHA2(fp.title, 256) = 'dbb7fba546ad1c9ae35f3837ccee721496066441248ab8e241069c305408ffeb'
  AND SHA2(fp.note, 256) = '69c3ecbc2c01c14087e60818f1d9f9bce1b609f37c89d80b30d5d01e8c7569cd';

-- 446 whole-work R2d2spnXyLA
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Raindrops with a long close',
    n.note_en = 'At 6 min 27 sec, 1 min 28 sec longer than Cho. It spends 2 min 33 sec after the opening song returns alone.'
WHERE s.piece_id = 446 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'R2d2spnXyLA'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '22c326ee106f4f2a9f090737d384235c26556c12b3c4636af9b80724b90aa29e'
  AND SHA2(n.note, 256) = '1c3aab990c1f32d4fb1ece5809015694d64d50fa9a9cbb468e5c01a55057997f';

-- 446 whole-work Sh03YXzvDF4
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The song comes right back',
    n.note_en = 'At 4 min 49 sec, the shortest of the three. As soon as the big section ends it drops quietly straight back into the opening song.'
WHERE s.piece_id = 446 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Sh03YXzvDF4'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e47b31db1e019e204e8cc20e7e2087e73ff8bd5dd9d9417a0a8dd16226f2138c'
  AND SHA2(n.note, 256) = '49d1c6270ff612490c70c820d02cfea0b138463ea230f8c2ffa34b8ff3da6299';

-- 446 whole-work pCx5g4FnAXU
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A gradual return',
    n.note_en = '4 min 59 sec. Returning to the opening song after the big section, it does not drop at once but grows quiet gradually.'
WHERE s.piece_id = 446 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'pCx5g4FnAXU'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4c0312939f76b6517283dd78c6cce14da98ff3038a2fc4c6341e5cf816d78a4f'
  AND SHA2(n.note, 256) = 'fc6243dfb1094aeb4d31c3ccdca06ad87c36d5546c2d2d0d48ead87ddc76f717';

UPDATE performance_sectors
SET description_en = 'A piece in E major in which triplet arpeggios pass between the hands. In the middle section the rhythm grows sharper, the music becomes very quiet once, and the opening arpeggios return to close. **The overall pace** differs most: from 3 min 58 sec to 5 min 14 sec.'
WHERE piece_id = 224 AND sector_key = 'whole-work'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'a303137f58d3153fff8c308a71aa4f63d6928e6242665ba348976b65bf586f0d';

-- 224 whole-work 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Short Pires, long Pressler',
    fp.note_en = 'Pressler is 1 min 16 sec longer. The difference is not concentrated in one place but spread evenly across the piece.'
WHERE s.piece_id = 224 AND s.sector_key = 'whole-work'
  AND SHA2(fp.title, 256) = 'b0b45307ba6ea1d70a00397e4af0c328c0629a6d84761232e9e826d669cb6eec'
  AND SHA2(fp.note, 256) = '396b3a6ffb73560d173814a1e04447f5941519d0dbdf33c6c166525634ee3545';

-- 224 whole-work JCTQTp1PdnA
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The shortest Arabesque',
    n.note_en = 'At 3 min 58 sec, 17 sec shorter than Ciccolini. Where the first section ends and moves on, it drops deeper than the other two.'
WHERE s.piece_id = 224 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'JCTQTp1PdnA'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2997fa9df50e53ade0fd5d0338e28ba9077b991dc901c190359ef174567c576e'
  AND SHA2(n.note, 256) = 'ce77255645511409062bfa57f4600e1377bc0eb5abb6b691e751b259528b38a2';

-- 224 whole-work Yh36PaE-Pf0
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Louder toward the end',
    n.note_en = '4 min 15 sec. After the opening arpeggios return it builds louder than the other two and plays its loudest after that.'
WHERE s.piece_id = 224 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Yh36PaE-Pf0'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'bdb49864ad7d82325daf4a58fd1a47eb7eade1043bc73f63a4ad32e2da66a430'
  AND SHA2(n.note, 256) = '0ee2f05fcdc4e5bf6cfc8de0038d3efafa482e4e209ce7dc5070fbcdc39c2d0b';

-- 224 whole-work lykFWJirapo
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An Arabesque at an easy pace',
    n.note_en = 'At 5 min 14 sec, 59 sec longer than Ciccolini and 1 min 16 sec longer than Pires. The slow pace is spread evenly through the piece.'
WHERE s.piece_id = 224 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lykFWJirapo'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e3bdd24f6eeeb1a545df86be5b386e26decfcc47b63c28aa4d168bb21ed2ee99'
  AND SHA2(n.note, 256) = 'bc543d084557f7da7854b4d360097663a2bbe3435913f9c525efb2ae43c21f45';

UPDATE performance_sectors
SET description_en = 'An orchestral version of the G minor dance built on a csárdás tune. It drives forward fast, then suddenly slows and speeds up again and again, and the opening tune returns to close loudly. **The pace** differs most: from 2 min 21 sec to 3 min 2 sec.'
WHERE piece_id = 155 AND sector_key = 'whole-work'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '27bdcbba67352c2188c0d126c353b9011199886e237798c06814aaa3bb488931';

-- 155 whole-work 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Jansons, quick Abbado',
    fp.note_en = 'Jansons is 41 sec longer. He always draws out the slow places, and the gap grows after the opening tune returns.'
WHERE s.piece_id = 155 AND s.sector_key = 'whole-work'
  AND SHA2(fp.title, 256) = 'ac85e5a8a171115ee912b9bec6044e48f287c8ce26429e6b5243d8b40836e585'
  AND SHA2(fp.note, 256) = '72e0554c5cd8f1c46c8981ab4066ffb49548e60f1dda8f66cb410d0a57ac76dd';

-- 155 whole-work 4ARjT4QatGY
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A dance that draws out the slow places',
    n.note_en = 'At 3 min 2 sec, more than 20 sec longer than the other two. Every time it suddenly slows, it draws it out longer than the other two.',
    n.facts_en = '["Bavarian Radio Symphony"]'
WHERE s.piece_id = 155 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '4ARjT4QatGY'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'da1662e7c6ba274644028432cd9cdf4903599ff02bd11957f58149c702e6ac19'
  AND SHA2(n.note, 256) = 'e9a2d7d028c4dc59af0a2aec7cb597ccc2987f3f496311f3faa8d51871af3088';

-- 155 whole-work QAMxkietiik
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A dance in 2 min 21 sec',
    n.note_en = 'At 2 min 21 sec, the shortest of the three. Even in the slow places it does not drop as quietly as the other two.',
    n.facts_en = '["Berlin Phil"]'
WHERE s.piece_id = 155 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'QAMxkietiik'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8675f406d29135d984a208fd0b0e172afe5e1506974e87bcf635e767d62df36d'
  AND SHA2(n.note, 256) = '0bbf346f3bf0e8f0eda07e82046922a9fd491e33d9c626e25cadd0fe6543fe6d';

-- 155 whole-work WbhlzOoc2s8
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Between Jansons and Abbado',
    n.note_en = 'At 2 min 41 sec, 20 sec longer than Abbado. In the slowing places it drops a little deeper than Abbado.',
    n.facts_en = '["Academy of St Martin in the Fields"]'
WHERE s.piece_id = 155 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'WbhlzOoc2s8'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ee63429484737e87685938270822301ec5a7397ca99137e371fd122e31f1376b'
  AND SHA2(n.note, 256) = 'e1271a6dc90c77f764518a5845af64b8f141b7130851eee56c0d9d9e21d1fbb1';

UPDATE performance_sectors
SET description_en = 'The first violin sings the tune Haydn wrote as the Austrian Emperor''s Hymn while the other three support it with chords. In the first variation that follows, the second violin takes the tune and the first violin decorates it above. They differ in **pace**: the same passage takes 1 min 55 sec to 2 min 16 sec.'
WHERE piece_id = 86 AND sector_key = 'mv2-poco-adagio-cantabile'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'c17cbf0c704fe0bde577849d9bc156344b1c9052a339ade53718c98a33e6a75c';

-- 86 mv2-poco-adagio-cantabile 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Alban Berg, direct Emerson',
    fp.note_en = 'The Alban Berg is 21 sec longer. Both keep an even pace, so the difference is spread evenly across the passage.'
WHERE s.piece_id = 86 AND s.sector_key = 'mv2-poco-adagio-cantabile'
  AND SHA2(fp.title, 256) = 'd91a2e1c48ccacf563ff447a0c1e704c9f66d0c58b97e5f172a9c74c77a6c937'
  AND SHA2(fp.note, 256) = 'f2b0748e540535094d51326f3b1775bcb4f67e778cb4f8c0a2f4fe439e08eaee';

-- 86 mv2-poco-adagio-cantabile HpVah-JbvxM
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The most unhurried hymn',
    n.note_en = 'At 2 min 16 sec, 21 sec longer than the Emerson. An evenly slow pace from start to finish.'
WHERE s.piece_id = 86 AND s.sector_key = 'mv2-poco-adagio-cantabile'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'HpVah-JbvxM'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '02ba49e92229ab2b53d14037c8b8a716f449ecf1f452489c46563275cf7a90ee'
  AND SHA2(n.note, 256) = '87eef5793b19dcedf3390f2b39136cdb62f131a2e9cfaccad010edf70763eb29';

-- 86 mv2-poco-adagio-cantabile msM3F2Q9334
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A pace in between',
    n.note_en = '2 min 1 sec. 15 sec shorter than the Alban Berg and 6 sec longer than the Emerson.'
WHERE s.piece_id = 86 AND s.sector_key = 'mv2-poco-adagio-cantabile'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'msM3F2Q9334'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'eea8da28d9da7569763376a3a9e709e3f7a686738a3ae4524484f35a0219f7f3'
  AND SHA2(n.note, 256) = '1d8052f3d070a0d63d37d90d860fec96c820229cc0c77e4d00669f3df6815afb';

-- 86 mv2-poco-adagio-cantabile v8ssyi0SvBk
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A deep drop into the first variation',
    n.note_en = 'At 1 min 55 sec, the shortest of the three. Moving into the first variation it drops deeper than the other two.'
WHERE s.piece_id = 86 AND s.sector_key = 'mv2-poco-adagio-cantabile'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'v8ssyi0SvBk'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '69ecb362460d3c45f2f5aa530c7e49dbe6a23a973b482638ee16a4825e9f568f'
  AND SHA2(n.note, 256) = '9f0ca80e3ed752a621479d790c790089640df9681aed96171c43c5758f4ddf75';

UPDATE performance_sectors
SET description_en = 'The opening of the first movement of C.P.E. Bach''s Flute Concerto in D minor. The string tutti starts briskly with the D minor theme, grows quiet once, then builds up again to a loud climax. They differ in **pace**: the same passage takes 1 min 57 sec to 2 min 19 sec.'
WHERE piece_id = 105 AND sector_key = 'mv1-allegro'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '8dee7fb4fab28952764dec5f7d2f3cdd67962e489c535e4999054642392a6d44';

-- 105 mv1-allegro 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Short Galway, long Gallois',
    fp.note_en = 'Gallois is 22 sec longer. Until the first tutti ends, Galway pushes on more loudly.'
WHERE s.piece_id = 105 AND s.sector_key = 'mv1-allegro'
  AND SHA2(fp.title, 256) = '2b1ca430ab317c44aa71e9b3d7fd231d9e0679551d7294a31b0eb11cf1d07727'
  AND SHA2(fp.note, 256) = '640f6e56edc1d75b8209b48a1a543723a1e4a359b2fb3f0a820646303e980460';

-- 105 mv1-allegro 1vHRdmIP6k4
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The first tutti loud to the end',
    n.note_en = 'At 1 min 57 sec, the shortest of the three. It pushes the first tutti at almost full strength until it ends.',
    n.facts_en = '["Faerber · Württemberg Chamber Orchestra"]'
WHERE s.piece_id = 105 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '1vHRdmIP6k4'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '8febb890bd581e98e3ec8e0b64c33179b1e371d8b7840bdc79d7b641a01f402a'
  AND SHA2(n.note, 256) = '890f0fe0abf3162c87716b123e3b871400eb3bbe35d8b7e616f79a9d009c3635';

-- 105 mv1-allegro 9NbgZKZylMU
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An evenly slow pace',
    n.note_en = 'At 2 min 19 sec, 22 sec longer than Galway. It is evenly slower from start to finish, so the difference is not concentrated in one place.',
    n.facts_en = '["Mallon · Toronto Chamber Orchestra"]'
WHERE s.piece_id = 105 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '9NbgZKZylMU'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '56513b304f7455773625e90526edd27bc1eece1ef256fd994ba02102430bb5d5'
  AND SHA2(n.note, 256) = '94b25f7f25a7fe65c281663a14a2a5a195131ab7beb1061a93a49cf03433ee5f';

-- 105 mv1-allegro kP8TlXoZZrU
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A pace like Galway''s',
    n.note_en = '2 min 1 sec. 4 sec longer than Galway and 18 sec shorter than Gallois.',
    n.facts_en = '["Pinnock · Kammerakademie Potsdam"]'
WHERE s.piece_id = 105 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'kP8TlXoZZrU'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b7267d04b26a95c7f9b9efdd4a8927ad2a36d3b1c2f6a033f3358779cdaf919f'
  AND SHA2(n.note, 256) = 'd6f948f6d4f839bcec9e9202ba980f72ca8043812f56b0ced146f4542d0dac3c';

UPDATE performance_sectors
SET description_en = 'The opening of the first movement of J.C. Bach''s Sinfonia Concertante in C major, from the first stroke of the tutti. All three ensembles play on period instruments. They differ most in **how far they drop before the big tutti and how they build into it**, while the pace is almost the same, from 1 min 54 sec to 2 min 1 sec.'
WHERE piece_id = 108 AND sector_key = 'mv1-allegro'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'b61ddbe685784f66fb58f30f688d445a72694476a385c338b287261908c28388';

-- 108 mv1-allegro 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Halstead at once, Standage step by step',
    fp.note_en = 'Both last 1 min 54 sec. Going into the big tutti, Halstead builds at once while Standage builds over a few seconds.'
WHERE s.piece_id = 108 AND s.sector_key = 'mv1-allegro'
  AND SHA2(fp.title, 256) = 'c59c6370da16a4a6bf44a0fdd744dac5447e5a31d3dfa1574d8e46c9c537f726'
  AND SHA2(fp.note, 256) = '8635c84ec1ba860dd143f46f929ec68aedc1d39a5ca4a67857f2ccc3c583987b';

-- 108 mv1-allegro RnCG3GIP8Gw
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An evenly slightly slower pace',
    n.note_en = 'At 2 min 1 sec, 7 sec longer than the other two. An evenly, slightly slower pace from start to finish.',
    n.facts_en = '["Collegium Aureum"]'
WHERE s.piece_id = 108 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RnCG3GIP8Gw'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '133d14cc249e19ca805d34b8e68a1e8649cdad088d10745bf5bc4f2d30720e32'
  AND SHA2(n.note, 256) = 'f4406d2672e6be7ba96eb4320abb0ea82992da85af4dc8c38ccf620f17508d03';

-- 108 mv1-allegro cLXuJitvqhI
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Dropping low, then all at once',
    n.note_en = 'Before the big tutti it drops the deepest of the three, then builds at once. At 1 min 54 sec, the same length as Standage.',
    n.facts_en = '["The Hanover Band"]'
WHERE s.piece_id = 108 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'cLXuJitvqhI'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd1bf323163d5dfb3971fa0295a60752389319105c9302058af792c522eca742e'
  AND SHA2(n.note, 256) = '60a84d7915c7e97f5450e5c6b827c84d09bcacfb0aec8dbc870747193b99abe4';

-- 108 mv1-allegro vr2IdnKZYP8
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A tutti built over a few seconds',
    n.note_en = '1 min 54 sec, the same as Halstead. Going into the big tutti it builds more slowly than Halstead.',
    n.facts_en = '["Academy of Ancient Music"]'
WHERE s.piece_id = 108 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'vr2IdnKZYP8'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '54adbf0db05b50b0d6269e992d9024696eacc0765ce6f59877b411e4a795b30b'
  AND SHA2(n.note, 256) = '565f73d941329e8ba348f5ceb27e79c433f3d91bc99b9541cb1597dc1abae121';

UPDATE performance_sectors
SET description_en = 'The opening of Clementi''s sonata depicting the grief of the abandoned Dido. The slow introduction (Largo patetico e sostenuto) moves through sighing chords, surges once, and after a long rest the fast section begins. They differ in **how long they draw out the slow introduction**: from 1 min 16 sec to 1 min 49 sec.'
WHERE piece_id = 115 AND sector_key = 'mv1-largo-allegro'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'cc14e5c67e60df481c21feeba8487e0dfb6543dbaca14ccfa6bd61d9866211b4';

-- 115 mv1-largo-allegro 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried De Palma, quick McCabe',
    fp.note_en = 'The slow introduction lasts 1 min 47 sec with De Palma and 1 min 16 sec with McCabe. McCabe also comes in more strongly from the first chord.'
WHERE s.piece_id = 115 AND s.sector_key = 'mv1-largo-allegro'
  AND SHA2(fp.title, 256) = '6283db023dd778ce1a7f3b2ba3fa37847a787ac25da88aca2669a5873a74591c'
  AND SHA2(fp.note, 256) = '55a72060c22f665f58deb4738047a82bda878a7e7e635419de16fe0fb595eddd';

-- 115 mv1-largo-allegro 645PN3ig7Bs
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An introduction that surges early',
    n.note_en = 'It spends 1 min 47 sec on the slow introduction. Early in the introduction it surges loudly sooner than Shelley.'
WHERE s.piece_id = 115 AND s.sector_key = 'mv1-largo-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '645PN3ig7Bs'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '36d599aa194eaf16a0324722d98aea9e22a9697dfb98c768f04c765880c0ff4e'
  AND SHA2(n.note, 256) = 'd0ab62bb243a1e2accbd6635a333d3ec3ec875249b3855a4ea359d013255aede';

-- 115 mv1-largo-allegro H8RaGYZyiys
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The same pace as De Palma',
    n.note_en = 'The slow introduction takes 1 min 49 sec, almost the same as De Palma. At the end of the first phrase it does not drop as deep as the other two.'
WHERE s.piece_id = 115 AND s.sector_key = 'mv1-largo-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'H8RaGYZyiys'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '605d78dd26907375b9e0631cd9fd816bc9d63a5c3a85073a1f2ef495a742ddd1'
  AND SHA2(n.note, 256) = 'd6351d6ca2db6072617c5ee139cf7a5ad7f017794c9b1b1eb4ebbeda1b8115b0';

-- 115 mv1-largo-allegro zkDukLfjJsg
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An introduction 30 sec quicker',
    n.note_en = 'It finishes the slow introduction in 1 min 16 sec, more than 30 sec quicker than the other two. It comes in more strongly than the other two from the first chord.'
WHERE s.piece_id = 115 AND s.sector_key = 'mv1-largo-allegro'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'zkDukLfjJsg'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '20057d785f24b5b1150e4ac3546b30abb168f205cca1788f0cc8e4e44f12b630'
  AND SHA2(n.note, 256) = '90a7d220bc44cd3431fc3dd08d8d78a8e0d2dab41f92aa09483fb9c11fcde08b';

UPDATE performance_sectors
SET description_en = 'The opening of Bruckner''s Seventh, where the cellos bring in the long, broad first theme over string tremolo. The theme sinks quietly twice and builds again, up to the point where the orchestra first bursts out loudly. **The pace** differs most: the same passage takes 1 min 26 sec to 1 min 52 sec.'
WHERE piece_id = 183 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '858dbf17db13c1da0740d0caa20331734871daad33b927b6b6f3e222ff4e1a33';

-- 183 mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Quick Karajan, unhurried Nelsons',
    fp.note_en = 'Karajan is 24 sec shorter. Nelsons draws out the second build more quietly and then bursts out at the end.'
WHERE s.piece_id = 183 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = 'b3d9376e291bb6f9bba2855c246e72e62ef080b879d9b96ecdb9e4d1aa85c210'
  AND SHA2(fp.note, 256) = 'aee8b8828de51ef738d18e662d5790e6debce9a00598f28c703c0a16a3a6e62b';

-- 183 mv1-opening Re-Bzo0OT3w
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An early rise on the second build',
    n.note_en = 'At 1 min 52 sec, 2 sec off Nelsons. In the second build it rises loudly earlier than Nelsons.',
    n.facts_en = '["Royal Concertgebouw"]'
WHERE s.piece_id = 183 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Re-Bzo0OT3w'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f5fc2428bfe97250cae6f42877cdd58a548859bed6c7648f90e04b67dc67c77f'
  AND SHA2(n.note, 256) = 'f282976e7a149dbe17a7dcf84f681c16b49efe1fd9c720ff7734675796ceb34b';

-- 183 mv1-opening bSYSXB93i-4
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'An opening in 1 min 26 sec',
    n.note_en = 'It finishes the same passage in 1 min 26 sec, more than 24 sec quicker than the other two. After the first theme it does not drop as quietly as the other two.',
    n.facts_en = '["Vienna Phil"]'
WHERE s.piece_id = 183 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'bSYSXB93i-4'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'eec0ad6b19742fd96c7e73cbbbd1a082553f72e3ce60dc06a8a481eb81698d75'
  AND SHA2(n.note, 256) = '08b9b3efa3a7d822615b788ed3bd5d7cb7a9459d6b3a078ed8d9321bae3a871c';

-- 183 mv1-opening zEYE21Lgi8s
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'Bursting out at the end',
    n.note_en = 'It draws out the second build more quietly than the other two, then bursts out loudly within the last 10 sec.',
    n.facts_en = '["Gewandhaus"]'
WHERE s.piece_id = 183 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'zEYE21Lgi8s'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '240ec2b09a0e656ed50f818c4c211a294dffa0aa464cb8a0cb429a9f604763c5'
  AND SHA2(n.note, 256) = 'f974213def477a84aa6f2c2ae7fa9493420dd7193e71fa74526335c74869c82b';

UPDATE performance_sectors
SET description_en = 'The opening of Franck''s symphony, where the low strings slowly ask a three-note motif. The motif repeats over changing harmonies, surges and then grows quiet again. They differ greatly in **how long they draw out the slow introduction**: the same passage takes 1 min 19 sec to 1 min 57 sec.'
WHERE piece_id = 180 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'be6673572a0be70a59a43e66323d01c58956a039c606de2af503d995e56365e2';

-- 180 mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Slow Bernstein, direct Ozawa',
    fp.note_en = 'Bernstein is 38 sec longer. Ozawa goes straight to the surge, while Bernstein leaves long gaps between the motifs.'
WHERE s.piece_id = 180 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = '5ab33352719270d1c3253c243b865f175ace7e75f9dfe29f05facc6655df8f93'
  AND SHA2(fp.note, 256) = '6dd8e2fe46e9e5736b6ad0353636068193916b63841878caaad03f2e529e2523';

-- 180 mv1-opening 8lab3fiAFhc
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A deep drop after the surge',
    n.note_en = 'At 1 min 19 sec, 9 sec shorter than Dutoit. Where it grows quiet again after the surge, it drops the deepest.',
    n.facts_en = '["Boston Symphony"]'
WHERE s.piece_id = 180 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '8lab3fiAFhc'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a1d1fba913858fe35f80dbda4a346580511bed0a359810add4630d27b52d873e'
  AND SHA2(n.note, 256) = '6b93e8008642e24b15197fb5227c67db7d2e69efe78ebd91ef27405d1647e519';

-- 180 mv1-opening EiIN3EMi1T4
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A clearly opened introduction',
    n.note_en = '1 min 28 sec. It plays the motif more strongly than the other two from the start, and the difference lasts until the surge.',
    n.facts_en = '["Montreal Symphony"]'
WHERE s.piece_id = 180 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'EiIN3EMi1T4'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '935e12450055aaf19ea40cb5696e6c84e1e371c192259581ae6ce4a01939fdea'
  AND SHA2(n.note, 256) = '3eaccc7b47a14e8896f5f341b4cb405657b52ac53e93cb7ebc00896162c1fb9d';

-- 180 mv1-opening J3lnwOzHIuA
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The slowest introduction',
    n.note_en = '29 sec longer than Dutoit and 38 sec longer than Ozawa. It leaves the gaps between the motifs quieter than the other two.',
    n.facts_en = '["Orchestre National de France"]'
WHERE s.piece_id = 180 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'J3lnwOzHIuA'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6be2b484faa756e68ca767782c464f1300ddac2c1c1ea75eaa7b7b33e36d1290'
  AND SHA2(n.note, 256) = '672b79c632a3170b3f95ad8c4ceaf1ed53560b8a883b13533fd82137e053a3d2';

UPDATE performance_sectors
SET description_en = 'Woodwinds, harps and muted strings keep up a gentle murmuring figure while the low strings sing the sunrise theme. The theme grows until the whole orchestra sounds loudly, quiets again and rises once more. They differ in **how slowly they build**: the same passage takes 1 min 34 sec to 2 min 11 sec.'
WHERE piece_id = 234 AND sector_key = 'lever-du-jour'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '86e055d4693acd96dd7911f1147aae1c6349f7a779003f2e35f63bfe5bb671ba';

-- 234 lever-du-jour 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Unhurried Muti, direct Abbado',
    fp.note_en = 'Muti is 37 sec longer. Muti reaches the loudest point after 1 min 15 sec, Abbado after 55 sec.'
WHERE s.piece_id = 234 AND s.sector_key = 'lever-du-jour'
  AND SHA2(fp.title, 256) = '0ca0770cf1462437c925fdd600846ae79c91a84d36d5b6cf6b91b45bb70d793c'
  AND SHA2(fp.note, 256) = 'b7f707cce77841676f824523b21219b0750f71a8ae668c78e1c11252c9d2ae35';

-- 234 lever-du-jour 92TSV_kL_p4
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The most slowly built sunrise',
    n.note_en = 'At 2 min 11 sec, 30 sec longer than Dutoit. It takes 1 min 15 sec to reach the loudest point.',
    n.facts_en = '["Philadelphia"]'
WHERE s.piece_id = 234 AND s.sector_key = 'lever-du-jour'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '92TSV_kL_p4'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6113bb42329293e46c68bd7a730b21045269975346d8da56edcfd50cea5a5060'
  AND SHA2(n.note, 256) = 'aa6bf400ebab4e73bd58c79262dc4c145d5a7425083dad6f7fcd6228c83ca995';

-- 234 lever-du-jour Gfujg6ECsz8
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A climax after 55 sec',
    n.note_en = 'At 1 min 34 sec, the shortest of the three. It reaches the loudest point after 55 sec.',
    n.facts_en = '["London Symphony"]'
WHERE s.piece_id = 234 AND s.sector_key = 'lever-du-jour'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Gfujg6ECsz8'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c05186e1739a0d581d45cf168b59e2af0c32aff62d2296d3412722982e761691'
  AND SHA2(n.note, 256) = 'd6edf0c90f412a330d02d169a2b13b187fb91614167e74331544152970e47d94';

-- 234 lever-du-jour OiVOvVao2v4
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A sunrise like Abbado''s',
    n.note_en = 'At 1 min 41 sec, 7 sec off Abbado. It opens the first figure more quietly than Muti and Abbado.',
    n.facts_en = '["Montreal Symphony"]'
WHERE s.piece_id = 234 AND s.sector_key = 'lever-du-jour'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'OiVOvVao2v4'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2d0625792c9accb52b619bffbddf19e0d37902fdef36c98942cf6611edc83805'
  AND SHA2(n.note, 256) = 'a1c97b2e14e60bb0f8e59a9be7c4e25f8c9eb9fdd9cd0cbd28dd15bf4834e0f7';

UPDATE performance_sectors
SET description_en = 'Over very quiet string chords held slowly from start to finish, the trumpet asks the same question seven times and the woodwinds answer more and more wildly. The last question gets no answer and only the strings remain. **The strings'' pace** differs, so the piece runs from five to seven minutes.'
WHERE piece_id = 370 AND sector_key = 'whole-work'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '9efb95f66e792afe7684b6fff45d49debbf63363db745c43d740ba94535ecdeb';

-- 370 whole-work 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Slow Tilson Thomas, direct Gielen',
    fp.note_en = 'Tilson Thomas is 1 min 57 sec longer. He leaves much longer gaps between the questions.'
WHERE s.piece_id = 370 AND s.sector_key = 'whole-work'
  AND SHA2(fp.title, 256) = 'e46f42f5213c18dd51bcfd96269aa1694787fb802bcd5d2e69c091af59d20f5d'
  AND SHA2(fp.note, 256) = '7b492df9c50b77aeaeb89f85ce7d77f1e6c174004d8f115950f4813e4541618b';

-- 370 whole-work 8tNA_DbpJjU
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A clear last question',
    n.note_en = '6 min 7 sec. It has the unanswered last question played more clearly and loudly than the other two.',
    n.facts_en = '["New York Phil"]'
WHERE s.piece_id = 370 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '8tNA_DbpJjU'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'fd432056ee5c3f83348ddb0338c80912682a0d4fd5f2d4a737938b1f314addf8'
  AND SHA2(n.note, 256) = '467d079aa5e2290517707eca95940ed7e32015eb5b1ee7112676d6923c648aef';

-- 370 whole-work aimFnsvv-3Q
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'The slowest question',
    n.note_en = 'At 7 min 12 sec, 1 min 5 sec longer than Bernstein. It takes over 1 min 40 sec before the first question alone.',
    n.facts_en = '["Chicago Symphony"]'
WHERE s.piece_id = 370 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'aimFnsvv-3Q'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3c4ac80145cbc66c7e5b97b01e21b3f9920410002129f0dafae3925b96bae9cb'
  AND SHA2(n.note, 256) = 'de5f7fc2501b0d915235d8aa178ed9e91f91d585d4073d500a4c6a4ad430cc80';

-- 370 whole-work lXjhwCKJw6s
UPDATE performance_listening_notes n
JOIN performances pf ON pf.id = n.performance_id
JOIN performance_sectors s ON s.id = pf.sector_id
JOIN performance_sources ps ON ps.id = pf.performance_source_id
SET n.headline_en = 'A question that starts early',
    n.note_en = 'At 5 min 15 sec, the shortest of the three. The wait for the first question is also 19 sec shorter than with Bernstein.',
    n.facts_en = '["SWR Baden-Baden and Freiburg"]'
WHERE s.piece_id = 370 AND s.sector_key = 'whole-work'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lXjhwCKJw6s'
  AND pf.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'bdc725f08446f33a02ee017802ed5bebf4241a34257608612db72a32f9745743'
  AND SHA2(n.note, 256) = 'dcaf6b29af7a23d25b069dc092e1cda08334c3df1420660beaa17501fef474f2';
