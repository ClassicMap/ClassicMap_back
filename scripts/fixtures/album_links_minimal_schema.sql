-- 비교 영상 → 앨범 연결 통합 테스트용 최소 표. 조회가 읽는 열과 운영 표의 NOT NULL 열만 둔다.
-- recordings·recording_tracks·recording_contributors·platform_links 는 202608050001 의 정의에서
-- source_records FK 만 빼고 그대로 두어 새 migration(202612151001)의 FK 를 그 위에 얹는다.
CREATE TABLE composers (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL,
  english_name VARCHAR(200) NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE pieces (id INT AUTO_INCREMENT PRIMARY KEY, composer_id INT NOT NULL, title VARCHAR(300) NOT NULL,
  title_en VARCHAR(300) NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE artists (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL)
  ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_sectors (id INT AUTO_INCREMENT PRIMARY KEY, piece_id INT NOT NULL, sector_name VARCHAR(200) NOT NULL,
  editorial_status VARCHAR(32) NOT NULL DEFAULT 'DISCOVERED') ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_sources (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    provider VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    provider_video_id VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
    availability_status VARCHAR(32) NOT NULL DEFAULT 'UNKNOWN',
    UNIQUE KEY uq_performance_sources_provider_video (provider, provider_video_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE assembled_source_items (
    assembled_source_id BIGINT UNSIGNED NOT NULL,
    item_order SMALLINT UNSIGNED NOT NULL,
    provider VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    provider_video_id VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
    track_start_ms INT UNSIGNED NOT NULL,
    track_end_ms INT UNSIGNED NOT NULL,
    assembled_start_ms INT UNSIGNED NOT NULL,
    assembled_end_ms INT UNSIGNED NOT NULL,
    PRIMARY KEY (assembled_source_id, item_order)
) ENGINE=InnoDB;
CREATE TABLE performance_credits (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, performance_source_id BIGINT UNSIGNED NOT NULL,
  artist_id INT NOT NULL, role_code VARCHAR(64) NOT NULL, is_primary BOOLEAN NOT NULL DEFAULT FALSE) ENGINE=InnoDB;
CREATE TABLE performances (id INT AUTO_INCREMENT PRIMARY KEY, piece_id INT NOT NULL, sector_id INT NOT NULL, artist_id INT NOT NULL,
  performance_source_id BIGINT UNSIGNED NULL, start_ms INT UNSIGNED NULL, end_ms INT UNSIGNED NULL,
  publish_status VARCHAR(32) NOT NULL DEFAULT 'PUBLISHED') ENGINE=InnoDB;
CREATE TABLE clip_assets (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, performance_id INT NOT NULL,
  status VARCHAR(32) NOT NULL, public_url VARCHAR(1000) NULL, is_current BOOLEAN NOT NULL DEFAULT FALSE) ENGINE=InnoDB;
CREATE TABLE recordings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    artist_id INT NOT NULL,
    title VARCHAR(300) NOT NULL,
    year VARCHAR(10) NOT NULL,
    release_date DATE,
    label VARCHAR(100),
    cover_url VARCHAR(500),
    upc VARCHAR(20),
    apple_music_id VARCHAR(100),
    track_count INT,
    is_single BOOLEAN DEFAULT FALSE,
    is_compilation BOOLEAN DEFAULT FALSE,
    genre_names JSON,
    copyright TEXT,
    editorial_notes TEXT,
    artwork_width INT,
    artwork_height INT,
    spotify_url VARCHAR(500),
    apple_music_url VARCHAR(500),
    youtube_music_url VARCHAR(500),
    external_url VARCHAR(500),
    origin VARCHAR(16) NOT NULL DEFAULT 'manual',
    editor_locked BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE CASCADE,
    INDEX idx_apple_music_id (apple_music_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE recording_tracks (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    recording_id INT NOT NULL,
    track_key VARCHAR(100) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    disc_number SMALLINT UNSIGNED NOT NULL DEFAULT 1,
    track_number SMALLINT UNSIGNED NOT NULL,
    title VARCHAR(500) NOT NULL,
    duration_ms INT UNSIGNED,
    isrc CHAR(12) CHARACTER SET ascii COLLATE ascii_bin,
    source_record_id BIGINT UNSIGNED,
    origin VARCHAR(16) NOT NULL DEFAULT 'seed',
    editor_locked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT chk_recording_tracks_origin CHECK (origin IN ('manual', 'seed')),
    CONSTRAINT fk_recording_tracks_recording
        FOREIGN KEY (recording_id) REFERENCES recordings(id) ON DELETE CASCADE,
    UNIQUE KEY uq_recording_tracks_recording_key (recording_id, track_key),
    UNIQUE KEY uq_recording_tracks_id_recording (id, recording_id),
    INDEX idx_recording_tracks_isrc (isrc),
    INDEX idx_recording_tracks_order (recording_id, disc_number, track_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE recording_contributors (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    recording_id INT NOT NULL,
    track_id BIGINT UNSIGNED,
    track_scope_id BIGINT UNSIGNED GENERATED ALWAYS AS (COALESCE(track_id, 0)) STORED,
    artist_id INT NOT NULL,
    role_code VARCHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    display_order INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_recording_contributors_recording
        FOREIGN KEY (recording_id) REFERENCES recordings(id) ON DELETE CASCADE,
    CONSTRAINT fk_recording_contributors_track_recording
        FOREIGN KEY (track_id, recording_id)
        REFERENCES recording_tracks(id, recording_id) ON DELETE RESTRICT,
    CONSTRAINT fk_recording_contributors_artist
        FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE CASCADE,
    UNIQUE KEY uq_recording_contributors_identity (recording_id, track_scope_id, artist_id, role_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE platform_links (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    recording_id INT,
    track_id BIGINT UNSIGNED,
    platform VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    storefront VARCHAR(16) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT '',
    platform_id VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
    url VARCHAR(1000) NOT NULL,
    isrc CHAR(12) CHARACTER SET ascii COLLATE ascii_bin,
    verified_at TIMESTAMP(6),
    CONSTRAINT fk_platform_links_recording
        FOREIGN KEY (recording_id) REFERENCES recordings(id) ON DELETE CASCADE,
    CONSTRAINT fk_platform_links_track
        FOREIGN KEY (track_id) REFERENCES recording_tracks(id) ON DELETE CASCADE,
    UNIQUE KEY uq_platform_links_platform_id (platform, storefront, platform_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
