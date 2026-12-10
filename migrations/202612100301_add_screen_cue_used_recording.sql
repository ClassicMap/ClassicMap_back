-- 영화 속 클래식: 영화에 실제로 쓰인 녹음(12/10 사용자 결정 O5).
-- used_recording 은 OST 음반·영화 크레딧이 밝힌 녹음 {performers, album, mb, track, basis, note} 이다.
-- used_performance_source_id 는 그 녹음과 같은 녹음이 비교 화면에 있을 때만 단다.
-- 같은 연주자의 다른 녹음이면 비워 둔다.
ALTER TABLE screen_music_cues
    ADD COLUMN used_recording JSON NULL AFTER evidence,
    ADD COLUMN used_performance_source_id BIGINT UNSIGNED NULL AFTER used_recording,
    ADD CONSTRAINT chk_screen_music_cues_used_recording
        CHECK (used_recording IS NULL OR JSON_TYPE(used_recording) = 'OBJECT'),
    ADD CONSTRAINT fk_screen_music_cues_used_source
        FOREIGN KEY (used_performance_source_id) REFERENCES performance_sources(id) ON DELETE SET NULL;

-- 쓰임(배경음악·화면 속 음악 등)을 모르는 곡은 usage_kind 가 NULL 이다. 값 목록 CHECK 는 그대로 둔다.
ALTER TABLE screen_music_cues
    MODIFY usage_kind VARCHAR(16) NULL;
