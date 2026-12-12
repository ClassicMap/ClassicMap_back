-- 아이브스 「뉴잉글랜드의 세 장소」(작품 373) 이어 붙인 원본의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-373-asm/notes.jsonl 을 노트 적재기로 넣는다.
-- 그 노트 적재 직후에 배포한다. 한국어가 같을 때만 영어를 넣으므로 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, 작품·구간 키·이은 원본 id 로 찾는다.

-- mv1-st-gaudens 틸슨 토머스
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'Maximum twice',
    n.note_en = 'The first sound is the quietest of the three. In the big passage it reaches near-maximum twice and sustains it for a long time.'
WHERE s.piece_id = 373 AND s.sector_key = 'mv1-st-gaudens'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a3f4d514b'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '1393c0dc61021422abd5c6111290f899964fb2593b1a3753495d4aa6d7a3c98a'
  AND SHA2(n.note, 256) = 'f01d597e25a71581c39d1191941d66be4b4ad35296ca9d9abcd8167e4bc441cf';

-- mv1-st-gaudens 슬래트킨
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = 'A preview peak mid-way',
    n.note_en = 'It rises once ahead of time around the middle. The big passage is built up in several stages until it reaches the top.'
WHERE s.piece_id = 373 AND s.sector_key = 'mv1-st-gaudens'
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = '__a06ecf99c'
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '566aa9b5a9b5966f96d941f5a956f5c212ee8fc0c6e90956aa2d93a8f32cf085'
  AND SHA2(n.note, 256) = '46a9fbf755c0b9af9d6b6887985f2266f3e27cab9dded9ee655f2b9984cb8794';
