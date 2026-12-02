-- 영어판 칸(202611090001_add_english_text_columns.sql) 중 영화 속 클래식 조회가 읽는 것만.
-- 그 migration 은 최소 스키마에 없는 표·뷰까지 건드려 통째로 올릴 수 없다.
ALTER TABLE composers ADD COLUMN english_name VARCHAR(200) NULL;
ALTER TABLE pieces ADD COLUMN title_en VARCHAR(300) NULL;
ALTER TABLE screen_titles ADD COLUMN title_en VARCHAR(255) NULL;
ALTER TABLE screen_music_cues
    ADD COLUMN part_label_en VARCHAR(255) NULL,
    ADD COLUMN scene_note_en VARCHAR(600) NULL;
