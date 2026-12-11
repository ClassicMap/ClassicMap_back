-- 연주 담기(user_favorite_performances) 통합 테스트용 최소 표. 담기 조회와 PUBLIC_COMPARISON_CTE 가 읽는 열,
-- 계정 삭제(delete_account)가 쓰는 표, 새 migration 이 FK 로 거는 키만 둔다.
-- 새 표(202612100001)는 여기 두지 않고 migration 으로 얹어 migration 도 함께 검증한다.
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    clerk_id VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE deleted_accounts (
    clerk_id VARCHAR(100) NOT NULL PRIMARY KEY,
    deleted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE composers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    english_name VARCHAR(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE pieces (
    id INT AUTO_INCREMENT PRIMARY KEY,
    composer_id INT NOT NULL,
    title VARCHAR(300) NOT NULL,
    title_en VARCHAR(300) NULL,
    FOREIGN KEY (composer_id) REFERENCES composers(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE artists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    english_name VARCHAR(100) NOT NULL DEFAULT '',
    image_url VARCHAR(1000) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performance_sources (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    provider VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    provider_video_id VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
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
    sector_name VARCHAR(200) NOT NULL,
    display_order INT DEFAULT 0,
    editorial_status VARCHAR(32) NOT NULL DEFAULT 'PUBLISHED'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE performances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    piece_id INT NOT NULL,
    sector_id INT NOT NULL,
    artist_id INT NOT NULL,
    performance_source_id BIGINT UNSIGNED NULL,
    start_ms INT UNSIGNED NULL,
    end_ms INT UNSIGNED NULL,
    publish_status VARCHAR(32) NOT NULL DEFAULT 'PUBLISHED',
    -- 202612049003 이 더한 칸. 원본이 바뀐 연주를 따라가는 데 쓴다
    superseded_by_performance_id INT NULL,
    retire_reason VARCHAR(32) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
CREATE TABLE clip_assets (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    performance_id INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    public_url VARCHAR(1000) NULL,
    is_current BOOLEAN NOT NULL DEFAULT FALSE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
