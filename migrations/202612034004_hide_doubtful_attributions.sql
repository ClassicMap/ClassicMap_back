-- 생성: seed_pipeline/curation/genre-fixes-2026-12-03/decide.py (손으로 고치지 않는다)
-- 근거: seed_pipeline/curation/genre-fixes-2026-12-03/README.md · decisions.tsv
-- 지금 값이 덤프 때 값일 때만 바꾼다(다른 작업이 먼저 고쳤으면 건드리지 않는다). 두 번 넣어도 같다.

-- 진위 의심 작품 숨김(hidden_reason 'unverified', 지우지 않음). 출처가 다른 사람 작품이거나 진짜가 아닐 것이라고 적은 곡만.
-- 비교 구간이 있거나 다른 작품의 곡이 가리키면 숨기지 않는다. 작품 카드(composer_highlights)는 이 다섯 곡에 없다.

-- 27235 Hob. IX:26 — sv.wikipedia 「Ej av Haydn utan av Kirnberger」
UPDATE pieces piece SET piece.hidden_reason = 'unverified'
WHERE piece.id = 27235 AND piece.composer_id = 16 AND piece.title = '미뉴에트 F#장조'
  AND piece.hidden_reason IS NULL
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);

-- 27344 Hob. XVIIa:2 — de.wikipedia 「Fehlzuschreibung: Stammt nicht von Haydn」
UPDATE pieces piece SET piece.hidden_reason = 'unverified'
WHERE piece.id = 27344 AND piece.composer_id = 16 AND piece.title = '피아노 연탄 파르티타 F장조'
  AND piece.hidden_reason IS NULL
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);

-- 27282 Hob. XV:39 — sv.wikipedia 「troligen ej autentisk」, en·IMSLP 「arrangement of other works」
UPDATE pieces piece SET piece.hidden_reason = 'unverified'
WHERE piece.id = 27282 AND piece.composer_id = 16 AND piece.title = '피아노 3중주 4번 F장조'
  AND piece.hidden_reason IS NULL
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);

-- 29345 RCT 18bis — fr.wikipedia 「attribué à François Couperin」
UPDATE pieces piece SET piece.hidden_reason = 'unverified'
WHERE piece.id = 29345 AND piece.composer_id = 10 AND piece.title = '카논 <L''épouse entre deux draps>'
  AND piece.hidden_reason IS NULL
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);

-- 29338 RCT 12bis — en.wikipedia 「has also been attributed to him」
UPDATE pieces piece SET piece.hidden_reason = 'unverified'
WHERE piece.id = 29338 AND piece.composer_id = 10 AND piece.title = '클라브생 곡 <Les petits marteaux>'
  AND piece.hidden_reason IS NULL
  AND NOT EXISTS (SELECT 1 FROM performance_sectors sector WHERE sector.piece_id = piece.id)
  AND NOT EXISTS (SELECT 1 FROM piece_parts linking WHERE linking.linked_piece_id = piece.id);
