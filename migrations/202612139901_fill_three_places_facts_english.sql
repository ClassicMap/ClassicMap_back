-- 아이브스 「뉴잉글랜드의 세 장소」(작품 373) 이어 붙인 원본 노트의 facts 영어.
-- 202612122203 이 headline·note 영어만 넣고 facts_en 을 빠뜨려서 운영 1299·1300 의 facts_en 이 비어 있다.
-- facts 가 지금 값 그대로이고 facts_en 이 비어 있을 때만 넣으므로 두 번 돌려도 같다.

-- 틸슨 토머스(보스턴 심포니)
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.facts_en = JSON_ARRAY('Boston Symphony Orchestra')
WHERE s.piece_id = 373 AND s.sector_key = 'mv1-st-gaudens'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a3f4d514b'
  AND p.retired_at IS NULL
  AND n.facts = JSON_ARRAY('보스턴 심포니')
  AND n.facts_en IS NULL;

-- 슬래트킨(세인트루이스 교향악단)
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.facts_en = JSON_ARRAY('St. Louis Symphony Orchestra')
WHERE s.piece_id = 373 AND s.sector_key = 'mv1-st-gaudens'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a06ecf99c'
  AND p.retired_at IS NULL
  AND n.facts = JSON_ARRAY('세인트루이스 교향악단')
  AND n.facts_en IS NULL;
