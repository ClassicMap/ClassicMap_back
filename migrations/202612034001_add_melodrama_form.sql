-- 생성: seed_pipeline/curation/genre-fixes-2026-12-03/decide.py (손으로 고치지 않는다)
-- 근거: seed_pipeline/curation/genre-fixes-2026-12-03/README.md · decisions.tsv
-- 지금 값이 덤프 때 값일 때만 바꾼다(다른 작업이 먼저 고쳤으면 건드리지 않는다). 두 번 넣어도 같다.
-- F8: 성악 안에 '낭독과 음악'(멜로드라마) 형식을 더한다. 배우가 시를 읽고 피아노·관현악이 받쳐 주는 곡이에요.
-- 성악 형식 순서: 가곡 10 … 민요 편곡 80, 이 형식 90, 그 밖의 성악 999.
INSERT IGNORE INTO piece_forms (form_key, genre, name_ko, sort_order) VALUES
    ('melodrama', 'vocal', '낭독과 음악', 90);
