-- 작곡가 화면 「시기별」 보기: 작곡가마다 생애 시기 2~4개(이름·연도 범위·한 줄 설명).
-- 근거가 있는 작곡가만 넣는다. 시기 이름은 출처가 쓴 이름(초기·중기·후기 등)이나 장소·직장·갈래 이름이다.
-- 작품의 시기는 따로 적지 않고 pieces.composition_year 가 start_year~end_year(양 끝 포함)에 드는 시기로 정한다.
-- 연도가 없거나 어느 시기에도 들지 않으면 화면에서 「시기 미상」이다. 그래서 한 작곡가의 시기는 겹치지 않는다.
-- basis 는 근거의 세기: explicit(출처가 시기 이름과 경계를 적음), section(위키백과 절 제목),
-- turning_point(직장·거처가 바뀐 해).
CREATE TABLE composer_life_periods (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    composer_id INT NOT NULL,
    ordinal TINYINT UNSIGNED NOT NULL,
    start_year INT NOT NULL,
    end_year INT NOT NULL,
    name_ko VARCHAR(64) NOT NULL,
    name_en VARCHAR(64) NOT NULL,
    summary_ko VARCHAR(255) NOT NULL,
    summary_en VARCHAR(255) NOT NULL,
    basis VARCHAR(16) NOT NULL,
    source_url VARCHAR(500) NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    UNIQUE KEY uq_composer_life_periods_order (composer_id, ordinal),
    CONSTRAINT fk_composer_life_periods_composer FOREIGN KEY (composer_id)
        REFERENCES composers (id) ON DELETE CASCADE,
    CONSTRAINT chk_composer_life_periods_years CHECK (start_year <= end_year),
    CONSTRAINT chk_composer_life_periods_basis CHECK (basis IN ('explicit', 'section', 'turning_point'))
) DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
