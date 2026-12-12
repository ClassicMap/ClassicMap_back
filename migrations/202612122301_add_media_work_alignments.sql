-- 원본 파일(전곡) 작품 단위 정렬 지도: 악장 행(piece_parts)이 없는 단악장 곡의 같은 지점 표.
-- media_alignments(202612100801)와 같은 모양이고 악장 대신 작품 전체(WORK 원본 구간)를 한 단위로 맞춘다.
-- scripts/build_media_alignments.py 를 WORK 범위로 돌린 결과를 load_media_work_alignments 가 넣는다.
-- 줄 하나가 (작품, 원본) 하나이고, 기준 원본 자신의 줄은 없다.
--
-- runs·invalid 의 뜻은 media_alignments 와 같다(기준 원본 ms 격자, 반복이면 조각이 나뉨).
-- 기준 범위는 기준 원본의 공개 WORK 원본 구간(source_segments.piece_part_id IS NULL)과 같다.
-- media_sha256·reference_media_sha256 이 지금 파일과 다르면 API 가 내보내지 않는다.

CREATE TABLE media_work_alignments (
    piece_id INT NOT NULL,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    reference_source_id BIGINT UNSIGNED NOT NULL,
    -- 'chroma-dtw-chain-v1'. 맞추는 방식이 바뀌면 올린다
    analyzer_version VARCHAR(32) NOT NULL,
    media_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    reference_media_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    step_ms SMALLINT UNSIGNED NOT NULL,
    -- 기준 원본의 작품 범위(원본 ms). 기준 원본의 WORK 원본 구간과 같다
    reference_start_ms INT UNSIGNED NOT NULL,
    reference_end_ms INT UNSIGNED NOT NULL,
    runs JSON NOT NULL,
    invalid JSON NOT NULL,
    -- DTW 경로 길이로 나눈 남은 거리(코사인)의 조각 평균. 클수록 덜 맞는다
    cost DECIMAL(5,4) NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (piece_id, performance_source_id),
    CONSTRAINT fk_media_work_alignments_piece
        FOREIGN KEY (piece_id) REFERENCES pieces(id) ON DELETE CASCADE,
    CONSTRAINT fk_media_work_alignments_source
        FOREIGN KEY (performance_source_id) REFERENCES performance_sources(id) ON DELETE CASCADE,
    CONSTRAINT fk_media_work_alignments_reference
        FOREIGN KEY (reference_source_id) REFERENCES performance_sources(id) ON DELETE CASCADE,
    CONSTRAINT chk_media_work_alignments_runs
        CHECK (JSON_TYPE(runs) = 'ARRAY'),
    CONSTRAINT chk_media_work_alignments_invalid
        CHECK (JSON_TYPE(invalid) = 'ARRAY'),
    CONSTRAINT chk_media_work_alignments_step
        CHECK (step_ms > 0),
    CONSTRAINT chk_media_work_alignments_range
        CHECK (reference_end_ms > reference_start_ms),
    CONSTRAINT chk_media_work_alignments_cost
        CHECK (cost >= 0),
    INDEX idx_media_work_alignments_reference (reference_source_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
