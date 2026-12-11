-- 원본 파일(전곡) 악장 단위 정렬 지도: 같은 악장을 연주한 원본들을 기준 원본 하나에 맞춘 같은 지점 표.
-- scripts/build_media_alignments.py 가 만들고 load_media_alignments 가 넣는다.
-- 줄 하나가 (악장, 원본) 하나이고, 기준 원본 자신의 줄은 없다(그대로이므로).
--
-- runs: 줄지 않는 조각들. [{"referenceStartMs": 기준 원본 ms, "positionsMs": [이 원본 ms, …]}]
--   positionsMs[i] 는 기준 원본 referenceStartMs + i * step_ms 와 같은 지점인 이 원본의 시각(ms)이다.
--   조각은 기준 시각 순으로 빈틈없이 이어진다. 기준에만 있는 반복(제시부 반복 등)이면 둘째 판이
--   첫째 판과 같은 곳을 가리키므로 지도가 한 번 뒤로 뛰고, 거기서 조각이 나뉜다.
-- invalid: 지도를 믿지 않는 기준 구간. [{"referenceStartMs", "referenceEndMs", "reason"}]
--   화면은 그 안에서 악장 안 비율로 맞춘다.
-- media_sha256·reference_media_sha256 은 맞춘 원본 파일의 해시다. 지금 파일과 다르면 API 가 내보내지 않는다.

CREATE TABLE media_alignments (
    piece_part_id BIGINT UNSIGNED NOT NULL,
    piece_id INT NOT NULL,
    performance_source_id BIGINT UNSIGNED NOT NULL,
    reference_source_id BIGINT UNSIGNED NOT NULL,
    -- 'chroma-dtw-chain-v1'. 맞추는 방식이 바뀌면 올린다
    analyzer_version VARCHAR(32) NOT NULL,
    media_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    reference_media_sha256 CHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    step_ms SMALLINT UNSIGNED NOT NULL,
    -- 기준 원본의 이 악장 범위(원본 ms). 기준 원본의 원본 구간(source_segments)과 같다
    reference_start_ms INT UNSIGNED NOT NULL,
    reference_end_ms INT UNSIGNED NOT NULL,
    runs JSON NOT NULL,
    invalid JSON NOT NULL,
    -- DTW 경로 길이로 나눈 남은 거리(코사인)의 조각 평균. 클수록 덜 맞는다
    cost DECIMAL(5,4) NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    PRIMARY KEY (piece_part_id, performance_source_id),
    CONSTRAINT fk_media_alignments_part
        FOREIGN KEY (piece_part_id, piece_id) REFERENCES piece_parts(id, piece_id) ON DELETE CASCADE,
    CONSTRAINT fk_media_alignments_source
        FOREIGN KEY (performance_source_id) REFERENCES performance_sources(id) ON DELETE CASCADE,
    CONSTRAINT fk_media_alignments_reference
        FOREIGN KEY (reference_source_id) REFERENCES performance_sources(id) ON DELETE CASCADE,
    CONSTRAINT chk_media_alignments_runs
        CHECK (JSON_TYPE(runs) = 'ARRAY'),
    CONSTRAINT chk_media_alignments_invalid
        CHECK (JSON_TYPE(invalid) = 'ARRAY'),
    CONSTRAINT chk_media_alignments_step
        CHECK (step_ms > 0),
    CONSTRAINT chk_media_alignments_range
        CHECK (reference_end_ms > reference_start_ms),
    CONSTRAINT chk_media_alignments_cost
        CHECK (cost >= 0),
    INDEX idx_media_alignments_piece (piece_id),
    INDEX idx_media_alignments_reference (reference_source_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
