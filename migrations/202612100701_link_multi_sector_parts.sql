-- 구간 2개 이상인 비교 작품의 구간을 악장(piece_parts)에 잇는다(사용자 결정 2-B, 2026-12-10).
-- 오선 머리에 악장 조성·박자를 그리고, 전곡 모드에서 구간을 악장 칸에 놓는 데 쓴다.
--
-- 이름으로 대상이 분명한 45개만 잇는다(카탈로그에 나오는 38 + 옛 PUBLISHED 7). 판정 근거는
-- seed-runs/tonality-2026-12-10/sector-part-links.tsv: 한국어 「N악장」과 영어 로마숫자가 같고 그 번호의 최상위
-- 악장이 하나뿐인 것, 「5번」「제7곡」이 sequence 와 같은 것, 레퀴엠 두 구간은 영어 이름이 하위 part 이름과 같은 것,
-- 골드베르크 「아리아」는 설명('여는 아리아')과 연주 시작 1~3초로 첫 Aria.
-- 작품에 보이는 악장이 없는 6곡(129·148·69·26024·78·140)의 구간 18개는 건드리지 않는다.
--
-- 구간 id·작품·sector_key·이름과 악장 id·작품·영어 이름이 예상한 값이고 아직 비어 있을 때만 바꾸므로 다시 돌려도 같다.

-- 71 구간 173 “라크리모사” → Lacrimosa dies illa
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40097 AND part.piece_id = sector.piece_id AND part.name_en = 'Lacrimosa dies illa'
SET sector.piece_part_id = part.id
WHERE sector.id = 173 AND sector.piece_id = 71
  AND sector.sector_key <=> 'lacrimosa' AND sector.sector_name = '“라크리모사”'
  AND sector.piece_part_id IS NULL;

-- 71 구간 284 「저주받은 자들이 혼란에 빠질 때」(Confutatis) → Confutatis maledictis
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40096 AND part.piece_id = sector.piece_id AND part.name_en = 'Confutatis maledictis'
SET sector.piece_part_id = part.id
WHERE sector.id = 284 AND sector.piece_id = 71
  AND sector.sector_key <=> 'confutatis' AND sector.sector_name = '「저주받은 자들이 혼란에 빠질 때」(Confutatis)'
  AND sector.piece_part_id IS NULL;

-- 76 구간 104 4악장 도입 (공포의 팡파르와 첼로 레치타티보) → IV. Finale. Presto – Allegro assai
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40663 AND part.piece_id = sector.piece_id AND part.name_en = 'IV. Finale. Presto – Allegro assai'
SET sector.piece_part_id = part.id
WHERE sector.id = 104 AND sector.piece_id = 76
  AND sector.sector_key <=> 'mv4-opening' AND sector.sector_name = '4악장 도입 (공포의 팡파르와 첼로 레치타티보)'
  AND sector.piece_part_id IS NULL;

-- 76 구간 274 2악장 Molto vivace 도입 (팀파니 옥타브와 푸가토) → II. Scherzo. Molto vivace – Presto
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40661 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Scherzo. Molto vivace – Presto'
SET sector.piece_part_id = part.id
WHERE sector.id = 274 AND sector.piece_id = 76
  AND sector.sector_key <=> 'mv2-opening' AND sector.sector_name = '2악장 Molto vivace 도입 (팀파니 옥타브와 푸가토)'
  AND sector.piece_part_id IS NULL;

-- 76 구간 278 4악장 「환희의 송가」 총합창 (Freude, schöner Götterfunken) → IV. Finale. Presto – Allegro assai
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40663 AND part.piece_id = sector.piece_id AND part.name_en = 'IV. Finale. Presto – Allegro assai'
SET sector.piece_part_id = part.id
WHERE sector.id = 278 AND sector.piece_id = 76
  AND sector.sector_key <=> 'mv4-freude-chorus' AND sector.sector_name = '4악장 「환희의 송가」 총합창 (Freude, schöner Götterfunken)'
  AND sector.piece_part_id IS NULL;

-- 77 구간 142 2악장 장송행진곡 도입 → II. Marcia funebre. Adagio assai
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40464 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Marcia funebre. Adagio assai'
SET sector.piece_part_id = part.id
WHERE sector.id = 142 AND sector.piece_id = 77
  AND sector.sector_key <=> 'mv2-marcia-funebre' AND sector.sector_name = '2악장 장송행진곡 도입'
  AND sector.piece_part_id IS NULL;

