-- 정명훈 4악장 띠(연주 96)를 첫 화음으로 옮긴 뒤(202612049004) 고친 듣기 노트의 영어를 새 한국어에 맞춘다.
-- 한국어 원문은 fullperf-2026-12-04-75/notes.jsonl 을 적재기로 다시 넣어 바꾼다(적재기는 _en 칸을 쓰지 않는다).
-- 202612036002 와 같은 방식으로, 한국어가 옛 값이든 새 값이든 맞을 때만 영어를 넣는다. 두 번 넣어도 같다.
-- 제목(「센 소리는 짧게」)은 그대로라 영어도 그대로다.
-- 새 구간(2악장 두 주제·3악장 스케르초)의 영어는 발행 뒤 id 가 생기면 따로 넣는다.

UPDATE performance_listening_notes
SET note_en = 'About 4 seconds after the first chord, it steps down a level and holds that level for a long time. At 56 seconds, it is about 8 seconds shorter than Kleiber.'
WHERE performance_id = 96
  AND SHA2(note, 256) IN (
    '3115a0fb9ea482984966adec174398f60a13416a8ffeb3040f72eaffdc54d350',
    '8dd10f64ed369a87d96e9913db605aa66325bcf286d140ef5ee3b96828a9f93f'
  );
