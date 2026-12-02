-- 작곡가 화면 '기타'(갈래 없음) 줄이기 2026-12-03: S·A 작곡가 '기타' 652곡을 LLM 이 분류한 결과 중 자신감 '높음' 줄로 빈 갈래·형식을 채운다.
-- 근거와 생성기: seed_pipeline/curation/piece-genre-llm-2026-12-03/(README.md, genre_llm.py, results/target.jsonl). 시험 200곡에서 '높음' 갈래 정확도 98.5%(133/135).
-- 카논·음악적 농담(정책 미정)과 11/17 에 사람이 비워 둔 곡(fill.py REJECT)은 '높음'이어도 빼고 확인표로 보냈다.
-- 갈래·형식이 둘 다 비어 있고 제목이 덤프 때와 같을 때만 바꾼다(이미 있는 값은 그대로, 두 번 넣어도 같다).
-- 작품 292곡. 갈래/형식별: piano/character 79, piano/piano_other 29, chamber/chamber_other 23, orchestral/orchestral_other 16, orchestral/incidental 15, piano/organ 14, concerto/concertante 13, vocal/choral 9, vocal/sacred 9, piano/dance 9, chamber/solo 7, piano/waltz 7, stage/opera 6, vocal/song 6, orchestral/serenade 6, piano/four_hands 5, stage/stage_excerpt 5, chamber/wind_chamber 4, piano/sonata 4, piano/polonaise 4, chamber/string_quartet 3, piano/variations 3, chamber/string_ensemble 2, vocal/cantata 2, orchestral/dance_march 2, screen/soundtrack 2, vocal/oratorio_passion 1, vocal/folk 1, chamber/piano_chamber 1, symphony/sinfonia 1, concerto/piano_concerto 1, chamber/duo_sonata 1, stage/stage_other 1, orchestral/symphonic_poem 1

UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 472 AND composer_id = 92 AND title = 'Six'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 489 AND composer_id = 92 AND title = 'One²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 501 AND composer_id = 95 AND title = 'Réveil des oiseaux'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 509 AND composer_id = 92 AND title = 'One⁵'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 580 AND composer_id = 95 AND title = 'La Fauvette des jardins, I/50'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'string_ensemble'
WHERE id = 589 AND composer_id = 94 AND title = 'Phantasy in F minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 599 AND composer_id = 101 AND title = 'Children’s Album, Book I'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 639 AND composer_id = 95 AND title = 'Cantéyodjayâ'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 651 AND composer_id = 37 AND title = '몽상과 카프리스'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 682 AND composer_id = 95 AND title = 'Le Banquet céleste'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 686 AND composer_id = 95 AND title = 'Les Corps glorieux'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 687 AND composer_id = 95 AND title = 'Diptyque'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 688 AND composer_id = 95 AND title = 'Et exspecto resurrectionem mortuorum, I/47'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 692 AND composer_id = 95 AND title = 'Livre d’orgue'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 693 AND composer_id = 95 AND title = 'Méditations sur le Mystère de la Sainte Trinité'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 694 AND composer_id = 95 AND title = 'Le Merle noir'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 697 AND composer_id = 95 AND title = 'La Nativité du Seigneur'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 698 AND composer_id = 95 AND title = 'Les Offrandes oubliées, I/5'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'four_hands'
WHERE id = 706 AND composer_id = 95 AND title = 'Visions de l’Amen, I/25'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 707 AND composer_id = 95 AND title = 'Des canyons aux étoiles..., I/51'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 710 AND composer_id = 95 AND title = 'Le tombeau resplendissant'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 711 AND composer_id = 95 AND title = 'Livre du Saint Sacrement'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 712 AND composer_id = 95 AND title = 'Petites esquisses d''oiseaux, I/54'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 714 AND composer_id = 95 AND title = 'La Ville d’en haut, I/56'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 716 AND composer_id = 95 AND title = 'Éclairs sur l’Au-delà'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 718 AND composer_id = 95 AND title = 'Monodie, I/45a'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 720 AND composer_id = 95 AND title = 'Offrande au Saint-Sacrement'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'oratorio_passion'
WHERE id = 726 AND composer_id = 95 AND title = 'La Transfiguration de Notre Seigneur Jésus-Christ, I/48'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 758 AND composer_id = 86 AND title = 'Jazzbo Brown'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 775 AND composer_id = 95 AND title = 'Apparition de l’Église Éternelle'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 776 AND composer_id = 95 AND title = 'Chronochromie, I/43'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 820 AND composer_id = 95 AND title = 'Oiseaux exotiques, I/41'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 870 AND composer_id = 87 AND title = 'Halil'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 914 AND composer_id = 37 AND title = 'Sara la baigneuse Op. 11'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 944 AND composer_id = 87 AND title = 'Thirteen Anniversaries'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'string_quartet'
WHERE id = 1042 AND composer_id = 92 AND title = 'Four'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 1057 AND composer_id = 87 AND title = 'Hashkiveinu'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 1059 AND composer_id = 94 AND title = 'Fanfare for St. Edmondsbury'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1064 AND composer_id = 92 AND title = 'Amores'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 1073 AND composer_id = 87 AND title = 'Seven Anniversaries'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1098 AND composer_id = 94 AND title = 'Reveille'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 1144 AND composer_id = 94 AND title = 'A Boy Was Born Op. 3'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 1183 AND composer_id = 95 AND title = 'Transportes de joie'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 1206 AND composer_id = 86 AND title = 'Three-Quarter Blues'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1217 AND composer_id = 92 AND title = 'Music of Changes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1238 AND composer_id = 94 AND title = 'Reflection'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'folk'
WHERE id = 1249 AND composer_id = 94 AND title = 'I Will Give My Love an Apple'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 1335 AND composer_id = 94 AND title = '스코틀랜드 발라드'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 1366 AND composer_id = 92 AND title = 'One⁶'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 1416 AND composer_id = 95 AND title = 'Verset pour la Fête de la Dédicace'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1427 AND composer_id = 92 AND title = '2개의 파스토랄'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1434 AND composer_id = 101 AND title = 'Music to G. Sundukian''s Play "The Ravaged Hearth"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 1482 AND composer_id = 95 AND title = 'Sept haïkaï'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1629 AND composer_id = 101 AND title = 'Music to S. Mikhalkov''s Play "Ilia Golovin"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1650 AND composer_id = 101 AND title = 'Music to W. Shakespeare''s Tragedy "Macbeth"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1670 AND composer_id = 101 AND title = 'Music to I. Mikitenko''s Play "An Affair of Honour"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1706 AND composer_id = 92 AND title = 'Root of an Unfocus'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1707 AND composer_id = 92 AND title = 'Two⁴'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 1747 AND composer_id = 87 AND title = 'Four Sabras'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1754 AND composer_id = 92 AND title = 'Two⁶'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 1782 AND composer_id = 94 AND title = 'Tema "Sacher"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1825 AND composer_id = 98 AND title = 'Central Park in the Dark'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1865 AND composer_id = 92 AND title = 'Five³'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1889 AND composer_id = 92 AND title = 'Two⁵'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1892 AND composer_id = 101 AND title = 'Music to M. Aliger''s Play "A Tale of Truth"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1902 AND composer_id = 101 AND title = 'Music to N. Pogodin''s Play "The Kremlin Chimes"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 1910 AND composer_id = 92 AND title = 'One⁴'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'opera'
WHERE id = 1913 AND composer_id = 94 AND title = 'The Burning Fiery Furnace'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 1933 AND composer_id = 94 AND title = 'The Ballad of Little Musgrave and Lady Barnard'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1937 AND composer_id = 95 AND title = 'Oraison'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1951 AND composer_id = 101 AND title = 'Music to M. Lermontov''s Drama "Masquerada" Op. 48'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1971 AND composer_id = 95 AND title = 'Un sourire'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1983 AND composer_id = 101 AND title = 'Music to V. Kirshon''s Play "The Big Day"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'cantata'
WHERE id = 1998 AND composer_id = 94 AND title = 'The Company of Heaven'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'four_hands'
WHERE id = 2010 AND composer_id = 92 AND title = 'Two²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'string_quartet'
WHERE id = 2062 AND composer_id = 94 AND title = 'Alla Marcia'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2121 AND composer_id = 101 AND title = 'Music to Lope de Vega''s Comedy "The Valencian Widow"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 2150 AND composer_id = 37 AND title = 'Fleuve du tage'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 2206 AND composer_id = 94 AND title = 'Lacrymae'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 2227 AND composer_id = 95 AND title = 'Un Vitrail et des oiseaux'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2235 AND composer_id = 94 AND title = 'Russian Funeral'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2238 AND composer_id = 87 AND title = 'Mippy를 위한 엘레지 I'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2278 AND composer_id = 92 AND title = 'Fifty-Eight'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 2284 AND composer_id = 94 AND title = 'Fanfare for St. Edmundsbury'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2309 AND composer_id = 92 AND title = 'Daughters of the Lonesome Isle'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 2315 AND composer_id = 92 AND title = 'Seven Haiku'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 2326 AND composer_id = 95 AND title = 'La Tristesse d''un grand ciel blanc'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'opera'
WHERE id = 2344 AND composer_id = 92 AND title = 'Europera 3'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 2379 AND composer_id = 92 AND title = 'Some of "The Harmony of Maine"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'four_hands'
WHERE id = 2397 AND composer_id = 92 AND title = 'A Book of Music'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 2401 AND composer_id = 92 AND title = 'Music for Wind Instruments'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2420 AND composer_id = 101 AND title = 'Music to A. Kron''s Play "Detailed Reconnaissance"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2467 AND composer_id = 92 AND title = 'Bacchanale'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2493 AND composer_id = 92 AND title = 'A Valentine Out of Season'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2521 AND composer_id = 92 AND title = 'Two'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2542 AND composer_id = 92 AND title = 'Third Construction'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2545 AND composer_id = 87 AND title = '무용을 위한 음악 2번'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 2560 AND composer_id = 92 AND title = '27′10.554″'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 2569 AND composer_id = 92 AND title = 'One⁸'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2578 AND composer_id = 101 AND title = 'Music to A. Iakobson''s Play "The Angel-Protector from Nebraska"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'opera'
WHERE id = 2589 AND composer_id = 92 AND title = 'Europera 4'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 2606 AND composer_id = 92 AND title = '59 1/2 seconds'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2614 AND composer_id = 92 AND title = 'Our Spring Will Come'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2635 AND composer_id = 92 AND title = 'First Construction (In Metal)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2636 AND composer_id = 92 AND title = '6개의 멜로디'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2658 AND composer_id = 101 AND title = 'Music to A. Perventsev''s Play "The Southern Junction"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 2666 AND composer_id = 94 AND title = 'Friday Afternoons Op. 7'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2724 AND composer_id = 92 AND title = 'Two³'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2726 AND composer_id = 101 AND title = 'Music to B. Lavrenev''s Play "Lermontov"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2753 AND composer_id = 92 AND title = 'Second Construction'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 2769 AND composer_id = 101 AND title = 'Spartak: Adagio'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2817 AND composer_id = 92 AND title = 'The Perilous Night'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2835 AND composer_id = 101 AND title = 'Music to A. Paronian''s Play "Uncle Bagdasar"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2847 AND composer_id = 92 AND title = 'Seventy-Four'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'variations'
WHERE id = 2852 AND composer_id = 87 AND title = 'Touches'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2856 AND composer_id = 92 AND title = 'Four⁴'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'opera'
WHERE id = 2868 AND composer_id = 94 AND title = 'The Prodigal Son Op. 81'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2891 AND composer_id = 101 AND title = 'Music to W. Shakespeare''s Tragedy "King Lear"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2895 AND composer_id = 87 AND title = 'A Musical Toast'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2921 AND composer_id = 92 AND title = 'Postcard from Heaven'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2956 AND composer_id = 92 AND title = 'Twenty-Three'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2978 AND composer_id = 92 AND title = 'Ten'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 2996 AND composer_id = 94 AND title = 'Children''s Crusade'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 7511 AND composer_id = 100 AND title = 'Le Piccadilly'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 7561 AND composer_id = 100 AND title = 'Le Poisson rêveur'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 7621 AND composer_id = 100 AND title = 'Chez le docteur'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 7623 AND composer_id = 100 AND title = '첫 번째 미뉴에트'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 7648 AND composer_id = 100 AND title = 'Quatre Ogives'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 7953 AND composer_id = 100 AND title = 'Sonnerie pour réveiller le bon gros roi des singes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8000 AND composer_id = 100 AND title = 'Heures séculaires et Instantanées'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 8099 AND composer_id = 100 AND title = 'Allegro'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 8127 AND composer_id = 97 AND title = '3 Traditional Rhymes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 8163 AND composer_id = 97 AND title = 'Klavierstück, op. posth.'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 8304 AND composer_id = 91 AND title = 'Dithyrambi'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'four_hands'
WHERE id = 8389 AND composer_id = 100 AND title = 'Aperçus désagréables'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 8404 AND composer_id = 100 AND title = 'Passacaille (pas trop vif)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 8419 AND composer_id = 100 AND title = 'Poudre d’or'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8457 AND composer_id = 100 AND title = 'Vieux Sequins et Vieilles Cuirasses'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8543 AND composer_id = 100 AND title = 'Chapitres tournés en tous sens'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8623 AND composer_id = 100 AND title = 'Croquis et agaceries d’un gros bonhomme en bois'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 8734 AND composer_id = 100 AND title = 'Vexations (version 1)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8849 AND composer_id = 100 AND title = 'Enfantillages pittoresques'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8889 AND composer_id = 100 AND title = 'Trois Sonneries de la Rose+Croix'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'piano_chamber'
WHERE id = 8944 AND composer_id = 98 AND title = 'In Re Con Moto et al.'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8945 AND composer_id = 100 AND title = 'Peccadilles importunes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8997 AND composer_id = 100 AND title = 'Verset laïque et somptueux'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9071 AND composer_id = 100 AND title = 'Musiques intimes et secrètes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 9255 AND composer_id = 100 AND title = 'Choses vues à droite et à gauche (sans lunettes)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9262 AND composer_id = 100 AND title = 'Avant-dernières pensées'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9409 AND composer_id = 100 AND title = 'Carnet d’esquisses et de croquis'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9450 AND composer_id = 100 AND title = 'Danse de travers (Avant-première en forme d’air à faire fuir)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 9491 AND composer_id = 98 AND title = 'Three Improvisations S. 117'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9709 AND composer_id = 100 AND title = '2개의 밤의 몽상'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9711 AND composer_id = 100 AND title = 'Danse de travers II'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9949 AND composer_id = 100 AND title = 'Légende californienne'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9953 AND composer_id = 100 AND title = 'Modéré'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10073 AND composer_id = 97 AND title = 'Kinderstück'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10089 AND composer_id = 100 AND title = 'Leit-motiv du « Panthée »'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10121 AND composer_id = 100 AND title = 'L''Enfance de Ko-quo (recommandations maternelles)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 10305 AND composer_id = 97 AND title = '3 Poems'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10313 AND composer_id = 100 AND title = 'Menus Propos Enfantins'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10390 AND composer_id = 100 AND title = 'Pages mystiques'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 10447 AND composer_id = 100 AND title = 'Trois Sarabandes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10456 AND composer_id = 100 AND title = 'Embryons desséchés'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10786 AND composer_id = 100 AND title = 'Trois nouvelles enfantines'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 10847 AND composer_id = 98 AND title = 'The Rainbow'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10960 AND composer_id = 100 AND title = 'Descriptions automatiques'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 10980 AND composer_id = 100 AND title = 'Les Trois Valses distinguées du précieux dégoûté'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 10990 AND composer_id = 98 AND title = 'Four Transcriptions from "Emerson"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11133 AND composer_id = 100 AND title = 'Sports et divertissements'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11722 AND composer_id = 44 AND title = 'Chants du Rhin'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11738 AND composer_id = 44 AND title = 'Carmen: Abertura'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'dance_march'
WHERE id = 11745 AND composer_id = 84 AND title = '푸시킨 왈츠'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 12067 AND composer_id = 26 AND title = '코티용 E♭장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12203 AND composer_id = 22 AND title = 'L´Aly Rupalich'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'sonata'
WHERE id = 12204 AND composer_id = 22 AND title = '소나타 3번 A장조 Wq. 56/6 (H. 270) 중 "Allegretto"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12275 AND composer_id = 22 AND title = 'La Louise'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'symphony', form_key = 'sinfonia'
WHERE id = 12331 AND composer_id = 22 AND title = '4개의 교향곡 "Hamburger Sinfonien"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 12367 AND composer_id = 22 AND title = '4개의 건반 소품 중 "알레그로 D장조" Wq. 116 No. 56, H. 326'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12412 AND composer_id = 22 AND title = 'Kurze und leichte Clavierstücke: Erste Sammlung Wq. 113'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 12416 AND composer_id = 26 AND title = '12개의 빈 독일 무곡 D. 128'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12425 AND composer_id = 22 AND title = 'L´Herrmann'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12460 AND composer_id = 22 AND title = 'La Gabriel'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12525 AND composer_id = 22 AND title = 'La Bergius'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12565 AND composer_id = 22 AND title = 'La Philippine'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12592 AND composer_id = 22 AND title = 'L''Auguste'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'sonata'
WHERE id = 12612 AND composer_id = 22 AND title = '6개의 소나타 Wq. 63'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12626 AND composer_id = 22 AND title = 'La Sophie'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12635 AND composer_id = 22 AND title = 'La Stahl'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 12716 AND composer_id = 26 AND title = '34개의 감상적인 왈츠'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12733 AND composer_id = 22 AND title = '4개의 건반 소품 중 "알레그로 G장조" Wq. 116 No. 54, H. 328'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12783 AND composer_id = 22 AND title = 'La Buchholz'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12794 AND composer_id = 96 AND title = 'Klavierstück h-Moll'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12849 AND composer_id = 96 AND title = 'Klavierstück F-Dur'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 12852 AND composer_id = 22 AND title = 'Minuetto I & II in D major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12946 AND composer_id = 22 AND title = 'Kurze und leichte Clavierstücke: Zweyte Sammlung Wq. 114'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12991 AND composer_id = 22 AND title = 'La Gleim'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'sonata'
WHERE id = 13041 AND composer_id = 22 AND title = '뷔르템베르크 소나타 Wq. 49'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13068 AND composer_id = 22 AND title = '4개의 건반 소품 중 "알레그로 E♭장조" Wq. 116 No. 55, H. 327'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 13075 AND composer_id = 22 AND title = 'Alla Polacca in A minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13118 AND composer_id = 96 AND title = 'Klavierstück c-Moll'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13198 AND composer_id = 22 AND title = '4개의 건반 소품 중 "알레그로 C장조" Wq. 116 No. 53, H. 327'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13221 AND composer_id = 22 AND title = 'La Caroline'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 13228 AND composer_id = 22 AND title = 'Alla Polacca in G major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 13246 AND composer_id = 22 AND title = 'Alla polacca in C major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13263 AND composer_id = 22 AND title = 'La Prinzette'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13264 AND composer_id = 22 AND title = 'Solfeggio in G major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 13289 AND composer_id = 22 AND title = 'Oden mit Melodien Wq. 199'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'variations'
WHERE id = 13294 AND composer_id = 22 AND title = 'Sammlung verschiedener Clavierstücke mit Veränderungen Wq. 118'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 13301 AND composer_id = 22 AND title = 'Sammlung von 56 geistlichen und weltlichen Oden und Liedern Wq. 202'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 13317 AND composer_id = 22 AND title = 'Aus der Tiefe rufe ich'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13318 AND composer_id = 96 AND title = 'Klavierstück in B Minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13387 AND composer_id = 22 AND title = 'Solfeggio in C major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13472 AND composer_id = 22 AND title = 'Allegro in D major Wq. 116 No. 20'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13519 AND composer_id = 22 AND title = 'Andantino in D minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13542 AND composer_id = 96 AND title = 'Klavierstück f-Moll'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13550 AND composer_id = 22 AND title = 'Solfeggio in A major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 13560 AND composer_id = 26 AND title = '그라츠 갤롭 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13566 AND composer_id = 22 AND title = 'Clavierstück für die rechte oder linke Hand allein'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 13574 AND composer_id = 26 AND title = '2개의 왈츠 D. 980'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13618 AND composer_id = 22 AND title = 'La Xenophon & La Sybille'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13626 AND composer_id = 22 AND title = 'L’Ernestine'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13664 AND composer_id = 22 AND title = 'Allegretto in F major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13665 AND composer_id = 22 AND title = 'Solfeggio in E-flat major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'sonata'
WHERE id = 13685 AND composer_id = 22 AND title = '프로이센 소나타 Wq. 48'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 13702 AND composer_id = 22 AND title = 'Polonoise in E-flat major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 26424 AND composer_id = 14 AND title = '갈리마티아스 무지쿰 D장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 26993 AND composer_id = 15 AND title = '앙글레즈 D장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'serenade'
WHERE id = 27147 AND composer_id = 16 AND title = '스케르찬도 1번 F장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'serenade'
WHERE id = 27148 AND composer_id = 16 AND title = '스케르찬도 2번 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'serenade'
WHERE id = 27149 AND composer_id = 16 AND title = '스케르찬도 3번 D장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'serenade'
WHERE id = 27150 AND composer_id = 16 AND title = '스케르찬도 4번 G장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'serenade'
WHERE id = 27151 AND composer_id = 16 AND title = '스케르찬도 5번 E장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'serenade'
WHERE id = 27152 AND composer_id = 16 AND title = '스케르찬도 6번 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 27373 AND composer_id = 16 AND title = '오페르토리움 <Ens aeternum attende votis>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 27577 AND composer_id = 29 AND title = '<강림절 노래>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'cantata'
WHERE id = 27650 AND composer_id = 29 AND title = '<새해의 노래>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 27666 AND composer_id = 29 AND title = '3개의 자유의 노래'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 27682 AND composer_id = 27 AND title = '카프리치오 F#단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 27790 AND composer_id = 27 AND title = '카프리치오 E장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 28061 AND composer_id = 30 AND title = '2개의 찬가 S. 173a'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 28104 AND composer_id = 30 AND title = '3개의 카프리스 왈츠 S. 214'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 28117 AND composer_id = 30 AND title = '2개의 차르다시 S. 225'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 28129 AND composer_id = 30 AND title = '3개의 헝가리 민족 선율 S. 243'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'piano_concerto'
WHERE id = 28307 AND composer_id = 34 AND title = '안단테와 피날레'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 28590 AND composer_id = 6 AND title = '챈도스 찬가'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'duo_sonata'
WHERE id = 28639 AND composer_id = 6 AND title = '독주 소나타 Op. 1'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29192 AND composer_id = 7 AND title = '라에타투스 숨 RV 607'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29194 AND composer_id = 7 AND title = '라우다 예루살렘'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29323 AND composer_id = 7 AND title = '라에타투스 숨 RV 827'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_other'
WHERE id = 29363 AND composer_id = 10 AND title = '코메디-발레 <La princesse de Navarre>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'dance_march'
WHERE id = 30258 AND composer_id = 42 AND title = '차르다시 <Pesther Czárdás>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 30481 AND composer_id = 42 AND title = '무궁동'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 30713 AND composer_id = 42 AND title = '층계송 <Tu qui regis totum orbem>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'opera'
WHERE id = 30826 AND composer_id = 40 AND title = '코믹 오페라 <농장 하인>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'variations'
WHERE id = 31184 AND composer_id = 39 AND title = '변주 로망스 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'string_ensemble'
WHERE id = 31348 AND composer_id = 45 AND title = '테르체토 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 31516 AND composer_id = 48 AND title = '작은 왈츠'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 31961 AND composer_id = 85 AND title = '치크 지방의 3개의 헝가리 민요'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 31999 AND composer_id = 85 AND title = '3개의 마을 풍경'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32040 AND composer_id = 35 AND title = '<마녀들> 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 32041 AND composer_id = 35 AND title = '"God Save the King" 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32045 AND composer_id = 35 AND title = '<I palpiti> 서주와 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 32046 AND composer_id = 35 AND title = '"바루카바" 주제에 의한 60개의 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32064 AND composer_id = 35 AND title = '폴로네즈와 변주곡 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32066 AND composer_id = 35 AND title = '<모세> 환상곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 32262 AND composer_id = 26 AND title = '오페르토리움 <Tres sunt> A단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 32327 AND composer_id = 26 AND title = '12개의 고귀한 왈츠'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'symphonic_poem'
WHERE id = 32767 AND composer_id = 84 AND title = '축전 시 <30년>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32959 AND composer_id = 92 AND title = 'Dream'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32962 AND composer_id = 92 AND title = 'Metamorphosis'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32963 AND composer_id = 92 AND title = 'Music for Marcel Duchamp'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32968 AND composer_id = 92 AND title = 'Totem Ancestor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32969 AND composer_id = 92 AND title = 'Triple-Paced'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32976 AND composer_id = 100 AND title = '고딕 춤곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'four_hands'
WHERE id = 32977 AND composer_id = 100 AND title = 'En habit de cheval'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32979 AND composer_id = 100 AND title = 'Gnossienne no. 4'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32980 AND composer_id = 100 AND title = 'Gnossienne no. 5'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32981 AND composer_id = 100 AND title = 'Gnossienne no. 6'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32982 AND composer_id = 100 AND title = 'Gnossienne no. 7'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32993 AND composer_id = 100 AND title = 'Première pensée Rose+Croix'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32997 AND composer_id = 100 AND title = 'The Angora Ox'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 33008 AND composer_id = 86 AND title = 'Dream Sequence'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 33020 AND composer_id = 86 AND title = 'Novelette in Fourths'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 33023 AND composer_id = 86 AND title = 'Rialto Ripples'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 33252 AND composer_id = 87 AND title = 'Cool'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 33254 AND composer_id = 87 AND title = 'On the Waterfront'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 33360 AND composer_id = 97 AND title = 'Entflieht auf leichten Kähnen'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'string_quartet'
WHERE id = 33361 AND composer_id = 97 AND title = 'Langsamer Satz'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 33858 AND composer_id = 87 AND title = '금관 음악'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'opera'
WHERE id = 33861 AND composer_id = 91 AND title = 'Antigonae'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 33864 AND composer_id = 94 AND title = '<The Prince of the Pagodas> 전주곡과 춤곡 Op. 57b'
  AND genre IS NULL AND form_key IS NULL;