-- 77 구간 392 1악장 도입 (두 번의 E♭ 화음과 첼로 주제) → I. Allegro con brio
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40463 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro con brio'
SET sector.piece_part_id = part.id
WHERE sector.id = 392 AND sector.piece_id = 77
  AND sector.sector_key <=> 'mv1-opening' AND sector.sector_name = '1악장 도입 (두 번의 E♭ 화음과 첼로 주제)'
  AND sector.piece_part_id IS NULL;

-- 79 구간 64 2악장 Adagio cantabile → II. Adagio cantabile
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40268 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Adagio cantabile'
SET sector.piece_part_id = part.id
WHERE sector.id = 64 AND sector.piece_id = 79
  AND sector.sector_key <=> 'mv2-adagio' AND sector.sector_name = '2악장 Adagio cantabile'
  AND sector.piece_part_id IS NULL;

-- 79 구간 70 3악장 Rondo. Allegro → III. Rondo. Allegro
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40269 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Rondo. Allegro'
SET sector.piece_part_id = part.id
WHERE sector.id = 70 AND sector.piece_id = 79
  AND sector.sector_key <=> 'mv3-rondo' AND sector.sector_name = '3악장 Rondo. Allegro'
  AND sector.piece_part_id IS NULL;

-- 79 구간 397 1악장 재현부 맺음(감7화음 페르마타까지) → I. Grave – Allegro di molto e con brio
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40267 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Grave – Allegro di molto e con brio'
SET sector.piece_part_id = part.id
WHERE sector.id = 397 AND sector.piece_id = 79
  AND sector.sector_key <=> 'mv1-recap-closing' AND sector.sector_name = '1악장 재현부 맺음(감7화음 페르마타까지)'
  AND sector.piece_part_id IS NULL;

-- 80 구간 102 1악장 도입 (총주 화음과 피아노 서주) → I. Allegro
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40526 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro'
SET sector.piece_part_id = part.id
WHERE sector.id = 102 AND sector.piece_id = 80
  AND sector.sector_key <=> 'mv1-opening' AND sector.sector_name = '1악장 도입 (총주 화음과 피아노 서주)'
  AND sector.piece_part_id IS NULL;

-- 80 구간 273 2악장 Adagio un poco mosso 도입 (현의 찬가와 피아노 입장) → II. Adagio un poco mosso
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40527 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Adagio un poco mosso'
SET sector.piece_part_id = part.id
WHERE sector.id = 273 AND sector.piece_id = 80
  AND sector.sector_key <=> 'mv2-opening' AND sector.sector_name = '2악장 Adagio un poco mosso 도입 (현의 찬가와 피아노 입장)'
  AND sector.piece_part_id IS NULL;

-- 80 구간 349 2악장 피아노 입장 (현의 찬가 뒤) → II. Adagio un poco mosso
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 40527 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Adagio un poco mosso'
SET sector.piece_part_id = part.id
WHERE sector.id = 349 AND sector.piece_id = 80
  AND sector.sector_key <=> 'mv2-piano-entry' AND sector.sector_name = '2악장 피아노 입장 (현의 찬가 뒤)'
  AND sector.piece_part_id IS NULL;

-- 122 구간 123 1악장 도입 (독주 첫 주제) → I. Allegro molto appassionato
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 43468 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro molto appassionato'
SET sector.piece_part_id = part.id
WHERE sector.id = 123 AND sector.piece_id = 122
  AND sector.sector_key <=> 'mv1-opening' AND sector.sector_name = '1악장 도입 (독주 첫 주제)'
  AND sector.piece_part_id IS NULL;

-- 122 구간 346 2악장 Andante 첫 주제 (바이올린 입장부터 가운데 대목 전까지) → II. Andante
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 43469 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Andante'
SET sector.piece_part_id = part.id
WHERE sector.id = 346 AND sector.piece_id = 122
  AND sector.sector_key <=> 'mv2-andante-theme' AND sector.sector_name = '2악장 Andante 첫 주제 (바이올린 입장부터 가운데 대목 전까지)'
  AND sector.piece_part_id IS NULL;

