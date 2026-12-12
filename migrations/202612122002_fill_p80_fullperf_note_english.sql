-- 베토벤 피아노 협주곡 5번 「황제」(작품 80) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-80/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 32줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'The ''Emperor'' Concerto opens with a big orchestral chord that the piano answers with a passage that sounds improvised. This exchange happens three times, over E♭, A♭ and B♭ chords, and then the orchestra brings in the first theme. The performances differ most in **how long they draw out the passage after the third chord**: from 50 to 61 sec.'
WHERE piece_id = 80 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '1c12fd2ce25cc4612f6c7b0e6d77a1b50da5c16223a13bf0ea374794cff5d608';

-- mv1-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Two long opening flourishes',
    n.note_en = 'It takes 45 sec to reach the third chord, about 5 sec longer than Pollini. Both of the first two flourishes last more than 20 sec.',
    n.facts_en = '["One Korea Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qP9gE8Enxfo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '543ad211d1fc9ec834ea9fe8b4866ef3ea766442f63ce83c68bad6151da1726f'
  AND SHA2(n.note, 256) = '84d812373c6352a5989e77d25341004ffd256d0e401b0d897b24211b753b2734';

-- mv1-opening 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Longest after the third chord',
    n.note_en = 'From the third chord to the end of the passage it takes 61 sec, the longest of the six. Up to the third chord it is similar to Cho.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'VDnQcx9cb5w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '31d17c12760d24221a6361dfc4df2b13aa89d3e48263ef5fad13143b34e3c12b'
  AND SHA2(n.note, 256) = '8563f5bd5be58a30f2038c88c80fcdceab0b4f9ff1f09320fd767ef3f31933d6';

-- mv1-opening 폴리니
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The shortest opening',
    n.note_en = 'From the first chord to the end of the passage it takes 91 sec, the shortest of the six. It reaches the third chord in 40 sec, about 5 sec faster than Cho.',
    n.facts_en = '["Conductor Daniele Pollini · Galicia Symphony Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yTLOQGF-c1E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '4e4af73e737872c7961c0e73b5d44b4628322ce1267b78ed5ad01a8470bfee27'
  AND SHA2(n.note, 256) = '3699dd22853d21916fdbc8d24c930e46d0609f9d88e8d37d0250ed6e057a6617';

-- mv1-opening 라나
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An opening that lingers at the end',
    n.note_en = 'Up to the third chord it is almost the same as Kim. After the third chord it takes 58 sec, 5 sec longer than Kim.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'iSvZY3-geaE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '91dcb51ad8d441baefbfa948c506a13e0bdfe613a725844136e3b3947f0e54ae'
  AND SHA2(n.note, 256) = '6009eb5f98cac2555a64089607c216094a56bac80f5f9e31ad201ac4a246b59b';

-- mv1-opening 김선욱
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A short first flourish',
    n.note_en = 'The flourish after the first chord lasts 18 sec, 3 sec shorter than Cho. The second flourish takes 23 sec, similar to Cho.',
    n.facts_en = '["Conductor Gabriel Feltz"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Uo3DDA6k_X0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3954f4de55a1e70aaee7a6e37c74bde09629845f240ce3f46092878e4b54ce40'
  AND SHA2(n.note, 256) = '1e94134b86b669c19c7027095ed3c2968ad782561b74ca8054754c7fe83b1249';

-- mv1-opening 피에몬테시
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A short close to the opening',
    n.note_en = 'From the third chord to the end of the passage it takes 50 sec, 10 sec shorter than Barenboim. Up to the third chord it takes 42 sec, similar to Rana.',
    n.facts_en = '["Conductor Alain Altinoglu · hr-Sinfonieorchester"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'oYLyfaRxh9o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '45cd10c5622d73854df5563bc99db07411a6c1645b51e24cfabfa50cb02c60d4'
  AND SHA2(n.note, 256) = 'ff81bd4f8d7461c2da8f64301aa2310ed43316f8b7954c209a92cce752021492';

-- mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Long Barenboim, short Pollini',
    fp.note_en = 'Pollini finishes the whole passage 14 sec sooner. After the third chord alone, the gap is 10 sec.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = 'a4752610416df4cbb90196533c8e0dc6aa61b853caa32df32c300b84adbc9a47'
  AND SHA2(fp.note, 256) = 'e844061e1ca967f8387320270d50fb40f6c917881d7a96d6363c4fe492565303';

