-- 멘델스존 바이올린 협주곡 E단조(작품 122) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-13-122/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 줄들과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.

UPDATE performance_sectors
SET description_en = 'Just after the orchestra''s soft accompaniment begins, the solo violin sings the E minor first theme in a high register. The whole orchestra takes up the same theme loudly, then the soloist steps forward again and carries the music to the edge of the second theme. The performances differ in **tempo**: from the first sound to the same point takes from 2 min 27 sec to 2 min 39 sec.'
WHERE piece_id = 122 AND sector_key = 'mv1-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = 'c5a7195e72f54efa45ecc14f16eab4758fbabc6cae126ecd59c5767008c229b9';

-- mv1-opening 하델리히
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The fastest opening',
    n.note_en = 'The shortest of the six at 2 min 27 sec. Hadelich also reaches the orchestral tutti about 2 sec ahead of Bell.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'R_3da0fPLQs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0cbc787532a14ff7266dcce7ad9d3b3e1910b3d50656eda8bc00a62a1790152b'
  AND SHA2(n.note, 256) = '1ce9297d5c6a17259ee7bfbc7d94bdc9f6037a98de46a22ea845af1297fa4b22';

-- mv1-opening 벨
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Next fastest after Hadelich',
    n.note_en = 'At 2 min 31 sec it is about 3 sec longer than Hadelich, and about 3 sec shorter than Chang and Chen.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '6V7aA41hpEk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '989ed46054b5bb2f3d112a6d41e4b8585823a20ef759c48e11c32b11abb673d5'
  AND SHA2(n.note, 256) = '293b16a1636ddac7e6442fbe6361fdabd8df5aa9f05de9ba822115e6b7876815';

-- mv1-opening 장영주
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Ray Chen',
    n.note_en = 'At 2 min 34 sec it is almost the same as Ray Chen. Up to the orchestral tutti it is almost the same as Bomsori Kim.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yXW4-Zq2BpI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '63e4c793f64ac4fea74b85ef194be7d1997393f90d9d7a797c677e0df6b45ac7'
  AND SHA2(n.note, 256) = 'ea9f5bae6bc9e221ec06c3aab755205562f142bbcd6c22286caa232c9dc2e92a';

-- mv1-opening 레이 첸
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same length as Chang',
    n.note_en = 'At 2 min 34 sec it is almost the same as Chang. Up to the orchestral tutti it is almost the same as Bell.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'I03Hs6dwj7E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'f5fda6faa462e5486c3edd671c000eaf82645653ec9ba27774d4bf28f35d23a3'
  AND SHA2(n.note, 256) = '2a82847581dc3ace89bc6be4d119e78962591ee82d4d1e01c45d619244c91ad4';

-- mv1-opening 정경화
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Close to Chang and Chen',
    n.note_en = 'At 2 min 35 sec it is almost the same as Chang and Ray Chen, and about 3 sec shorter than Bomsori Kim.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'xBw_qq9UVCk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '36126528ab90b74e50e89d8a08451957af52ded77d00dc278b2deeacc455035d'
  AND SHA2(n.note, 256) = '148f64e2e77e93721016f814bd431e3e37aa98fcb63482f3b3d9a69e1f730468';

-- mv1-opening 김봄소리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'An unhurried opening',
    n.note_en = 'At 2 min 39 sec it is about 11 sec longer than Hadelich. Up to the orchestral tutti the gap is only about 6 sec.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yQqbdQ0Xsv0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '95548f9aeedf6ffc370e02e7a475ea4f069c4298b418edac023812bc3f78a430'
  AND SHA2(n.note, 256) = '87e27e1562fc4a2563187cbcd03b9975a4e4f9e3fb9aebcf800116f30e516242';

-- mv1-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Hadelich, unhurried Bomsori Kim',
    fp.note_en = 'Bomsori Kim is about 11 sec longer than Hadelich. Up to the orchestral tutti the gap is only about 6 sec.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv1-opening'
  AND SHA2(fp.title, 256) = 'f82bc56d8b20eb3e691bc4a2714764446b7a9404edfcedc5d5f6f9cc93bd1e0d'
  AND SHA2(fp.note, 256) = '8a48576e31d3326c2f450a6241d7ca9dbcabd6b93ac3601b14afd084d5a5c27a';

