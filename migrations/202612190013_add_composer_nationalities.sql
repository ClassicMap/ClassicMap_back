-- 작곡가 국적을 여러 개 담는 표(artist_nationalities 와 같은 꼴). composers.nationality(한 칸, 한국어 표기)는
-- 호환용으로 그대로 둔다.
-- country_code: ISO 3166-1 alpha-2(대문자). 옛 국가(소련·체코슬로바키아·프로이센 등)는 넣지 않는다.
-- display_order: 0 이 대표 국적(기존 nationality 값에서 옮긴 것).
-- source: 'legacy_nationality'(기존 칸에서 옮김) | 'wikidata+wikipedia'(위키데이터 P27 과 위키백과 문서 두 근거)
--   | 'admin'(관리자 POST·PUT /composers 의 nationality 를 같은 대응표로 옮김).
-- evidence_url: 두 번째 국적의 근거 문서(위키백과 고정 판). 기존 칸에서 옮긴 줄은 NULL.
-- 자료: seed_pipeline/curation/composer-nation-2026-12-19/REPORT.md

CREATE TABLE composer_nationalities (
    composer_id INT NOT NULL,
    country_code CHAR(2) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    display_order SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    source VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    evidence_url VARCHAR(500) NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (composer_id, country_code),
    INDEX idx_composer_nationalities_country (country_code),
    CONSTRAINT fk_composer_nationalities_composer
        FOREIGN KEY (composer_id) REFERENCES composers(id) ON DELETE CASCADE,
    CONSTRAINT chk_composer_nationalities_code
        CHECK (REGEXP_LIKE(country_code, '^[A-Z]{2}$', 'c')),
    CONSTRAINT chk_composer_nationalities_source
        CHECK (source IN ('legacy_nationality', 'wikidata+wikipedia', 'admin'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
