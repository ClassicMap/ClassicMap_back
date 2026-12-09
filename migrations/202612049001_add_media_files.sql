-- 서빙하는 원본 파일. 원본(performance_sources)에서 만든 파생 자산이라 해시가 바뀔 수 있어 따로 둔다.
-- 행은 load_media_files 적재기가 넣는다(READY → --publish 로 PUBLISHED).
-- 파일 크기 상한(Cloudflare 캐시 한도)과 시간축 허용 오차는 적재기 설정값으로 본다. DB 에는 두지 않는다.
CREATE TABLE media_files (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    -- 이 파일이 덮는 원본 구간. 원본을 통째로 담으면 0 ~ source_duration_ms
    -- 파일 안 시각 = 원본 시각 - source_start_ms
    source_start_ms INT UNSIGNED NOT NULL DEFAULT 0,
    source_end_ms INT UNSIGNED NOT NULL,
    status VARCHAR(16) NOT NULL DEFAULT 'READY',
    is_current BOOLEAN NOT NULL DEFAULT FALSE,
    storage_key VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    public_url VARCHAR(1000) NOT NULL,
    -- 'v2-fs720'
    encoding_profile_version VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    file_size BIGINT UNSIGNED NOT NULL,
    duration_ms INT UNSIGNED NOT NULL,
    sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    ffprobe_result JSON NOT NULL,
    -- moov 가 mdat 앞에 있는지 파일을 읽어 확인했는가
    faststart_verified BOOLEAN NOT NULL,
    -- 옛 클립과 소리를 맞대 잰 시간축 어긋남(ms). 잰 값을 그대로 둔다.
    -- 공개해도 되는 범위는 적재기가 판정한다(기본 |offset| <= 50ms)
    timeline_offset_ms INT NULL,
    -- {clipAssetIds:[..], scores:[..], method}
    timeline_check JSON NULL,
    warmed_at TIMESTAMP(6) NULL,
    published_at TIMESTAMP(6) NULL,
    retired_at TIMESTAMP(6) NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_media_files_source FOREIGN KEY (performance_source_id)
        REFERENCES performance_sources(id) ON DELETE RESTRICT,
    CONSTRAINT chk_media_files_status CHECK (status IN ('READY', 'PUBLISHED', 'RETIRED')),
    CONSTRAINT chk_media_files_range CHECK (source_end_ms > source_start_ms),
    CONSTRAINT chk_media_files_measured CHECK (file_size > 0 AND duration_ms > 0),
    CONSTRAINT chk_media_files_published CHECK (status <> 'PUBLISHED' OR faststart_verified = TRUE),
    CONSTRAINT chk_media_files_ffprobe CHECK (JSON_TYPE(ffprobe_result) = 'OBJECT'),
    CONSTRAINT chk_media_files_timeline_check CHECK (
        timeline_check IS NULL OR JSON_TYPE(timeline_check) = 'OBJECT'
    ),
    UNIQUE KEY uq_media_files_storage_key (storage_key),
    INDEX idx_media_files_source_current (performance_source_id, is_current)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