UPDATE performance_sectors
SET description_en = 'The opening of the slow second movement of the ''Emperor'' Concerto, where muted strings led by the violins sing a hymn in B major. The hymn starts quietly, rises twice and settles again, and ends just before the piano comes in. The performances differ most in **how slowly they take the hymn**: from 1 min 17 sec to 1 min 42 sec.'
WHERE piece_id = 80 AND sector_key = 'mv2-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '55bce4c52e30ed8f2046d6e52449e9d313f2df6f6e4130d3a07d5958778e8256';

-- mv2-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A hymn that opens slowly',
    n.note_en = 'It takes 50 sec to the first rise, similar to Kim. The whole hymn takes 1 min 37 sec, second longest after Kim.',
    n.facts_en = '["One Korea Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qP9gE8Enxfo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ce7204530d2ce108313fa61a8bcad6c8d9b642549ee8ce5dd61e0d76b6361965'
  AND SHA2(n.note, 256) = 'bc8eea09ac24c565b3cde2abfdc51c983b6faae0d9ea36343c2ca1f61d40d8c6';

-- mv2-opening 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The shortest hymn',
    n.note_en = 'It finishes the hymn in 1 min 17 sec, the shortest of the six. The gap to Kim is 25 sec.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'VDnQcx9cb5w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '710a92e6897528bc10e8e87a5492cf2772570dfb64aee1c6a1db3d8327431c54'
  AND SHA2(n.note, 256) = '0503c29d8ead054438f418002c6ce402a16ca008090b72067a8ad12b0143f218';

-- mv2-opening 폴리니
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A hymn that presses on early',
    n.note_en = 'It reaches the first rise in 42 sec, 8 sec faster than Cho. From the second rise to the piano entry it is similar to Cho.',
    n.facts_en = '["Conductor Daniele Pollini · Galicia Symphony Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yTLOQGF-c1E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a9670533fe4d47a4d357cbd13d34a92f279ace96817ae7d7fdf735ca5551dd71'
  AND SHA2(n.note, 256) = '1508cea81591fe1868572d3d258fac36cde6c4b0c511447fc32b6210a808979b';

-- mv2-opening 라나
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A pace close to Cho',
    n.note_en = 'The whole hymn takes 1 min 34 sec, 3 sec apart from Cho. From the second rise to the piano entry it takes 33 sec, the same as Cho.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'iSvZY3-geaE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f31264ab658ecceb7b7a2059a4eeda30ccc85f860b20b6ab7543af106f928c0b'
  AND SHA2(n.note, 256) = '368bf2da178bf3330826b6012b7e9364ca3900d3b3e5bcdd8789d303f1fb1778';

-- mv2-opening 김선욱
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The longest hymn',
    n.note_en = 'It sings the hymn in 1 min 42 sec, the longest of the six. From the second rise to the piano entry it also takes the longest, 36 sec.',
    n.facts_en = '["Conductor Gabriel Feltz"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Uo3DDA6k_X0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '503b6b21b16d61f5d920e0574cd92fc369b99280a178c5426411443fdf46f7bb'
  AND SHA2(n.note, 256) = 'f6ad6b020ed6b3854ffed2b543581dea3a6d22de3d43fb06f2360d11bac3506f';

-- mv2-opening 피에몬테시
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A hymn that flows quickly',
    n.note_en = 'It finishes the hymn in 1 min 20 sec, second shortest after Barenboim. From the second rise to the piano entry it takes 27 sec, similar to Barenboim.',
    n.facts_en = '["Conductor Alain Altinoglu · hr-Sinfonieorchester"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'oYLyfaRxh9o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3f7aea8dc648ce33030f1851c804e2ce8eaeae92649c328079e012fd7df5ff00'
  AND SHA2(n.note, 256) = 'aa5e22458f6c44c456c108ec7b69a607b258e2f1d32462c43d3fbb3bafaa9073';

-- mv2-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Slow Kim, fast Barenboim',
    fp.note_en = 'Kim sings the same hymn 25 sec longer. Up to the first rise alone, the gap is 11 sec.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-opening'
  AND SHA2(fp.title, 256) = '3bdbee6ddabb6e3d0b9cd9ec50d3776dacdaac863fff2d12275f8c0bbe6c596a'
  AND SHA2(fp.note, 256) = '588ce37a742a7f5252f0284b4601158b844975bbfd83388629b675e25332831e';

