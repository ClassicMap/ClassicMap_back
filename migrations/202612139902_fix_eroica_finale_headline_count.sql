-- 베토벤 「영웅」(작품 77) 전곡 시범 4악장 구간(mv4-finale-opening) 노트 제목 고침.
-- 카라얀을 빼서 이 구간 연주는 다섯인데 제목이 「여섯 가운데」로 남아 있었다.
-- 영어 제목(A finale at a middle pace)은 수를 말하지 않아 그대로 둔다.
-- 지금 제목이 옛 값일 때만 바꾸므로 두 번 돌려도 같다.

UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline = '다섯 가운데 걸음의 피날레'
WHERE s.piece_id = 77 AND s.sector_key = 'mv4-finale-opening'
  AND ps.provider = 'youtube' AND ps.provider_video_id = 'RkP33esCi5g'
  AND p.retired_at IS NULL
  AND n.headline = '여섯 가운데 걸음의 피날레';
