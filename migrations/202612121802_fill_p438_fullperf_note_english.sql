-- 베토벤 교향곡 7번(작품 438) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-438/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 28줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The passage in the first movement where the slow introduction trades the note E back and forth, stops, and the fast Vivace begins. The woodwinds carry the E on in a dotted rhythm, the flute quietly presents the first theme, and the full orchestra takes the theme up loudly. The five performances move at a similar **pace**: from 61 sec to 65 sec to the end of the passage.'
WHERE piece_id = 438 AND sector_key = 'mv1-vivace-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'b7a2ae11849e5dfc40a3c533ccc5b40eb46bbb8b4c528b17c9b417181a597b75';

-- mv1-vivace-opening 클라이버
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A Vivace that closes briefly',
    n.note_en = 'It takes 23 sec to start building, the same as Bernstein. After the second build it takes 12 sec to the end of the passage, 3 sec shorter than Haitink.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv1-vivace-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2Sw97NzvvsE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '72c97b2587a36aa0202c11827d01e0e91983c8fd86a7284051f8d1ad0fce5bd2'
  AND SHA2(n.note, 256) = '5a3d2c7fa298cf7fa39a500b53f9fcee9640019a36db39b8e0eedde0048f3997';

-- mv1-vivace-opening 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried close',
    n.note_en = 'After the second build it takes 15 sec to the end of the passage, 3 sec longer than Kleiber. The time to start building is almost the same as Orozco-Estrada.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv1-vivace-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Rd0HnxWm5CY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ff72b31c435d35612b63f4074db20c89cac3cf2fbc4f54c8cb31063e87ced806'
  AND SHA2(n.note, 256) = '091d104a603158781c50ff8882a6eb02347ac53bc36386842c13a6a4f0ae31c4';

-- mv1-vivace-opening 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace like Haitink''s',
    n.note_en = 'It takes 22 sec to start building and 27 sec to build again, almost the same as Haitink. It takes 63 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv1-vivace-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'fWGCB81TFPQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a04c6869d3a89b165c75d0b6a5aacd41e1f3ee997a80a14169dd1ee2d7646287'
  AND SHA2(n.note, 256) = 'aa506b6e26dd2f8b69bb8d11066e9837b365ede72119b9625f8b7e2c7cb8d1c6';

-- mv1-vivace-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same first steps as Kleiber',
    n.note_en = 'It takes 23 sec to start building, the same as Kleiber. It takes 65 sec to the end of the passage, 4 sec longer than Fischer.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv1-vivace-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UYSooMonRv8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3ff6ffbec4e3cd862813d7d41195479bca1cfc866d82ee41d6c433203e36646e'
  AND SHA2(n.note, 256) = '985a223896be0ecbdf82a548674a09942c9b4a85ddb386189be7e314a4c07f10';

-- mv1-vivace-opening 피셰르
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A short Vivace among the five',
    n.note_en = 'It takes 21 sec to start building, almost the same as Orozco-Estrada. It takes 61 sec to the end of the passage, 4 sec shorter than Bernstein.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv1-vivace-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lx-AUaJaoZY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd0bb05710dc474e0eaaeabb850c5507bc988fda6010560b25d9b4d32362041a2'
  AND SHA2(n.note, 256) = 'ca807dd19da51e1fab269d7dc6367f558c530c82855b22f0c8038faf994b650d';

-- mv1-vivace-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Kleiber closing briefly, Haitink closing at ease',
    fp.note_en = 'After the second build Haitink takes 3 sec longer to the end of the passage. The places where they start building are similar.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv1-vivace-opening'
  AND SHA2(fp.title, 256) = 'd7e2bc9f2d7b7d90bbdc9a78e5252ed9ada58cf0c6e7ab36c2d40e2360552589'
  AND SHA2(fp.note, 256) = 'b1f6f1b084dc0f221e019a6ef7010f5548d7ff8e58d8f636b321ee5540fabd5e';

UPDATE performance_sectors
SET description_en = 'The second movement opens with a single A minor chord in the woodwinds. Then the low strings quietly repeat the theme in a long-short-short-long-long rhythm, and once the theme has gone round, the second violins take it over. The performances differ widely in **pace**: from 81 sec to 1 min 49 sec to the end of the passage.'
WHERE piece_id = 438 AND sector_key = 'mv2-allegretto'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'bdb52623ed7368ea9e3127884008810b0ee4ea0ffcf8188f63c1bb76d309af9d';

-- mv2-allegretto 클라이버
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Haitink',
    n.note_en = 'It takes 81 sec to the end of the passage, almost the same as Haitink. That is 28 sec shorter than Fischer.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv2-allegretto'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2Sw97NzvvsE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c948d55c172bdf022c185d83961c296536bcbf08e1df0c1ffcaf7a1300a2df05'
  AND SHA2(n.note, 256) = '8db6d7b63e2c1a25f7ae8545b377020825d52e346197c1ff952b84487e14ed49';