UPDATE performance_sectors
SET description_en = 'In the second movement (B major) of the ''Emperor'' Concerto, the string hymn ends and the piano comes in for the first time. The piano enters quietly, coming down from a high note, and carries the song on. Only the part heard in the film is included, so it stops in the middle of a phrase. The performances differ in **how slowly they unfold the same passage**: from 46 to 54 sec.'
WHERE piece_id = 80 AND sector_key = 'mv2-piano-entry'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'd88194e13a85104b6329c846740fd87709a97e82194870ab3b5d959f284734e8';

-- mv2-piano-entry 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Piano in the middle of the pack',
    n.note_en = 'It gets through the piano passage in 48 sec, within 1 sec of Barenboim. In the hymn it was 20 sec slower than Barenboim.',
    n.facts_en = '["One Korea Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qP9gE8Enxfo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1b83938f243e2b0e247bef7fbdd5d2b50db9f750039bfb14092420a842ace859'
  AND SHA2(n.note, 256) = 'f377fc9f1e054787412734af8f55f4ad6ac84079a7947bd71e1897f86c521401';

-- mv2-piano-entry 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An ordinary pace, unlike the hymn',
    n.note_en = 'Its hymn was the shortest, but the piano passage takes 48 sec, similar to Cho. It is also within 2 sec of Kim.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'VDnQcx9cb5w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f12d2cca08aa019215b91386a23de7ebd2ed65aac2ba74aa15029653fb84e7a5'
  AND SHA2(n.note, 256) = 'f1d6a23c6a66edc10b05fd64ede0aa6e8f61dbb4a330d57bec40e7376b8fbf2f';

-- mv2-piano-entry 폴리니
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Cho',
    n.note_en = 'It gets through the piano passage in 49 sec, almost the same as Cho. It is also within 1 sec of Kim.',
    n.facts_en = '["Conductor Daniele Pollini · Galicia Symphony Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yTLOQGF-c1E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a6cb896c1632ccd0a8bdcc75d291216e6ed2ca631c71bc00eda188d9baa5a426'
  AND SHA2(n.note, 256) = '9c06921a86590a1a2668b504dbfb8a9b0b98a22294628cb95935abe062cf59a1';

-- mv2-piano-entry 라나
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest piano passage',
    n.note_en = 'It spends 54 sec on the same passage, the longest of the six. It is 5 sec slower than Kim and 8 sec slower than Piemontesi.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'iSvZY3-geaE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '66499d2273d9d2278bf852b4a8393ed182ab8a4553958f9c1d52b2dfaf83e4de'
  AND SHA2(n.note, 256) = '9085f48e4b99db1dadbb098ca77832b2e1d437d307e601ae521372c232898b4c';

-- mv2-piano-entry 김선욱
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Quicker than its hymn',
    n.note_en = 'The piano passage takes 49 sec, similar to Cho. Its hymn was the longest, but here it is 5 sec faster than Rana.',
    n.facts_en = '["Conductor Gabriel Feltz"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Uo3DDA6k_X0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '779ad565ec60dc405b8d75a3e6749f5fcd7c4ade4d9f3875d22a21f0c5aa81e0'
  AND SHA2(n.note, 256) = 'ee1f63b3d652f9c42d8110705f90e3cfc50374bc3818d4919d800e90f89c49cb';

-- mv2-piano-entry 피에몬테시
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A brief piano passage',
    n.note_en = 'It gets through the same passage in 46 sec, 8 sec shorter than Rana. As in the hymn, it is on the short side.',
    n.facts_en = '["Conductor Alain Altinoglu · hr-Sinfonieorchester"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'oYLyfaRxh9o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'dae0c64362ae039f4e3eb07cfef067e1f01136328ad5440075936bb5569362ac'
  AND SHA2(n.note, 256) = '7cd2fb8a5f38613b41401d32f55a424fbe03be9e3dd111b29f1ae9124fc4600b';

-- mv2-piano-entry 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Slow Rana, brief Piemontesi',
    fp.note_en = 'Rana unfolds the same passage 8 sec longer. In the hymn, Rana was 14 sec longer.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv2-piano-entry'
  AND SHA2(fp.title, 256) = '8aaac170a321a64738626cd2d39d3f847bc5c59ee46c8eb6aa23cca7f16880bd'
  AND SHA2(fp.note, 256) = '178e9d849ed856e95bd05ac933f6c9acc6dff162b873eacb2b6ec48d2c45fe82';

