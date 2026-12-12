-- 쇼스타코비치 피아노 협주곡 2번(작품 458) 이어 붙인 원본의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-13-458-asm/notes.jsonl 을 노트 적재기로 넣는다.
-- 그 노트 적재 직후에 배포한다. 한국어가 같을 때만 영어를 넣으므로 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, 작품·구간 키·이은 원본 id 로 찾는다.

-- mv1-allegro 레온스카야
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Quiet passages not lowered as much',
    n.note_en = 'It lowers the D minor passage and the closing passage less than the other two. It also rises to the big climax earlier than the other two and keeps it loud for over 40 seconds.',
    n.facts_en = CAST('["Wolff · Saint Paul Chamber Orchestra"]' AS JSON)
WHERE s.piece_id = 458 AND s.sector_key = 'mv1-allegro'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a6f7e4173'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = 'ab05bf5f02ea32fedaba42ba49e9949a91a7ecefd62806577ff380c9950c7ce6'
  AND SHA2(n.note, 256) = '17c0de2530c0f9dc156958b40113163968a33e593c2605d92f6e883d0a7f2179';

-- mv2-andante 레온스카야
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A level louder from the start',
    n.note_en = 'Opens the loudest of the three. Even after the climax it stays big for a while.',
    n.facts_en = CAST('["Wolff · Saint Paul Chamber"]' AS JSON)
WHERE s.piece_id = 458 AND s.sector_key = 'mv2-andante'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a6f7e4173'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '0c202f3da110a0d5c49161df811743a76183589e68340be55e5745ce0c19f671'
  AND SHA2(n.note, 256) = '8c7a0485f2ab1174f1b9be72d7e5f7636271f2d9543facc022b660e7bdd0b8e2';