-- mv2-allegretto 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace on Kleiber''s side',
    n.note_en = 'It takes 30 sec to start getting softer, almost the same as Kleiber. It takes 82 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv2-allegretto'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Rd0HnxWm5CY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ce60959030d7cce7ac0999978d4970b44ba621450cfdecd0899b27e2161099b8'
  AND SHA2(n.note, 256) = 'a3c65f6994f2d63e791e0288e35668f3fcd4f45e54189f33740b77466c7f5869';

-- mv2-allegretto 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The middle pace of the five',
    n.note_en = 'It takes 89 sec to the end of the passage, 7 sec longer than Haitink and 11 sec shorter than Bernstein.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv2-allegretto'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'fWGCB81TFPQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'cf097a82bdec79793354ffd359d473844c4c9ccce424f4b6840e9eee6e39f297'
  AND SHA2(n.note, 256) = '67a9b1b9988da3a6e5fd61658d0796a4a68c035a0856e5495b98c72f4a2b0ac5';

-- mv2-allegretto 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A theme placed slowly',
    n.note_en = 'It takes 37 sec to start getting softer, about 7 sec longer than Haitink. It takes 1 min 40 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv2-allegretto'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UYSooMonRv8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '39722886b31620f1de536a8117f2558923f37375463db39316159bef9bf55bce'
  AND SHA2(n.note, 256) = '8f4af6dbc8cd867e3557eeed20f211bb82c7a3dda95b575adc7b02a2a3d9bbb6';

-- mv2-allegretto 피셰르
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest Allegretto',
    n.note_en = 'It takes 1 min 49 sec to the end of the passage, the longest of the five. After it builds again it takes 51 sec to the end of the passage, about 14 sec longer than Kleiber.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv2-allegretto'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lx-AUaJaoZY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b8dc442b797e93f521efb50cb1729c40f814e6136c8dca61c1d7940631cbb007'
  AND SHA2(n.note, 256) = 'c8dcfb55ff856206bb84f21bf42642a361a35380d4a28d362afa5203276a30a5';

-- mv2-allegretto 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Kleiber, slow Fischer',
    fp.note_en = 'Fischer takes 28 sec longer to the end of the passage. The time to start getting softer differs by about 9 sec.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv2-allegretto'
  AND SHA2(fp.title, 256) = 'bc3c62802b308c02fbedcb3e564e3ce8727311ee68c4a143b92c41feda9ecc57'
  AND SHA2(fp.note, 256) = '909f2b2d62813f5a3db3f2c1738df955aa53fa4a412b8f797887e0bbdfb8df9c';

UPDATE performance_sectors
SET description_en = 'The opening of the third-movement Presto. A loud burst at the start and a quiet answer alternate quickly, and all five performances repeat this first section once before moving on. The performances differ slightly in **pace**: from 35 sec to 39 sec to the end of the passage.'
WHERE piece_id = 438 AND sector_key = 'mv3-presto-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'c7ce4f4e6266d3d77ad019b1bdbd50431682757b0cf3aa6f878fcfbdb84cf6de';

-- mv3-presto-opening 클라이버
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A fast Presto',
    n.note_en = 'It takes 35 sec to the end of the passage, 4 sec shorter than Fischer. The time to start getting softer is similar to Bernstein.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv3-presto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2Sw97NzvvsE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3b68588ac53752e6b17e842ae02e9a15b936b389bb205807481d4d887bd7bf02'
  AND SHA2(n.note, 256) = '7325c840efa1058e787a246a88f2f217a82e719dd54ccc974771e9813c688cd1';

-- mv3-presto-opening 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A roomier pace than Kleiber',
    n.note_en = 'It takes 38 sec to the end of the passage, 3 sec longer than Kleiber. The time to start getting softer is almost the same as Bernstein.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv3-presto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Rd0HnxWm5CY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '39ad76ad9bee029f9a1d023a55fbee5e4d09b9f22de34354b691e1e40a39cb9a'
  AND SHA2(n.note, 256) = 'f5a76e5280080213723c8c0ed40ebc67b50e3e55c5223618985b91bb7d75eb5f';

-- mv3-presto-opening 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried ending',
    n.note_en = 'It takes 39 sec to the end of the passage, 3 sec longer than Bernstein. After it builds again it takes 8 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv3-presto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'fWGCB81TFPQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '083dbe7f1df25439d150935c4ebbf9d83746d3cc2489b8ead2e51ae4bc3e3313'
  AND SHA2(n.note, 256) = '95e52d987ba95816250dd0b1433c8b79ecfef4e1eb09db057e2d0a3210c7c518';