UPDATE performance_sectors
SET description_en = 'The start of the third-movement rondo, which follows the end of the second movement without a break. The piano brings out the rondo theme loudly, and the full orchestra takes up the same theme and plays it again. The performances differ most in **how fast they get through the same passage**: from 1 min 3 sec to 1 min 15 sec.'
WHERE piece_id = 80 AND sector_key = 'mv3-rondo-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '26bf99c943f988b1cde464c47159ecc37db4e363c22b45b4aac91fc8db78842a';

-- mv3-rondo-opening 조성진
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A brief orchestral tutti',
    n.note_en = 'At 1 min 5 sec it is similar to Kim. It gets through the orchestral tutti in 44 sec, 7 sec faster than Barenboim.',
    n.facts_en = '["One Korea Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'qP9gE8Enxfo'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '38b991a05b73656d04e9bc18c7aac6acc795852b11f2e8a2202fae772c068e71'
  AND SHA2(n.note, 256) = '4533d4bb0acefa3573a9f11761c4622e613256bdffc0746516b731659c64bcee';

-- mv3-rondo-opening 바렌보임
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The longest rondo opening',
    n.note_en = 'It spends 1 min 15 sec on the same passage, the longest of the six. The orchestral tutti alone takes 51 sec, 9 sec longer than Piemontesi.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'VDnQcx9cb5w'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3c8b51c9996a6d9e017ac77ff53a7f65722db13bd70e1f183752034cb8b333f9'
  AND SHA2(n.note, 256) = '1626a0572cf96fa973896587933c1f215dadd306bb93e36dbef62d350835899b';

-- mv3-rondo-opening 폴리니
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A rondo at a middle pace',
    n.note_en = 'At 1 min 7 sec it is similar to Kim. The orchestral tutti takes 46 sec, 5 sec shorter than Barenboim.',
    n.facts_en = '["Conductor Daniele Pollini · Galicia Symphony Orchestra"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yTLOQGF-c1E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7ce216edb73f30e4f5d03a04d2737eaa1950f0fe48aa0440a01447771963f478'
  AND SHA2(n.note, 256) = '46e1f8149d810675aeeab8fa36634b0172ba8f0e7abdd80021ca8d0095c10d23';

-- mv3-rondo-opening 라나
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A spacious tutti',
    n.note_en = 'At 1 min 11 sec it is the second longest after Barenboim. The orchestral tutti takes 49 sec, more than 4 sec longer than Cho.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'iSvZY3-geaE'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '364eff197e3722f4d33d6f21c6f3921b5f93ac73286b7e35cc1dbf597dcd1843'
  AND SHA2(n.note, 256) = 'f67c38cbb2a12d06e4530400eafd4e5b383bdf80dbe5d104ee9f114263576e3f';

-- mv3-rondo-opening 김선욱
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same first theme as Cho',
    n.note_en = 'The first 21 sec, where the piano states the theme, match Cho. The orchestral tutti takes 46 sec, 3 sec shorter than Rana.',
    n.facts_en = '["Conductor Gabriel Feltz"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'Uo3DDA6k_X0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '495da4960fabef33745de6af6a66e0a98a9859c53cb73b1f7147e6b069edb038'
  AND SHA2(n.note, 256) = '31f14b3a3d0b0521eda7ff53f2f07ada3c0fdd7943945f5f9cdc82cfeca8c7fe';

-- mv3-rondo-opening 피에몬테시
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The shortest rondo opening',
    n.note_en = 'At 1 min 3 sec it is the shortest of the six. The first 20 sec, where the piano states the theme, match Cho and Kim.',
    n.facts_en = '["Conductor Alain Altinoglu · hr-Sinfonieorchester"]'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'oYLyfaRxh9o'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9cb18be5a6647d29aab512e256bad8a2f92c83292559ab0b2100c29bbe904912'
  AND SHA2(n.note, 256) = 'd186ce9c3b153857e3fb1c4f75ade18b585816a5288e4b47df7d518f13625cbe';

-- mv3-rondo-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Slow Barenboim, fast Piemontesi',
    fp.note_en = 'Barenboim takes the same passage 12 sec longer. 9 sec of that gap comes in the orchestral tutti.'
WHERE s.piece_id = 80 AND s.sector_key = 'mv3-rondo-opening'
  AND SHA2(fp.title, 256) = '63b165991195708025501adb0e22d0d9fb9e5cdf88b4f01c948ae48e23d8b477'
  AND SHA2(fp.note, 256) = 'aefc4fdaa6e097f6dd90df0fb226ee11c05dcb8e066085b22bf51c19788403a1';
