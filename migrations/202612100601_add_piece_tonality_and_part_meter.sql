-- 비교 화면 오선지 머리에 그릴 작품 조성과 악장 조성·박자.
-- 값은 출처가 있는 것만 넣는다(제목 파싱·곡 상식으로 채우지 않음). 값마다 출처 URL 이 있고, 없으면 행을 두지 않는다.
-- load_piece_notation 이 seed_pipeline/curation/piece-notation-*/notation.jsonl 을 넣는다.
-- tonic 철자는 프론트 smufl.ts 조표 표 키(Bb·Eb·F#·C# …)와 같다. key_mode 는 major·minor.

CREATE TABLE piece_tonalities (
    piece_id INT NOT NULL PRIMARY KEY,
    tonic VARCHAR(2) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    key_mode VARCHAR(5) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    source_url VARCHAR(500) NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_piece_tonalities_piece
        FOREIGN KEY (piece_id) REFERENCES pieces(id) ON DELETE CASCADE,
    CONSTRAINT chk_piece_tonalities_tonic CHECK (tonic IN (
        'C', 'C#', 'Db', 'D', 'D#', 'Eb', 'E', 'F', 'F#', 'Gb', 'G', 'G#', 'Ab', 'A', 'A#', 'Bb', 'B', 'Cb'
    )),
    CONSTRAINT chk_piece_tonalities_mode CHECK (key_mode IN ('major', 'minor')),
    CONSTRAINT chk_piece_tonalities_source CHECK (source_url LIKE 'https://%')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 악장(piece_parts) 첫머리의 조성과 박자. 악장 안에서 바뀌어도 첫머리 값만 둔다.
-- 조성과 박자는 출처가 따로라 각자 비어 있을 수 있다. 둘 다 없으면 행을 두지 않는다.
-- meter_symbol 은 악보가 4/4 를 C(common), 2/2 를 ¢(cut)로 찍은 경우에만 둔다.
-- CHECK 는 NULL 을 통과시키므로 값이 있는 쪽은 칸마다 IS NOT NULL 을 따로 건다.
CREATE TABLE piece_part_notations (
    piece_part_id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    tonic VARCHAR(2) CHARACTER SET ascii COLLATE ascii_bin,
    key_mode VARCHAR(5) CHARACTER SET ascii COLLATE ascii_bin,
    tonality_source_url VARCHAR(500),
    meter_beats TINYINT UNSIGNED,
    meter_unit TINYINT UNSIGNED,
    meter_symbol VARCHAR(6) CHARACTER SET ascii COLLATE ascii_bin,
    meter_source_url VARCHAR(500),
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    CONSTRAINT fk_piece_part_notations_part
        FOREIGN KEY (piece_part_id) REFERENCES piece_parts(id) ON DELETE CASCADE,
    CONSTRAINT chk_piece_part_notations_tonality CHECK (
        (tonic IS NULL AND key_mode IS NULL AND tonality_source_url IS NULL)
        OR (tonic IS NOT NULL AND key_mode IS NOT NULL AND tonality_source_url IS NOT NULL
            AND tonic IN (
                'C', 'C#', 'Db', 'D', 'D#', 'Eb', 'E', 'F', 'F#', 'Gb', 'G', 'G#', 'Ab', 'A', 'A#', 'Bb', 'B', 'Cb'
            )
            AND key_mode IN ('major', 'minor')
            AND tonality_source_url LIKE 'https://%')
    ),
    CONSTRAINT chk_piece_part_notations_meter CHECK (
        (meter_beats IS NULL AND meter_unit IS NULL AND meter_symbol IS NULL AND meter_source_url IS NULL)
        OR (meter_beats IS NOT NULL AND meter_unit IS NOT NULL AND meter_source_url IS NOT NULL
            AND meter_beats BETWEEN 1 AND 32
            AND meter_unit IN (1, 2, 4, 8, 16, 32)
            AND meter_source_url LIKE 'https://%'
            AND (meter_symbol IS NULL
                 OR (meter_symbol = 'common' AND meter_beats = 4 AND meter_unit = 4)
                 OR (meter_symbol = 'cut' AND meter_beats = 2 AND meter_unit = 2)))
    ),
    CONSTRAINT chk_piece_part_notations_not_empty CHECK (tonic IS NOT NULL OR meter_beats IS NOT NULL)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
