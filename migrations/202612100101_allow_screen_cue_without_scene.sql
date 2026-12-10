-- 영화 속 클래식: 장면을 모르는 곡도 공개한다(12/10 사용자 결정 O2=B). 장면을 알면 같이 두고, 모르면 곡만 둔다.
-- 장면이 없는 곡은 scene_note 가 NULL 이다. 빈 문자열은 적재기가 받지 않는다.
ALTER TABLE screen_music_cues
    MODIFY scene_note VARCHAR(400) NULL;