UPDATE performance_sectors
SET description_en = 'In the slow second movement (Andante, C major), the solo violin sings the first theme. A long melody resembling the composer''s own piano collection Songs Without Words unfolds and ends just before the dark A minor middle section. **How slowly it is sung** varies across the six performances, from 2 min 33 sec to 3 min.'
WHERE piece_id = 122 AND sector_key = 'mv2-andante-theme'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '30f7ab249fe9f39010890ecabf3203a17778d28b62d87d00f47c609106d75b33';

-- mv2-andante-theme 장영주
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Bell',
    n.note_en = 'At 2 min 33 sec it is almost the same as Bell, and about 27 sec shorter than Bomsori Kim.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yXW4-Zq2BpI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '9bd63d8c7cdab27a9f6881257e87f2c66b316045bab65c555ba3b777f84d5732'
  AND SHA2(n.note, 256) = 'ba870c6b6bb8406d24070cca2f060a96376c2adf39ff2c2f43186ff1770104ba';

-- mv2-andante-theme 벨
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A brisker Andante',
    n.note_en = 'At 2 min 34 sec it is almost the same as Chang, and about 4 sec shorter than Hadelich.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '6V7aA41hpEk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '2f690da986c314250d41aa088ec27e4d272711af7641b2ee0b9b167c1742b074'
  AND SHA2(n.note, 256) = 'b4ee578fbc96ea7a6903aa6e541ca30524ffaa46772c58131a8f0edc59467f5c';

-- mv2-andante-theme 하델리히
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A middle pace',
    n.note_en = 'At 2 min 38 sec it is 4 to 5 sec longer than Chang and Bell, and about 10 sec shorter than Ray Chen.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'R_3da0fPLQs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'b82b7ea4a299e3e958806e327f956d876132e938a5e13344c0863de38312f0ed'
  AND SHA2(n.note, 256) = '36fde7d7b51a2132d397eabc46b26e703c31e86afd1ad65761963f8dc22cfe84';

-- mv2-andante-theme 레이 첸
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same pace as Chung',
    n.note_en = 'At 2 min 48 sec it is almost the same as Kyung Wha Chung, and about 10 sec longer than Hadelich.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'I03Hs6dwj7E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0b541fb7018906417630f720f9e8bb1f161157bf7fa55c70c01b224e8d242d6f'
  AND SHA2(n.note, 256) = '1e3274427a7bbcc001f41ace872683d860b4f0ac14c71e94ac4ccd39311d56dd';

-- mv2-andante-theme 정경화
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Side by side with Ray Chen',
    n.note_en = 'Chung sings it in almost the same time as Ray Chen, about 16 sec longer than Chang.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'xBw_qq9UVCk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0beed1cab5588612a4e5ef2245909ea7bf617057b5c9bb66c239422779707755'
  AND SHA2(n.note, 256) = '0a59fa94ac555ca25e8c64e8504462c87a732df8406dd7623d16afba294a5016';

-- mv2-andante-theme 김봄소리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The slowest Andante',
    n.note_en = 'The longest of the six at 3 min, about 11 sec longer even than Ray Chen and Chung.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yQqbdQ0Xsv0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '283345c127ddbd39aab9ac02d125f22eb44ccb0a63f462aa6f6707c4fe83ac17'
  AND SHA2(n.note, 256) = 'a8a77bd61ec6d4b6cdc2790cae101eec63f6a7e8756d4ac1de892b3007ea4e49';

-- mv2-andante-theme 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'Fast Chang, slow Bomsori Kim',
    fp.note_en = 'Bomsori Kim is about 27 sec longer than Chang and sings the same theme much more slowly.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv2-andante-theme'
  AND SHA2(fp.title, 256) = 'f3d138bdf2f7d226401f1da0a0c050d50dc8b1e016cb0f80e6751d3f0d609973'
  AND SHA2(fp.note, 256) = '1c7ee354e325980f9f7d8752351fbb3dce8cd32f81bf7b4f8dbc97b4609ef473';

