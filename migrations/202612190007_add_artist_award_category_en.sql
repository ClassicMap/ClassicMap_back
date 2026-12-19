-- 수상 부문의 영어 표기 칸을 추가한다(기존 category 는 그대로).
-- 값은 원문 영어 부문명이다. 원문이 영어가 아니면 같은 상 영어 문서에 대응 부문이 있을 때만 채우고,
-- 없으면 NULL 로 둔다(번역해 지어내지 않는다).
-- 자료: seed_pipeline/curation/award-nation-2026-12-19/REPORT.md

ALTER TABLE artist_awards
    ADD COLUMN category_en VARCHAR(300) NULL COMMENT '수상 부문 영어(원문)' AFTER category;
