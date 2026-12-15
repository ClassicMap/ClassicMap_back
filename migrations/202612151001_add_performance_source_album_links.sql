-- 비교 영상(performance_sources) → 애플뮤직 앨범·트랙 연결.
-- 영상 하나에 연주(구간)가 여럿이라 performances 가 아닌 영상 단위로 둔다.
-- 줄의 열쇠는 apple_album_id(영상이 가리키는 판)다. 판이 아직 DB 에 없어도 APPROVED 로 기다리거나
-- REJECTED 로 기억하고, 앨범·트랙이 들어오면 recording_id·track_id 를 채워 PUBLISHED 로 넘긴다.
-- PUBLISHED 면 recording_id 가 있어야 한다는 규칙은 앱(적재기·검수 API)이 지킨다.
-- MySQL 은 FK 동작이 걸린 열을 CHECK 에 넣지 못한다.
-- 화면에 보일 대표 연결은 영상마다 PUBLISHED 중 is_primary 하나뿐이다(uq_psal_primary).
CREATE TABLE performance_source_album_links (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    apple_album_id VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    apple_track_id VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NULL,
    recording_id INT NULL,
    track_id BIGINT UNSIGNED NULL,
    link_status VARCHAR(32) NOT NULL DEFAULT 'REVIEW_REQUIRED',
    match_method VARCHAR(32) NOT NULL,
    confidence DECIMAL(5,4) NULL,
    evidence JSON NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    primary_scope BIGINT UNSIGNED GENERATED ALWAYS AS (
        IF(is_primary AND link_status = 'PUBLISHED', performance_source_id, NULL)) STORED,
    review_note VARCHAR(500) NULL,
    reviewed_at TIMESTAMP(6) NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT chk_psal_status CHECK (link_status IN
        ('DISCOVERED', 'REVIEW_REQUIRED', 'APPROVED', 'REJECTED', 'PUBLISHED')),
    CONSTRAINT chk_psal_method CHECK (match_method IN
        ('topic_edition_track', 'other_edition', 'manual')),
    CONSTRAINT chk_psal_confidence CHECK (confidence IS NULL OR (confidence >= 0 AND confidence <= 1)),
    -- performance_source_id 는 primary_scope(STORED 생성 열)의 바탕 열이라 CASCADE 를 쓸 수 없다.
    -- performances·media_files 처럼 RESTRICT 로 둔다(영상 행을 지우는 코드는 없다).
    CONSTRAINT fk_psal_source FOREIGN KEY (performance_source_id)
        REFERENCES performance_sources(id) ON DELETE RESTRICT,
    CONSTRAINT fk_psal_recording FOREIGN KEY (recording_id)
        REFERENCES recordings(id) ON DELETE CASCADE,
    -- recording_contributors 와 같은 짝 FK 라 다른 앨범의 트랙을 걸 수 없다.
    -- 트랙 다시 받기는 track_key 로 덮어써 id 가 유지된다.
    CONSTRAINT fk_psal_track FOREIGN KEY (track_id, recording_id)
        REFERENCES recording_tracks(id, recording_id) ON DELETE RESTRICT,
    UNIQUE KEY uq_psal_source_album (performance_source_id, apple_album_id),
    UNIQUE KEY uq_psal_primary (primary_scope),
    INDEX idx_psal_recording (recording_id, link_status),
    INDEX idx_psal_apple_album (apple_album_id),
    INDEX idx_psal_status (link_status, updated_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
