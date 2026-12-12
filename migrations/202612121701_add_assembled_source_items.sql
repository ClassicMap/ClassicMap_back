-- 이어 붙인 원본(같은 녹음의 악장 트랙을 파일 하나로 이은 것)이 무엇을 이었는지 적는다.
-- 이어 붙인 원본은 performance_sources 의 새 provider 값 'classicmap_assembled' 행이고,
-- provider_video_id 는 클리퍼·클립 키가 그대로 받는 11자 id(`__a` + 소문자 16진 8자)다.
-- 이 표는 그 원본의 조각마다 한 행: 어느 트랙의 어디를(track_*) 이은 파일의 어디에(assembled_*) 두었는지.
-- 같은 연주 판정 근거(채널·앨범·소리 점검)는 evidence 에, 확신도는 confidence 에 둔다.
-- 낮은 확신도는 잇지 않으므로 HIGH·MEDIUM 만 받는다. 추가만 하고 기존 표는 바꾸지 않는다.
CREATE TABLE assembled_source_items (
    assembled_source_id BIGINT UNSIGNED NOT NULL,
    item_order SMALLINT UNSIGNED NOT NULL,
    provider VARCHAR(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    provider_video_id VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
    piece_part_id BIGINT UNSIGNED NULL,
    track_start_ms INT UNSIGNED NOT NULL,
    track_end_ms INT UNSIGNED NOT NULL,
    assembled_start_ms INT UNSIGNED NOT NULL,
    assembled_end_ms INT UNSIGNED NOT NULL,
    confidence VARCHAR(16) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    evidence JSON NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (assembled_source_id, item_order),
    UNIQUE KEY uq_assembled_source_items_video (assembled_source_id, provider, provider_video_id),
    INDEX idx_assembled_source_items_video (provider, provider_video_id),
    INDEX idx_assembled_source_items_part (piece_part_id),
    CONSTRAINT fk_assembled_source_items_source
        FOREIGN KEY (assembled_source_id) REFERENCES performance_sources(id) ON DELETE CASCADE,
    CONSTRAINT fk_assembled_source_items_part
        FOREIGN KEY (piece_part_id) REFERENCES piece_parts(id) ON DELETE SET NULL,
    CONSTRAINT chk_assembled_source_items_track
        CHECK (track_end_ms > track_start_ms),
    CONSTRAINT chk_assembled_source_items_span
        CHECK (assembled_end_ms - assembled_start_ms = track_end_ms - track_start_ms),
    CONSTRAINT chk_assembled_source_items_confidence
        CHECK (confidence IN ('HIGH', 'MEDIUM')),
    CONSTRAINT chk_assembled_source_items_evidence
        CHECK (JSON_TYPE(evidence) = 'OBJECT')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
