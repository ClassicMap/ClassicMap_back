-- 드보르자크 현악 사중주 12번 「아메리카」(작품 200) 이어 붙인 원본의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-200-asm/notes.jsonl 을 노트 적재기로 넣는다.
-- 그 노트 적재 직후에 배포한다. 한국어가 같을 때만 영어를 넣으므로 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, 작품·구간 키·이은 원본 id 로 찾는다.

-- mv1-allegro-ma-non-troppo 에머슨
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Early maximum, a drop later',
    n.note_en = 'Reaches near maximum in 20 seconds. Later on it drops deep once, then builds again.'
WHERE s.piece_id = 200 AND s.sector_key = 'mv1-allegro-ma-non-troppo'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a91737a8d'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '985ebe98228cee9527291a7bbfdc27925c23b245a4e908914c361ef01b8c0b59'
  AND SHA2(n.note, 256) = 'b62cdf3b11c6b4208e8d2fcb3b70777a259f3d9eb4f987e256488d032bb90376';

-- mv1-allegro-ma-non-troppo 타카치
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Loud to the end',
    n.note_en = 'The gap between quiet and loud is the smallest of the three. It holds loud playing the longest and ends the loudest.'
WHERE s.piece_id = 200 AND s.sector_key = 'mv1-allegro-ma-non-troppo'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__aa1b64b4e'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '7ade143e96b6090cc7437a56662dbfbd5bdc4f41c2db6aef4be51cfbfd43b93c'
  AND SHA2(n.note, 256) = '038859ec2e2c7dab5534d42c8c43ee9835992fe3a5f959fe97039db1d89e3822';

-- mv1-allegro-ma-non-troppo 알반 베르크
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Loudest in the exact middle',
    n.note_en = 'It is very soft from the first sound. It gets loudest in the exact middle, more than 45 seconds later than the other two.'
WHERE s.piece_id = 200 AND s.sector_key = 'mv1-allegro-ma-non-troppo'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a6807441f'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '603d43ab5794d57a28572718fb6c44acd06689d3f9895fb78272a13f8b9c7dc8'
  AND SHA2(n.note, 256) = '90f79b2c47ebef618d0451b51ea14bb6751f3f537c8662f4a9acadc6b99fb39a';