-- 132 구간 118 2악장 로망스 도입 → II. Romance. Larghetto
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38609 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Romance. Larghetto'
SET sector.piece_part_id = part.id
WHERE sector.id = 118 AND sector.piece_id = 132
  AND sector.sector_key <=> 'mv2-romance' AND sector.sector_name = '2악장 로망스 도입'
  AND sector.piece_part_id IS NULL;

-- 132 구간 350 3악장 론도 주제 첫 제시 → III. Rondo. Vivace
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38610 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Rondo. Vivace'
SET sector.piece_part_id = part.id
WHERE sector.id = 350 AND sector.piece_id = 132
  AND sector.sector_key <=> 'mv3-rondo-opening' AND sector.sector_name = '3악장 론도 주제 첫 제시'
  AND sector.piece_part_id IS NULL;

-- 159 구간 38 3악장 코다 → III. Allegro con fuoco
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 44076 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Allegro con fuoco'
SET sector.piece_part_id = part.id
WHERE sector.id = 38 AND sector.piece_id = 159
  AND sector.sector_key <=> 'mv3-coda' AND sector.sector_name = '3악장 코다'
  AND sector.piece_part_id IS NULL;

-- 159 구간 39 1악장 도입부 → I. Allegro non troppo e molto maestoso – Allegro con spirito
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 44074 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro non troppo e molto maestoso – Allegro con spirito'
SET sector.piece_part_id = part.id
WHERE sector.id = 39 AND sector.piece_id = 159
  AND sector.sector_key <=> 'mv1-opening' AND sector.sector_name = '1악장 도입부'
  AND sector.piece_part_id IS NULL;

-- 197 구간 204 2악장 Largo 도입 (잉글리시 호른 주제) → II. Largo
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 49355 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Largo'
SET sector.piece_part_id = part.id
WHERE sector.id = 204 AND sector.piece_id = 197
  AND sector.sector_key <=> 'mv2-largo' AND sector.sector_name = '2악장 Largo 도입 (잉글리시 호른 주제)'
  AND sector.piece_part_id IS NULL;

-- 197 구간 308 4악장 Allegro con fuoco 도입 (금관의 주제) → IV. Allegro con fuoco
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 49357 AND part.piece_id = sector.piece_id AND part.name_en = 'IV. Allegro con fuoco'
SET sector.piece_part_id = part.id
WHERE sector.id = 308 AND sector.piece_id = 197
  AND sector.sector_key <=> 'mv4-opening' AND sector.sector_name = '4악장 Allegro con fuoco 도입 (금관의 주제)'
  AND sector.piece_part_id IS NULL;

-- 216 구간 209 1악장 Trauermarsch 도입 (트럼펫 독주) → I. Trauermarsch. In gemessenem Schritt. Streng. Wie ein Kondukt
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53543 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Trauermarsch. In gemessenem Schritt. Streng. Wie ein Kondukt'
SET sector.piece_part_id = part.id
WHERE sector.id = 209 AND sector.piece_id = 216
  AND sector.sector_key <=> 'mv1-trauermarsch' AND sector.sector_name = '1악장 Trauermarsch 도입 (트럼펫 독주)'
  AND sector.piece_part_id IS NULL;

-- 216 구간 269 4악장 Adagietto 도입 (현과 하프) → IV. Adagietto. Sehr langsam
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53546 AND part.piece_id = sector.piece_id AND part.name_en = 'IV. Adagietto. Sehr langsam'
SET sector.piece_part_id = part.id
WHERE sector.id = 269 AND sector.piece_id = 216
  AND sector.sector_key <=> 'mv4-adagietto' AND sector.sector_name = '4악장 Adagietto 도입 (현과 하프)'
  AND sector.piece_part_id IS NULL;

-- 216 구간 310 4악장 Adagietto 마지막 고조와 끝 (m.90~103) → IV. Adagietto. Sehr langsam
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53546 AND part.piece_id = sector.piece_id AND part.name_en = 'IV. Adagietto. Sehr langsam'
SET sector.piece_part_id = part.id
WHERE sector.id = 310 AND sector.piece_id = 216
  AND sector.sector_key <=> 'mv4-adagietto-climax' AND sector.sector_name = '4악장 Adagietto 마지막 고조와 끝 (m.90~103)'
  AND sector.piece_part_id IS NULL;

