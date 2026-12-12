-- 슈베르트 즉흥곡 Op. 90(작품 121) 이어 붙인 원본 시범의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-121/notes.jsonl 을 노트 적재기로 넣는다.
-- 그 노트 적재 직후에 배포한다. 한국어가 같을 때만 영어를 넣으므로 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, 작품·구간 키·이은 원본 id 로 찾는다.

-- no3-g-flat 짐머만
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Early and even',
    n.note_en = 'Reaches nearly maximum earlier than the other two. It keeps the volume gap small and sustains loud playing for a long time.'
WHERE s.piece_id = 121 AND s.sector_key = 'no3-g-flat'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__afef7fe26'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1156ed460eb5248831e6e87ee5d69e9527911a8c76d29fd95257077adb07370e'
  AND SHA2(n.note, 256) = '401f801846a6f229df549db1167bb9d8e234b6e351da6382649152f076d34fec';

-- no3-g-flat 루
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Longest, late climax',
    n.note_en = 'At 6 min 52 sec, it is about 45 seconds longer than the other two. Alone in placing the climax past the 4-minute mark, and it sets down softly right after.'
WHERE s.piece_id = 121 AND s.sector_key = 'no3-g-flat'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a598c4ffe'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '3cc6cf30629210cd524dda844a1a79c6f830f5d7b15b755f9fbeacc8a4e51b0d'
  AND SHA2(n.note, 256) = '1555ed17a42c8d4322600214f502c7be0801d5dfe0607eacc38253c1595201a5';
