-- 아이브스 「뉴잉글랜드의 세 장소」(작품 373) 악장 세 줄에 한국어 이름을 달아 EDITOR_REVIEWED 로 올린다.
--
-- 세 줄은 옛 manual 악장(FACTS_VERIFIED, MusicBrainz 원제만 있음)이라 비교 화면의 전곡 모드 악장
-- 목록(media.parts)에 나오지 않는다. 이어 붙인 원본(fullperf-2026-12-12-373-asm)이 세 악장을 모두
-- 담으므로 이름을 채운다. 영어 이름은 다른 다악장 곡과 같이 「로마 숫자. 제목」으로 줄인다.
-- 지금 값이 옛 값 그대로일 때만 바꾸므로 다시 돌려도 같다.

UPDATE piece_parts
SET movement_number = 'I',
    name_ko = '보스턴 공원의 세인트고든스 기념상',
    name_en = 'I. The "St. Gaudens" in Boston Common',
    editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38568 AND piece_id = 373 AND parent_part_id IS NULL AND sequence_number = 1
  AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;

UPDATE piece_parts
SET movement_number = 'II',
    name_ko = '코네티컷주 레딩의 퍼트넘 캠프',
    name_en = 'II. Putnam''s Camp, Redding, Connecticut',
    editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38567 AND piece_id = 373 AND parent_part_id IS NULL AND sequence_number = 2
  AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;

UPDATE piece_parts
SET movement_number = 'III',
    name_ko = '스톡브리지의 하우서토닉강',
    name_en = 'III. The Housatonic at Stockbridge',
    editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38566 AND piece_id = 373 AND parent_part_id IS NULL AND sequence_number = 3
  AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
