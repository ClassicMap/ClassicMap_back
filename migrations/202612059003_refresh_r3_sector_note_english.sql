-- 라흐마니노프 3번(작품 226) 전체 연주 시범에서 한국어를 다시 쓴 줄의 영어를 맞춘다.
-- 한국어 원문은 fullperf-2026-12-05-226/notes.jsonl 을 적재기로 넣어 바꾼다(적재기는 _en 칸을 쓰지 않는다).
-- 202612049005 와 같은 방식으로, 한국어가 옛 값이든 새 값이든 맞을 때만 영어를 넣는다. 두 번 넣어도 같다.
-- 구간 81~83 안내는 지금 한국어가 비어 있어(NULL) 비었거나 새 값일 때만 넣는다.
-- 구간 81~83 추천 비교, 새 오시아 구간, 새 연주 노트의 영어는 발행 뒤 id·행이 생기면 따로 넣는다.

UPDATE performance_sectors
SET description_en = 'The passage where the piano alone opens the first-movement cadenza after the orchestra stops. Rachmaninoff left this cadenza in two versions, and this section gathers only performances of the original version, which runs lightly in quick figures. The performances differ most in **when they first reach nearly full volume**: some get there in under 30 seconds, others only after 1 minute 20 seconds.'
WHERE id = 80 AND piece_id = 226 AND sector_key = 'mv1-cadenza'
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) IN (
    '1052edb3dafe21776aca1bb59d86eb9c4f1ec21638721cbfde3a9e4502259f51',
    '5628402afe4595fa3560bd91590270d36aea8042311eb98923614740bcee8d33'
  );

UPDATE performance_sectors
SET description_en = 'The middle of the second-movement Intermezzo, about six minutes into the movement. It dips once around the middle, rises again to nearly full volume, then softens and ends at a breath between phrases. All six performances follow this shape, but their **length** differs: the same passage takes from 1 minute 23 seconds to 1 minute 43 seconds.'
WHERE id = 81 AND piece_id = 226 AND sector_key = 'mv2-highlight'
  AND origin = 'seed' AND editor_locked = FALSE
  AND (description IS NULL
    OR SHA2(description, 256) = 'c025c5dd0ea67f74a40f8b2e8fc92a606626e72d1ec57564888aebf915b36997');

UPDATE performance_sectors
SET description_en = 'The last five minutes or so of the Finale, up to the final chord that closes the concerto. All six performances play loudly around the middle, suddenly drop back, then build again to their loudest within the last minute. The **length** ranges from 4 minutes 37 seconds to 5 minutes 16 seconds, and the pace differs most in the last minute and a half.'
WHERE id = 82 AND piece_id = 226 AND sector_key = 'mv3-climax'
  AND origin = 'seed' AND editor_locked = FALSE
  AND (description IS NULL
    OR SHA2(description, 256) = 'bba773a593302e6b99f404375cb9a823412ba6cf4a49a7297070f913ebadc189');

UPDATE performance_sectors
SET description_en = 'The opening of the Finale, which follows the second movement without a break. It runs from the start of the Finale until the first theme is firmly established. The performances differ most in **length**: the same passage takes from 1 minute 9 seconds to 1 minute 21 seconds.'
WHERE id = 83 AND piece_id = 226 AND sector_key = 'mv3-opening'
  AND origin = 'seed' AND editor_locked = FALSE
  AND (description IS NULL
    OR SHA2(description, 256) = '5664cc086e69d5ee347972de0a668978bd7c12fc1f5d89b30621655a431f33ec');

-- 유자 왕(연주 224): 제목은 그대로라 영어 제목도 그대로다
UPDATE performance_listening_notes
SET note_en = 'After sinking even deeper in the middle, it builds up all at once in about 10 seconds. It reaches nearly full volume only with about 13 seconds left.'
WHERE performance_id = 224
  AND SHA2(note, 256) IN (
    '5ef1723ea098aee16a62492d66683acba11d8b74e008c73b0e2eba3190c36d3b',
    '40e4ae8f628f91880d24badf28d62b5fce5db2f788ca60391b359dc2120be4a6'
  );

-- 임윤찬(연주 225)
UPDATE performance_listening_notes
SET headline_en = 'Driving the second half',
    note_en = 'After catching its breath briefly twice early on, it drives the second half with force. Unlike Lugansky, it reaches nearly full volume only after the first minute.'
WHERE performance_id = 225
  AND SHA2(note, 256) IN (
    '1e4caf48f12c4ae76af33e9c7a62d90fe5eb5e3bc51f4fb39dc62a98f8e5406c',
    '2c6e7e89754bb8a17e93ba07db78e63c25bdd8ae4f7aa8f36398c85b136ec376'
  );

-- 구간 80 추천 비교: 유자 왕·랑랑에서 루간스키·유자 왕으로 바뀐다
UPDATE sector_featured_pairs
SET title_en = 'Lugansky arrives early, Yuja Wang holds back',
    note_en = 'Lugansky reaches nearly full volume in under 30 seconds and stays close to it through the second half. Yuja Wang saves nearly full volume until about 13 seconds before the end.'
WHERE sector_id = 80
  AND SHA2(title, 256) IN (
    'c3c0008260e091efd7d15ce3137bb56ef9e7429628b86904749cb448986d33e9',
    'e07856d96f55f9c32beeb9439227b1162a03a476291a615a58dc8bae23773faa'
  );