UPDATE performance_sectors
SET description_en = 'The opening of the third movement. After a short Allegretto non troppo bridge, the orchestra sounds a loud signal and the Allegro molto vivace begins; the solo violin presents the first theme, and the full orchestra takes it up loudly. The **length of the bridge** ranges from 40 sec to 54 sec, but from the signal to the orchestral tutti all six take 75 to 78 sec.'
WHERE piece_id = 122 AND sector_key = 'mv3-finale-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '3f4eca8a9a334dc23baa146be9c8fb655014e0131ba2d095b0a2b09e196fcf89';

-- mv3-finale-opening 하델리히
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A short bridge',
    n.note_en = 'The Allegretto bridge lasts 40 sec, almost the same as Chang. Hadelich also reaches the orchestral tutti almost together with Chang.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'R_3da0fPLQs'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'bef7fb921565f0d6da4a222497ee8b8598a62b4145bddb6d9a39b6c25938a0c0'
  AND SHA2(n.note, 256) = '099fe39f4524087c486df7dcef312c2c914111ac645ed066f8306a71a83f21f2';

-- mv3-finale-opening 장영주
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A bridge like Hadelich''s',
    n.note_en = 'The bridge lasts 40 sec, almost the same as Hadelich, and about 6 sec shorter than Ray Chen.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yXW4-Zq2BpI'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '593f20606df06a86269c43f4603f4c95a53d9c8dc7797e66ef6cb1622cb11080'
  AND SHA2(n.note, 256) = '9f4ab197c9f397a7c8f5924ef2e0f35f49c73eb5a07627450ff893087d714dc7';

-- mv3-finale-opening 벨
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The same bridge as Chung',
    n.note_en = 'The bridge lasts 44 sec, almost the same as Chung. From the signal to the tutti it is almost the same as the others.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = '6V7aA41hpEk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'd9bac144c2c9499e8437bb00192a0bb310411e2f8c77f1cb23d5b8273edb50f4'
  AND SHA2(n.note, 256) = 'ba5da5738fea63905ef7cbb5918c2bdb6b01f20f76a6cec4ef9d1a40c2ba4793';

-- mv3-finale-opening 정경화
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A little longer after the signal',
    n.note_en = 'The bridge lasts 44 sec, almost the same as Bell. From the signal to the tutti Chung takes 78 sec, about 2 sec longer than Chang.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'xBw_qq9UVCk'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '6549e4cf2c92beca9dbcd4daceff6d22e6850b8696a582d7c7b910201857f429'
  AND SHA2(n.note, 256) = 'a760a6d0ef6230007acc27f1fac41cb9c2f3dd105cf059fc9456fded3b9ae5c9';

-- mv3-finale-opening 레이 첸
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'In step with Bell',
    n.note_en = 'The bridge lasts 46 sec, almost the same as Bell. Ray Chen also reaches the orchestral tutti almost together with Bell.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'I03Hs6dwj7E'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'e7233b6fa7cdd1795f6c482ef0fc74275acbe33b72750ef0ff3a40ae54ceff21'
  AND SHA2(n.note, 256) = '5e3848275d267ac3410b96ec8c8f53c14aff845e381e484ea96cd82f41f61c53';

-- mv3-finale-opening 김봄소리
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'The longest bridge',
    n.note_en = 'The Allegretto bridge lasts 54 sec, the longest of the six. So Bomsori Kim also reaches the orchestral tutti about 9 sec later than Ray Chen.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'yQqbdQ0Xsv0'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'a2b31e2465fca9a8035d5d9c2570c58f5a2f9ac046660c1896ff0495985e7553'
  AND SHA2(n.note, 256) = '59e8afc38ab888923616879f4d81d417c389e9f5c6e2d68ea2216d1744f14d6f';

-- mv3-finale-opening 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = 'A short bridge, a long bridge',
    fp.note_en = 'The Allegretto bridge lasts 54 sec with Bomsori Kim and 40 sec with Hadelich. So Bomsori Kim also reaches the orchestral tutti about 15 sec later.'
WHERE s.piece_id = 122 AND s.sector_key = 'mv3-finale-opening'
  AND SHA2(fp.title, 256) = '0c498c79d7b2eb9e026ad8738089e2e41af2384332b91c637a2cc7ab0db1fac6'
  AND SHA2(fp.note, 256) = '96e560b5bc1afadc95cf93877c3f3a6dcb5db843e303c17c76edb996d2c10d9c';
