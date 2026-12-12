-- 브리튼 「청소년을 위한 관현악 입문」(작품 356) 악장 15줄에 한국어·영어 이름을 달아 EDITOR_REVIEWED 로 올린다.
--
-- 15줄은 옛 manual 악장(FACTS_VERIFIED, MusicBrainz 원제만 있음)이라 비교 화면 전곡 모드의 악장 목록
-- (media.parts)에 나오지 않는다. 운영의 세 원본(프레빈·슬래트킨·오르먼디)이 모두 작품 전체를 담아
-- 전곡 모드(fullperf-2026-12-13-356)를 켜면서 이름을 채운다.
--
-- 이름은 MusicBrainz 작품(op. 34)의 악장 원제(빠르기말 포함)를 따른다. 주제·변주 A~M·푸가와 각 변주를 맡은 악기다.
-- 악기 이름은 악보 표기대로 복수형으로 쓰고, 변주 L 은 악보대로 트롬본과 튜바로 쓴다(MusicBrainz 는 trombone).
-- 변주곡이라 모차르트 변주곡(작품 436)처럼 movement_number 는 비워 두고 화면은 순번(1~15)을 쓴다.
-- 지금 값이 옛 값 그대로일 때만 바꾸므로 다시 돌려도 같다.

UPDATE piece_parts SET name_ko = '주제', name_en = 'Theme. Allegro maestoso e largamente', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38500 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 1 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 A. 플루트와 피콜로', name_en = 'Variation A. Presto (flutes and piccolo)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38509 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 2 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 B. 오보에', name_en = 'Variation B. Lento (oboes)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38506 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 3 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 C. 클라리넷', name_en = 'Variation C. Moderato (clarinets)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38507 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 4 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 D. 바순', name_en = 'Variation D. Allegro alla marcia (bassoons)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38503 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 5 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 E. 바이올린', name_en = 'Variation E. Brillante – alla polacca (violins)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38502 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 6 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 F. 비올라', name_en = 'Variation F. Meno mosso (violas)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38499 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 7 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 G. 첼로', name_en = 'Variation G (cellos)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38505 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 8 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 H. 더블베이스', name_en = 'Variation H. Cominciando lento ma poco a poco accelerando (double basses)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38501 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 9 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 I. 하프', name_en = 'Variation I. Maestoso (harp)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38495 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 10 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 J. 호른', name_en = 'Variation J. L''istesso tempo (horns)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38508 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 11 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 K. 트럼펫', name_en = 'Variation K. Vivace (trumpets)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38497 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 12 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 L. 트롬본과 튜바', name_en = 'Variation L. Allegro pomposo (trombones and tuba)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38496 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 13 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '변주 M. 타악기', name_en = 'Variation M. Moderato (percussion)', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38504 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 14 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
UPDATE piece_parts SET name_ko = '푸가', name_en = 'Fugue. Allegro molto', editorial_status = 'EDITOR_REVIEWED'
WHERE id = 38498 AND piece_id = 356 AND parent_part_id IS NULL AND sequence_number = 15 AND editorial_status = 'FACTS_VERIFIED' AND name_ko IS NULL;
