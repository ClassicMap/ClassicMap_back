-- 수상 줄의 notes 가 글자 없이 기호만 있는 줄(「—」)을 NULL 로 비운다.
--
-- 202612190001 이 오푸스 클래식 평생 공로상 목록 표의 빈 칸 표시(—)를 notes 로 넣었다.
-- 화면에 「—」만 보이므로 비운다. 12/19 운영에서 글자·숫자가 하나도 없는 notes 를 모두 찾으니
-- (REGEXP '[[:alnum:]]' 가 아닌 것, 빈 문자열 0줄) 아래 3줄뿐이었다.
-- id 와 옛 값이 같을 때만 바꾸므로 다시 넣어도 바뀌는 줄이 없다.

-- 389 마르타 아르헤리치(204) 2026 오푸스 클래식 어워드 평생 공로상
UPDATE artist_awards SET notes = NULL
WHERE id = 389 AND artist_id = 204 AND notes <=> '—';

-- 760 마리스 얀손스(288) 2019 오푸스 클래식 어워드 평생 공로상
UPDATE artist_awards SET notes = NULL
WHERE id = 760 AND artist_id = 288 AND notes <=> '—';

-- 2359 크리스타 루트비히(860) 2018 오푸스 클래식 어워드 평생 공로상
UPDATE artist_awards SET notes = NULL
WHERE id = 2359 AND artist_id = 860 AND notes <=> '—';
