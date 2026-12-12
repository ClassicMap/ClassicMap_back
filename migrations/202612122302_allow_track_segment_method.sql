-- 원본 구간 경계 방법에 'track' 을 더한다: 이어 붙인 원본(classicmap_assembled)의 악장 경계는
-- 트랙 이음매라서 챕터도 소리 감지도 아니다. 지금까지는 'chapters' 로 넣고 근거(evidence)에 track 을 적었다.
ALTER TABLE source_segments
    DROP CHECK chk_source_segments_methods,
    ADD CONSTRAINT chk_source_segments_methods CHECK (
        start_method IN ('chapters', 'onset', 'manual', 'detect', 'whole', 'track')
        AND end_method IN ('chapters', 'onset', 'manual', 'detect', 'whole', 'track')
    );