-- mv3-presto-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace like Kleiber''s',
    n.note_en = 'Both the time to start getting softer and the part after it are similar to Kleiber. It takes 36 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv3-presto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UYSooMonRv8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c95ecac29592eb61edd3bbb865a8e0d2d21b3d0a6194305c10fe223bb0d2b8c9'
  AND SHA2(n.note, 256) = '822bcb738e45085c32d45d2e2e5371fce3cd0f44c4e65f0e9d42e01ed04d7f7c';

-- mv3-presto-opening 피셰르
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same length as Orozco-Estrada',
    n.note_en = 'It takes 39 sec to the end of the passage, almost the same as Orozco-Estrada. That is 4 sec longer than Kleiber.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv3-presto-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lx-AUaJaoZY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '5eef342fea4eca20d54b6c17e8137586bd03a3e555fb509b5cc2cf51f13b7ff4'
  AND SHA2(n.note, 256) = 'a3976d4bdff7549ef2ed5577ef2fe4e78a36dcc8fdef8ffb24d22633824a29d6';

-- mv3-presto-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Kleiber, unhurried Orozco-Estrada',
    fp.note_en = 'Orozco-Estrada takes 4 sec longer to the end of the passage. The places where they start getting softer are similar.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv3-presto-opening'
  AND SHA2(fp.title, 256) = '2672590db5b15fd0b63506cdd76144fed22afe21acacc66d4a7cc58d915a0144'
  AND SHA2(fp.note, 256) = '8de8b7c3d00696357c479462b9ee50da16305a5f8347e3981e381643cff3f4b3';

UPDATE performance_sectors
SET description_en = 'The opening of the finale. The full orchestra strikes twice, then the violins drive the fast first theme forward, and the full orchestra takes it up loudly again and again before pulling back at the end. The performances differ in **how long they keep driving**: from 67 sec to 1 min 15 sec to the end of the passage.'
WHERE piece_id = 438 AND sector_key = 'mv4-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'a913a2d59f92b377e34b081fd35ed5681337b7ac33a385c06735c87be87aa402';

-- mv4-opening 클라이버
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Haitink',
    n.note_en = 'It takes 62 sec to start getting softer, similar to Haitink. It takes 68 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '2Sw97NzvvsE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'c948d55c172bdf022c185d83961c296536bcbf08e1df0c1ffcaf7a1300a2df05'
  AND SHA2(n.note, 256) = '1f953f307d9d602d233eaf679e69a0010b542becf762f0c1fec88ce2fe5c7a4b';

-- mv4-opening 하이팅크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A finale that drives straight on',
    n.note_en = 'It takes 60 sec to start getting softer, over 6 sec shorter than Bernstein. It takes 67 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Rd0HnxWm5CY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '605b0374186780216097dcbc3f7623d99d866a359f5b5364e4645cbdd2c1cf20'
  AND SHA2(n.note, 256) = 'be8384673489d5fb4c286d309f9cf905c04d35616ec964593eb95835f4ba05d6';

-- mv4-opening 오로스코에스트라다
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same length as Kleiber',
    n.note_en = 'It takes 61 sec to start getting softer, similar to Haitink. It takes 68 sec to the end of the passage, the same as Kleiber.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'fWGCB81TFPQ'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '687ea3eca70487d7ee4ddb97e997f2e4aacf3851416690f5c27062cc99b47135'
  AND SHA2(n.note, 256) = 'ed8bb28f3300ddfb885bdf9d020832ecd361009167cab25bdc4ba05dd11dd9ca';

-- mv4-opening 번스타인
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The roomiest finale',
    n.note_en = 'It takes 67 sec to start getting softer, the longest of the five. It takes 1 min 15 sec to the end of the passage.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'UYSooMonRv8'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '31103ff0c29742cadee6a23674b55116fcdfaf89bca0b3a87d0a1f8b69000852'
  AND SHA2(n.note, 256) = 'ecf2c7d683df853450a3ca6dbe13ff76aa3cddd1795a4520afbbcdc1464d396f';

-- mv4-opening 피셰르
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Between Haitink and Bernstein',
    n.note_en = 'It takes 63 sec to start getting softer, 3 sec longer than Haitink and over 3 sec shorter than Bernstein.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv4-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'lx-AUaJaoZY'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a5bc7f6dccc54652c81f517d3976266ca8e072c1dcc69e97b570df5e2f82b963'
  AND SHA2(n.note, 256) = 'e5046c64a507f9e61bd556b3a63fd52558353735fd885fb9db8b7fd9498bced6';

-- mv4-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Haitink driving straight on, Bernstein at ease',
    fp.note_en = 'Bernstein takes over 6 sec longer to start getting softer. The end of the passage differs by 8 sec.'
WHERE s.piece_id = 438 AND s.sector_key = 'mv4-opening'
  AND SHA2(fp.title, 256) = 'fcecfdb568866489f133f50834de6cb1c12dc6716b0981fc9620ed036c7e1365'
  AND SHA2(fp.note, 256) = '9e7e6bcfaa4045d4461a3adb9801e4d7b5d6ab2a872b0fc0384cf51edcde90fa';
