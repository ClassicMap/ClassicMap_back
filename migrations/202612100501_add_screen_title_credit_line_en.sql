-- 영화 속 클래식 작품 정보 줄(credit_line)의 영어. 영어판에서 한국어 크레딧 줄 대신 보인다.
-- 값은 load_screen_music 이 titles.jsonl 의 creditLineEn 으로 채운다(안 적은 작품은 그대로 둔다).
-- 적재 전에 행이 없는 새 작품도 있어서 이 migration 에서 채우지 않는다.
ALTER TABLE screen_titles
    ADD COLUMN credit_line_en VARCHAR(255) NULL AFTER credit_line;
