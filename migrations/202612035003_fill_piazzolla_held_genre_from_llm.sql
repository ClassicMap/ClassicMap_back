-- 피아졸라: F7(202612034002)이 근거를 못 찾아 보류한 17곡 중 LLM 이 갈래를 낸 9곡을 12/3 사용자 결정(추천안대로)으로 반영한다.
-- 근거: seed_pipeline/curation/piece-genre-llm-2026-12-03/(results/piazzolla.jsonl, prompt_piazzolla.md). 모름 8곡은 '기타'에 그대로 둔다.
-- 빈 칸은 빈 칸일 때만 채우고, 지금 갈래가 있는 줄은 덤프 때 값일 때만 바꾼다. 653 은 실내악으로 옮기며 F7 과 같이 제목 앞 「가곡」을 뗀다.
-- 작품 8곡. 갈래/형식별: vocal/song 6, chamber/chamber_other 1, screen/soundtrack 1

UPDATE pieces SET title = 'Soledad', genre = 'chamber', form_key = 'chamber_other'
WHERE id = 653 AND composer_id = 99 AND title = '가곡 <Soledad>'
  AND genre = 'vocal' AND form_key = 'song';
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 1700 AND composer_id = 99 AND title = 'Olhos de Ressaca'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 1724 AND composer_id = 99 AND title = 'El mundo de los dos'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 1999 AND composer_id = 99 AND title = 'Oda para un hippie'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 2181 AND composer_id = 99 AND title = 'As Ilhas'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 2259 AND composer_id = 99 AND title = 'El gordo triste'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 2281 AND composer_id = 99 AND title = 'Los Paraguas de Buenos Aires'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 2643 AND composer_id = 99 AND title = 'Enrico IV'
  AND genre IS NULL AND form_key IS NULL;
