-- 목록에서 숨길 중복 음반(loser)과 남길 음반(winner)을 적는 표.
--
-- 배경: 같은 Apple 앨범이 참여 연주자마다 따로 recordings 행으로 들어와 있었다.
-- 202608050006 이 같은 Apple album id 묶음에서 MIN(id) 를 winner 로 골라 나머지를
-- review_queue(APPLE_ALBUM_DUPLICATE_RECORDING) 에 남겼고, 202608050011 이 loser 의
-- 연주자를 winner 의 recording_contributors 로 옮기고 큐를 APPROVED 로 닫았다.
-- loser 행은 지우지 않았으므로 앨범 목록(browse·검색·레이블 수·GET /recordings)에 같은 앨범이 두 번 나왔다.
--
-- 이 표에 있는 recording_id 는 목록에서 빼고, /recordings/<id> 직접 조회는 그대로 둔다.
-- recordings 행은 지우거나 고치지 않는다. 표의 줄을 지우면 원래대로 돌아간다.
-- winner 가 지워지면 CASCADE 로 표시도 사라져 loser 가 다시 목록에 나온다(앨범이 통째로 숨지 않게).
--
-- 넣는 기준(모두 만족할 때만, 이름은 보지 않는다):
--   - 202608050011 이 합친 큐 줄(APPROVED, resolution.action = merged_into_recording_contributors)
--   - loser·winner 행이 모두 있고 서로 다름, winner 자신은 loser 가 아님
--   - 두 행의 apple_music_id 가 비어 있지 않고 같음
--   - 두 행의 UPC 가 둘 다 있으면 같음
--   - loser 의 artist_id 가 winner 의 recording_contributors 에 있음(연주자 목록에서 앨범이 사라지지 않게)

CREATE TABLE recording_duplicates (
    recording_id INT NOT NULL,
    canonical_recording_id INT NOT NULL,
    reason_code VARCHAR(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    evidence JSON NOT NULL,
    created_at TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    PRIMARY KEY (recording_id),
    INDEX idx_recording_duplicates_canonical (canonical_recording_id),
    CONSTRAINT fk_recording_duplicates_recording
        FOREIGN KEY (recording_id) REFERENCES recordings(id) ON DELETE CASCADE,
    CONSTRAINT fk_recording_duplicates_canonical
        FOREIGN KEY (canonical_recording_id) REFERENCES recordings(id) ON DELETE CASCADE,
    CONSTRAINT chk_recording_duplicates_reason
        CHECK (reason_code IN ('same_apple_album'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO recording_duplicates (recording_id, canonical_recording_id, reason_code, evidence)
SELECT
    loser.id,
    winner.id,
    'same_apple_album',
    JSON_OBJECT(
        'reviewQueueId', pair.queue_id,
        'appleMusicId', loser.apple_music_id,
        'upc', loser.upc,
        'detectedBy', '202608050006',
        'contributorsMergedBy', '202608050011',
        'migration', '202612190030'
    )
FROM (
    SELECT
        queue.id AS queue_id,
        -- 큐에는 숫자가 아닌 target_id 도 있다. 실행 계획과 상관없이 CAST 가 그 줄을 만나지 않게 CASE 로 막는다.
        CASE WHEN REGEXP_LIKE(queue.target_id, '^[0-9]+$')
             THEN CAST(queue.target_id AS UNSIGNED) END AS loser_id,
        CASE WHEN REGEXP_LIKE(JSON_UNQUOTE(JSON_EXTRACT(queue.evidence, '$.winnerRecordingId')), '^[0-9]+$')
             THEN CAST(JSON_UNQUOTE(JSON_EXTRACT(queue.evidence, '$.winnerRecordingId')) AS UNSIGNED) END AS winner_id
    FROM review_queue queue
    WHERE queue.target_type = 'recording'
      AND queue.reason_code = 'APPLE_ALBUM_DUPLICATE_RECORDING'
      AND queue.status = 'APPROVED'
      AND JSON_UNQUOTE(JSON_EXTRACT(queue.resolution, '$.action')) = 'merged_into_recording_contributors'
) pair
JOIN recordings loser ON loser.id = pair.loser_id
JOIN recordings winner ON winner.id = pair.winner_id
WHERE loser.id <> winner.id
  AND loser.apple_music_id IS NOT NULL
  AND TRIM(loser.apple_music_id) <> ''
  AND loser.apple_music_id = winner.apple_music_id
  AND NOT (
      loser.upc IS NOT NULL AND TRIM(loser.upc) <> ''
      AND winner.upc IS NOT NULL AND TRIM(winner.upc) <> ''
      AND loser.upc <> winner.upc
  )
  AND EXISTS (
      SELECT 1 FROM recording_contributors contributor
      WHERE contributor.recording_id = winner.id
        AND contributor.artist_id = loser.artist_id
  )
  AND NOT EXISTS (
      SELECT 1 FROM review_queue other
      WHERE other.target_type = 'recording'
        AND other.reason_code = 'APPLE_ALBUM_DUPLICATE_RECORDING'
        AND other.target_id = CAST(winner.id AS CHAR)
  )
  AND NOT EXISTS (
      SELECT 1 FROM recording_duplicates existing
      WHERE existing.recording_id = loser.id
  );
