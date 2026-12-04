-- 원본 안의 작품·악장 범위(원본 좌표 ms). 600초 상한이 없다.
-- piece_part_id 가 NULL 이면 작품 전체(WORK) 줄이고, 값이 있으면 그 최상위 악장 줄이다.
-- 행은 load_source_segments 적재기가 넣는다(DRAFT → --publish 로 PUBLISHED).
CREATE TABLE source_segments (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    piece_id INT NOT NULL,
    piece_part_id BIGINT UNSIGNED NULL,
    part_slot BIGINT UNSIGNED GENERATED ALWAYS AS (COALESCE(piece_part_id, 0)) STORED,
    start_ms INT UNSIGNED NOT NULL,
    end_ms INT UNSIGNED NOT NULL,
    -- chapters | onset | manual | detect | whole
    start_method VARCHAR(16) NOT NULL,
    end_method VARCHAR(16) NOT NULL,
    -- 앞 악장에서 쉼 없이 들어온다(아타카). 화면은 경계를 「대략」으로 그린다
    attacca_in BOOLEAN NOT NULL DEFAULT FALSE,
    -- high | medium | low
    confidence VARCHAR(8) NOT NULL,
    -- [{kind:'chapters', title, atMs}, {kind:'onset', deltaMs}, ...]
    evidence JSON NOT NULL,
    editorial_status VARCHAR(16) NOT NULL DEFAULT 'DRAFT',
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_source_segments_source FOREIGN KEY (performance_source_id)
        REFERENCES performance_sources(id) ON DELETE RESTRICT,
    CONSTRAINT fk_source_segments_piece FOREIGN KEY (piece_id) REFERENCES pieces(id) ON DELETE RESTRICT,
    CONSTRAINT fk_source_segments_part FOREIGN KEY (piece_part_id, piece_id)
        REFERENCES piece_parts(id, piece_id) ON DELETE RESTRICT,
    CONSTRAINT chk_source_segments_range CHECK (end_ms > start_ms),
    CONSTRAINT chk_source_segments_status CHECK (editorial_status IN ('DRAFT', 'PUBLISHED', 'RETIRED')),
    CONSTRAINT chk_source_segments_confidence CHECK (confidence IN ('high', 'medium', 'low')),
    CONSTRAINT chk_source_segments_methods CHECK (
        start_method IN ('chapters', 'onset', 'manual', 'detect', 'whole')
        AND end_method IN ('chapters', 'onset', 'manual', 'detect', 'whole')
    ),
    CONSTRAINT chk_source_segments_evidence CHECK (JSON_TYPE(evidence) = 'ARRAY'),
    UNIQUE KEY uq_source_segments_slot (performance_source_id, piece_id, part_slot)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
