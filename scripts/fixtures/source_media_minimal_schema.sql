-- 원본 파일·원본 구간·연주 퇴역 적재기(와 퇴역 연주의 노트를 다시 넣는 듣기 노트 적재기) 통합 테스트용 최소 표. 적재기와 PUBLIC_COMPARISON_CTE 가 읽는
-- 열, 운영 표의 NOT NULL 열, 새 migration 이 FK 로 거는 키만 둔다.
-- 옛 백업에 전체 migration 을 얹으면 202608050219 가 실데이터에 기대 실패해서 따로 둔다.
-- 새 표와 칸(202612049001~3)은 여기 두지 않고 migration 으로 얹어 migration 도 함께 검증한다.
CREATE TABLE pieces (id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(300) NOT NULL)
  ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE piece_parts (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    piece_id INT NOT NULL,
    parent_part_id BIGINT UNSIGNED,
    part_key VARCHAR(150) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    sequence_number INT NOT NULL,
    CONSTRAINT fk_piece_parts_piece FOREIGN KEY (piece_id) REFERENCES pieces(id) ON DELETE CASCADE,
    CONSTRAINT fk_piece_parts_parent FOREIGN KEY (parent_part_id, piece_id)
        REFERENCES piece_parts(id, piece_id) ON DELETE CASCADE,
    UNIQUE KEY uq_piece_parts_piece_key (piece_id, part_key),
    UNIQUE KEY uq_piece_parts_id_piece (id, piece_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE artists (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL)
  ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_sources (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    provider VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    provider_video_id VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
    source_url VARCHAR(1000),
    source_duration_ms INT UNSIGNED,
    availability_status VARCHAR(32) NOT NULL DEFAULT 'AVAILABLE',
    rights_mode VARCHAR(32) NOT NULL DEFAULT 'licensed_self_hosted',
    UNIQUE KEY uq_performance_sources_provider_video (provider, provider_video_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_credits (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    artist_id INT NOT NULL,
    role_code VARCHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    display_order INT NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_sectors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    piece_id INT NOT NULL,
    piece_part_id BIGINT UNSIGNED NULL,
    sector_key VARCHAR(150) CHARACTER SET ascii COLLATE ascii_bin NULL,
    sector_name VARCHAR(200) NOT NULL,
    description TEXT NULL,
    editorial_status VARCHAR(32) NOT NULL DEFAULT 'PUBLISHED',
    origin VARCHAR(16) NOT NULL DEFAULT 'seed',
    editor_locked BOOLEAN NOT NULL DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    piece_id INT NOT NULL,
    sector_id INT NOT NULL,
    artist_id INT NOT NULL,
    video_id VARCHAR(100) NOT NULL,
    performance_source_id BIGINT UNSIGNED NULL,
    start_ms INT UNSIGNED NULL,
    end_ms INT UNSIGNED NULL,
    publish_status VARCHAR(32) NOT NULL DEFAULT 'PUBLISHED',
    origin VARCHAR(16) NOT NULL DEFAULT 'seed',
    editor_locked BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_performances_publish_status CHECK (
        publish_status IN ('DRAFT', 'READY', 'PUBLISHED', 'RETIRED')
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE clip_assets (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    performance_id INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    public_url VARCHAR(1000) NULL,
    is_current BOOLEAN NOT NULL DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_listening_notes (
    performance_id INT NOT NULL PRIMARY KEY,
    headline VARCHAR(40) NOT NULL,
    note TEXT NOT NULL,
    moments JSON NULL,
    facts JSON NULL,
    evidence JSON NOT NULL,
    editorial_status VARCHAR(32) NOT NULL DEFAULT 'DRAFT',
    reviewed_at TIMESTAMP(6) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
