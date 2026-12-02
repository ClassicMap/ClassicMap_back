-- 생성: seed_pipeline/curation/genre-fixes-2026-12-03/decide.py (손으로 고치지 않는다)
-- 근거: seed_pipeline/curation/genre-fixes-2026-12-03/README.md · decisions.tsv
-- 지금 값이 덤프 때 값일 때만 바꾼다(다른 작업이 먼저 고쳤으면 건드리지 않는다). 두 번 넣어도 같다.

-- F8: 리스트 5·그리그 1·시벨리우스 8·울만 전곡 1 → 성악/낭독과 음악. 스트라빈스키 「페르세포네」(무대용 멜로드라마) → 무대.
-- 울만 「기수 크리스토프 릴케의 사랑과 죽음의 노래」의 부분 줄 13줄은 전곡 줄(24319)과 겹쳐서 숨긴다(지우지 않음).
-- 부분 줄을 전곡의 곡(piece_parts)으로 잇지 않는 까닭: 이으면 곡 줄이 자기 링크 대신 이어진 작품 링크를 써서 링크가 사라진다(202611170001 과 같음).

UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 28228 AND composer_id = 30 AND title = '멜로드라마 <Lenore>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 28229 AND composer_id = 30 AND title = '멜로드라마 <Vor hundert Jahren>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 28230 AND composer_id = 30 AND title = '멜로드라마 <Der traurige Mönch>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 28231 AND composer_id = 30 AND title = '멜로드라마 <Des toten Dichters Liebe>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 28232 AND composer_id = 30 AND title = '멜로드라마 <Der blinde Sänger>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 15376 AND composer_id = 117 AND title = '멜로드라마 <베르글리오트>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31553 AND composer_id = 68 AND title = '멜로드라마 <스뇌프리드>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31554 AND composer_id = 68 AND title = '멜로드라마 <울루강의 얼음 깨짐>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31705 AND composer_id = 68 AND title = '멜로드라마 <외로운 스키 자국>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31712 AND composer_id = 68 AND title = '멜로드라마 <백작 부인의 초상>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31738 AND composer_id = 68 AND title = '멜로드라마 <질투의 밤>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31751 AND composer_id = 68 AND title = '멜로드라마 <물의 요정> A♭장조' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31754 AND composer_id = 68 AND title = '멜로드라마 <O, om du sett>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 31804 AND composer_id = 68 AND title = '멜로드라마 <Trånaden>' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 24319 AND composer_id = 393 AND title = 'Die Weise von Liebe und Tod des Cornets Christoph Rilke' AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_other'
WHERE id = 31893 AND composer_id = 81 AND title = '멜로드라마 <페르세포네>' AND genre IS NULL AND form_key IS NULL;

UPDATE pieces piece SET piece.hidden_reason = 'duplicate'
WHERE piece.id IN (23327, 23530, 23630, 23939, 23947, 24042, 24101, 24770, 25206, 25227, 25484, 25823, 25868) AND piece.composer_id = 393
  AND piece.title LIKE 'Die Weise von Liebe und Tod des Cornets Christoph Rilke: %' AND piece.hidden_reason IS NULL
  AND EXISTS (SELECT 1 FROM (SELECT id FROM pieces WHERE id = 24319 AND hidden_reason IS NULL) whole)
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);
