-- 원본 파일 음량 곡선. 원본 파일(media_files)마다 하나이고, 파일을 다시 만들면 다시 잰다.
-- scripts/measure_loudness.py --kind media 가 재고 load_loudness_profiles 가 넣는다.
-- 곡선은 clip_loudness_profiles 와 같은 EBU R128 단기 음량이고, 파일 전체에서 가장 센 곳을 0dB 로 둔 상대값이다.
-- 곡선의 i 번째 값은 파일 안 i*step_ms 가 가운데인 창의 세기다(원본 시각 = source_start_ms + i*step_ms).
-- media_sha256 은 잰 파일의 해시다. 지금 파일과 다르면 API 가 곡선을 내보내지 않는다.

CREATE TABLE media_loudness_profiles (
    media_file_id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    -- 'ebur128-short-v1'. 재는 방식이 바뀌면 올린다
    analyzer_version VARCHAR(32) NOT NULL,
    media_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    step_ms SMALLINT UNSIGNED NOT NULL,
    duration_ms INT UNSIGNED NOT NULL,
    -- 파일 전체에서 가장 센 곳 = 0, 바닥 -60
    curve_rel_db JSON NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_media_loudness_profiles_file
        FOREIGN KEY (media_file_id) REFERENCES media_files(id) ON DELETE CASCADE,
    CONSTRAINT chk_media_loudness_profiles_curve
        CHECK (JSON_TYPE(curve_rel_db) = 'ARRAY'),
    CONSTRAINT chk_media_loudness_profiles_step
        CHECK (step_ms > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