-- 225 구간 11 1악장 (카탈로그에 안 나오는 옛 구간) → I. Moderato
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53691 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Moderato'
SET sector.piece_part_id = part.id
WHERE sector.id = 11 AND sector.piece_id = 225
  AND sector.sector_key <=> NULL AND sector.sector_name = '1악장'
  AND sector.piece_part_id IS NULL;

-- 225 구간 12 2악장 (카탈로그에 안 나오는 옛 구간) → II. Adagio sostenuto
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53692 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Adagio sostenuto'
SET sector.piece_part_id = part.id
WHERE sector.id = 12 AND sector.piece_id = 225
  AND sector.sector_key <=> NULL AND sector.sector_name = '2악장'
  AND sector.piece_part_id IS NULL;

-- 225 구간 13 3악장 (카탈로그에 안 나오는 옛 구간) → III. Allegro scherzando
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53693 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Allegro scherzando'
SET sector.piece_part_id = part.id
WHERE sector.id = 13 AND sector.piece_id = 225
  AND sector.sector_key <=> NULL AND sector.sector_name = '3악장'
  AND sector.piece_part_id IS NULL;

-- 225 구간 84 1악장 → I. Moderato
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53691 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Moderato'
SET sector.piece_part_id = part.id
WHERE sector.id = 84 AND sector.piece_id = 225
  AND sector.sector_key <=> 'mv1-excerpt' AND sector.sector_name = '1악장'
  AND sector.piece_part_id IS NULL;

-- 225 구간 85 2악장 → II. Adagio sostenuto
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53692 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Adagio sostenuto'
SET sector.piece_part_id = part.id
WHERE sector.id = 85 AND sector.piece_id = 225
  AND sector.sector_key <=> 'mv2-excerpt' AND sector.sector_name = '2악장'
  AND sector.piece_part_id IS NULL;

-- 225 구간 86 3악장 → III. Allegro scherzando
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53693 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Allegro scherzando'
SET sector.piece_part_id = part.id
WHERE sector.id = 86 AND sector.piece_id = 225
  AND sector.sector_key <=> 'mv3-excerpt' AND sector.sector_name = '3악장'
  AND sector.piece_part_id IS NULL;

-- 225 구간 270 1악장 도입 (종소리 화음과 첫 주제) → I. Moderato
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53691 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Moderato'
SET sector.piece_part_id = part.id
WHERE sector.id = 270 AND sector.piece_id = 225
  AND sector.sector_key <=> 'mv1-opening' AND sector.sector_name = '1악장 도입 (종소리 화음과 첫 주제)'
  AND sector.piece_part_id IS NULL;

-- 226 구간 14 1악장 카덴챠 (카탈로그에 안 나오는 옛 구간) → I. Allegro ma non tanto
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53714 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro ma non tanto'
SET sector.piece_part_id = part.id
WHERE sector.id = 14 AND sector.piece_id = 226
  AND sector.sector_key <=> NULL AND sector.sector_name = '1악장 카덴챠'
  AND sector.piece_part_id IS NULL;

-- 226 구간 17 2악장 (카탈로그에 안 나오는 옛 구간) → II. Intermezzo: Adagio
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53715 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Intermezzo: Adagio'
SET sector.piece_part_id = part.id
WHERE sector.id = 17 AND sector.piece_id = 226
  AND sector.sector_key <=> NULL AND sector.sector_name = '2악장'
  AND sector.piece_part_id IS NULL;

-- 226 구간 18 3악장 - 클라이맥스 (카탈로그에 안 나오는 옛 구간) → III. Finale: Alla breve
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53716 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Finale: Alla breve'
SET sector.piece_part_id = part.id
WHERE sector.id = 18 AND sector.piece_id = 226
  AND sector.sector_key <=> NULL AND sector.sector_name = '3악장 - 클라이맥스'
  AND sector.piece_part_id IS NULL;

-- 226 구간 19 3악장 - 도입부 (카탈로그에 안 나오는 옛 구간) → III. Finale: Alla breve
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53716 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Finale: Alla breve'
SET sector.piece_part_id = part.id
WHERE sector.id = 19 AND sector.piece_id = 226
  AND sector.sector_key <=> NULL AND sector.sector_name = '3악장 - 도입부'
  AND sector.piece_part_id IS NULL;

-- 226 구간 80 1악장 카덴차 → I. Allegro ma non tanto
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53714 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro ma non tanto'
SET sector.piece_part_id = part.id
WHERE sector.id = 80 AND sector.piece_id = 226
  AND sector.sector_key <=> 'mv1-cadenza' AND sector.sector_name = '1악장 카덴차'
  AND sector.piece_part_id IS NULL;

-- 226 구간 81 2악장 → II. Intermezzo: Adagio
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53715 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Intermezzo: Adagio'
SET sector.piece_part_id = part.id
WHERE sector.id = 81 AND sector.piece_id = 226
  AND sector.sector_key <=> 'mv2-highlight' AND sector.sector_name = '2악장'
  AND sector.piece_part_id IS NULL;

-- 226 구간 82 3악장 - 클라이맥스 → III. Finale: Alla breve
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53716 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Finale: Alla breve'
SET sector.piece_part_id = part.id
WHERE sector.id = 82 AND sector.piece_id = 226
  AND sector.sector_key <=> 'mv3-climax' AND sector.sector_name = '3악장 - 클라이맥스'
  AND sector.piece_part_id IS NULL;

-- 226 구간 83 3악장 - 도입부 → III. Finale: Alla breve
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 53716 AND part.piece_id = sector.piece_id AND part.name_en = 'III. Finale: Alla breve'
SET sector.piece_part_id = part.id
WHERE sector.id = 83 AND sector.piece_id = 226
  AND sector.sector_key <=> 'mv3-opening' AND sector.sector_name = '3악장 - 도입부'
  AND sector.piece_part_id IS NULL;

-- 458 구간 99 2악장 Andante → II. Andante
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38279 AND part.piece_id = sector.piece_id AND part.name_en = 'II. Andante'
SET sector.piece_part_id = part.id
WHERE sector.id = 99 AND sector.piece_id = 458
  AND sector.sector_key <=> 'mv2-andante' AND sector.sector_name = '2악장 Andante'
  AND sector.piece_part_id IS NULL;

-- 458 구간 312 1악장 Allegro → I. Allegro
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38278 AND part.piece_id = sector.piece_id AND part.name_en = 'I. Allegro'
SET sector.piece_part_id = part.id
WHERE sector.id = 312 AND sector.piece_id = 458
  AND sector.sector_key <=> 'mv1-allegro' AND sector.sector_name = '1악장 Allegro'
  AND sector.piece_part_id IS NULL;

-- 461 구간 283 아리아 → Aria
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 52912 AND part.piece_id = sector.piece_id AND part.name_en = 'Aria'
SET sector.piece_part_id = part.id
WHERE sector.id = 283 AND sector.piece_id = 461
  AND sector.sector_key <=> 'aria' AND sector.sector_name = '아리아'
  AND sector.piece_part_id IS NULL;

-- 463 구간 297 5번 E단조 → No. 5 in E minor
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38631 AND part.piece_id = sector.piece_id AND part.name_en = 'No. 5 in E minor'
SET sector.piece_part_id = part.id
WHERE sector.id = 297 AND sector.piece_id = 463
  AND sector.sector_key <=> 'no5-whole' AND sector.sector_name = '5번 E단조'
  AND sector.piece_part_id IS NULL;

-- 463 구간 309 11번 A단조 「겨울바람」 → No. 11 in A minor "Winter Wind"
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 38636 AND part.piece_id = sector.piece_id AND part.name_en = 'No. 11 in A minor "Winter Wind"'
SET sector.piece_part_id = part.id
WHERE sector.id = 309 AND sector.piece_id = 463
  AND sector.sector_key <=> 'no11-whole' AND sector.sector_name = '11번 A단조 「겨울바람」'
  AND sector.piece_part_id IS NULL;

-- 464 구간 68 제7곡 트로이메라이 → Träumerei
UPDATE performance_sectors sector
JOIN piece_parts part
  ON part.id = 42485 AND part.piece_id = sector.piece_id AND part.name_en = 'Träumerei'
SET sector.piece_part_id = part.id
WHERE sector.id = 68 AND sector.piece_id = 464
  AND sector.sector_key <=> 'no7-traumerei' AND sector.sector_name = '제7곡 트로이메라이'
  AND sector.piece_part_id IS NULL;
