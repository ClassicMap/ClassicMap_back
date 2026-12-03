-- 작곡가 화면 '기타'(갈래 없음) 줄이기 2026-12-03: S·A '기타' 652곡 LLM 결과 중 확인표로 보낸 줄(자신감 중간·낮음, 카논 규칙, 11/17 REJECT)을 채운다.
-- 12/3 사용자가 확인표를 직접 보지 않고 추천안대로 확정했다. 제안값을 그대로 쓰고, 11/17 REJECT 7곡은 decisions.json 의 근거로 골랐다(2552 만 '낭독과 음악').
-- 카논 규칙(12/3 사용자 결정): 가사가 있으면 성악, 기악곡이면 실내악. 근거와 생성기: seed_pipeline/curation/piece-genre-llm-2026-12-03/(README.md, genre_llm.py, decisions.json).
-- 갈래·형식이 둘 다 비어 있고 제목이 덤프 때와 같을 때만 바꾼다(이미 있는 값은 그대로, 두 번 넣어도 같다).
-- 작품 287곡. 갈래/형식별: piano/piano_other 35, vocal/vocal_other 35, chamber/chamber_other 31, piano/character 27, orchestral/orchestral_other 23, vocal/song 16, vocal/sacred 15, vocal/choral 11, piano/dance 11, piano/organ 10, concerto/concertante 9, orchestral/incidental 9, screen/soundtrack 6, stage/stage_excerpt 6, chamber/solo 5, chamber/wind_chamber 4, stage/operetta 4, orchestral/orch_suite 4, piano/polonaise 4, orchestral/dance_march 3, vocal/cantata 3, vocal/oratorio_passion 3, stage/stage_other 2, piano/waltz 2, chamber/piano_chamber 2, vocal/mass_requiem 2, vocal/folk 1, vocal/melodrama 1, piano/sonata 1, piano/variations 1, piano/four_hands 1

UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 466 AND composer_id = 92 AND title = '1O1'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 573 AND composer_id = 92 AND title = 'The Unavailable Memory Of'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 608 AND composer_id = 92 AND title = '¢Composed Improvisation'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 635 AND composer_id = 95 AND title = 'Couleurs de la cité céleste, I/46'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 636 AND composer_id = 92 AND title = 'Tossed as It Is Untroubled (Meditation)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 650 AND composer_id = 92 AND title = 'Sonnekus²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 717 AND composer_id = 95 AND title = 'Chant des déportés'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 719 AND composer_id = 95 AND title = 'Chant dans le style de Mozart'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 723 AND composer_id = 95 AND title = 'Fête des belles eaux'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 778 AND composer_id = 95 AND title = 'La Fauvette passerinette'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 836 AND composer_id = 37 AND title = 'Huit scènes de Faust'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 855 AND composer_id = 92 AND title = '108'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 882 AND composer_id = 92 AND title = '34′46.776″'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 896 AND composer_id = 92 AND title = 'One¹⁰'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 901 AND composer_id = 92 AND title = 'Litany for the Whale'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 923 AND composer_id = 92 AND title = 'ASLSP'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 952 AND composer_id = 87 AND title = 'Choruses from ''The Lark'': Gloria'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 963 AND composer_id = 86 AND title = 'Sutton Place'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 964 AND composer_id = 92 AND title = 'Fourteen'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 976 AND composer_id = 92 AND title = 'Music for "Works of Calder"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 993 AND composer_id = 92 AND title = 'Four³'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 996 AND composer_id = 94 AND title = 'Fanfare "The Eagle has two Heads"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 1004 AND composer_id = 94 AND title = 'Voluntary on Tallis'' Lamentations'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1068 AND composer_id = 92 AND title = 'Eighty'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 1075 AND composer_id = 92 AND title = 'Music for "Works of Calder": IV'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1078 AND composer_id = 101 AND title = 'Music to Iu. Chepurin''s Play "Spring Stream"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1086 AND composer_id = 101 AND title = 'Music to V. Shkvarkin''s Play "The Last Day"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 1097 AND composer_id = 92 AND title = 'Four⁵'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 1127 AND composer_id = 94 AND title = 'This Way to the Tomb'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'operetta'
WHERE id = 1139 AND composer_id = 86 AND title = 'East Is West'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 1143 AND composer_id = 94 AND title = 'As It Is, Plenty'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1187 AND composer_id = 92 AND title = 'Ad Lib'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 1194 AND composer_id = 94 AND title = 'A Fanfare for June 30th 1970'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1222 AND composer_id = 92 AND title = 'Waiting'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1236 AND composer_id = 101 AND title = 'Music to A. Paronian''s Play "The Eastern Dentist"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1242 AND composer_id = 101 AND title = 'Music to G. Sundukian''s Play "Khatabala"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1250 AND composer_id = 101 AND title = 'Music to N. Nikitin''s Play "Baku"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1284 AND composer_id = 92 AND title = 'Dance Music for Elfrid Ide'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 1311 AND composer_id = 101 AND title = 'Music to W. Shakespeare''s Tragedy "Macbeth" Op. 84'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1349 AND composer_id = 92 AND title = '103'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1363 AND composer_id = 92 AND title = 'For M.C. and D.T.'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 1369 AND composer_id = 94 AND title = 'Young Apollo'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1377 AND composer_id = 92 AND title = 'Thirteen'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'folk'
WHERE id = 1433 AND composer_id = 87 AND title = 'Simchu Na'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 1491 AND composer_id = 94 AND title = 'Voluntary on Tallis'' Lamentation'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 1513 AND composer_id = 94 AND title = 'Deus in adjutorium meum'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1539 AND composer_id = 92 AND title = 'Mysterious Adventure'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1546 AND composer_id = 92 AND title = 'Sixteen Dances for Soloists and Company of 3'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1581 AND composer_id = 92 AND title = 'Sixty-Eight'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1589 AND composer_id = 92 AND title = 'Fads and Fancies in the Academy'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1594 AND composer_id = 94 AND title = 'Two Portraits'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1622 AND composer_id = 92 AND title = 'Twenty-Six'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_other'
WHERE id = 1647 AND composer_id = 94 AND title = 'The Golden Vanity'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1661 AND composer_id = 92 AND title = 'Duet for Cymbal'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 1678 AND composer_id = 98 AND title = 'The Gong on the Hook and Ladder or Firemen''s Parade on Main Street'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orch_suite'
WHERE id = 1712 AND composer_id = 87 AND title = 'CBS Music'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1763 AND composer_id = 92 AND title = 'Winter Music'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 1827 AND composer_id = 95 AND title = 'La Dame de Shalott'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1840 AND composer_id = 92 AND title = 'Imaginary Landscape no. 3'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 1841 AND composer_id = 92 AND title = 'Three'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 1866 AND composer_id = 92 AND title = 'ear for EAR'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1877 AND composer_id = 92 AND title = 'Five⁴'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 1886 AND composer_id = 92 AND title = '26′1.1499″'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1936 AND composer_id = 92 AND title = 'Five²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 1945 AND composer_id = 87 AND title = 'Choruses from ''The Lark'': Benedictus'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1961 AND composer_id = 92 AND title = 'Crete'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 1966 AND composer_id = 87 AND title = 'The Lark (French Choruses)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 1978 AND composer_id = 92 AND title = 'TV Koln'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 1985 AND composer_id = 92 AND title = 'Imaginary Landscape no. 2'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2004 AND composer_id = 92 AND title = 'Primitive'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'wind_chamber'
WHERE id = 2022 AND composer_id = 92 AND title = 'Eight'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2034 AND composer_id = 92 AND title = 'Twenty-Eight'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2043 AND composer_id = 92 AND title = 'In the Name of the Holocaust'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2048 AND composer_id = 92 AND title = 'Three²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2054 AND composer_id = 92 AND title = 'But what about the noise of crumpling paper which he used to do in order to paint the series of "papiers froisses" or tearing up paper to make "papiers dechires?" Arp was stimulated by water (sea, lake, and flowing waters like rivers), forests'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'operetta'
WHERE id = 2064 AND composer_id = 86 AND title = 'Tip-Toes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 2070 AND composer_id = 86 AND title = 'O Land of Mine, America'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2079 AND composer_id = 92 AND title = 'Ophelia'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2138 AND composer_id = 92 AND title = 'Five⁵'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2146 AND composer_id = 92 AND title = 'Living Room Music'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2147 AND composer_id = 92 AND title = 'And the Earth Shall Bear Again'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 2174 AND composer_id = 37 AND title = 'Feuillets d’album Op. 19'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 2179 AND composer_id = 86 AND title = 'Two Walzes in C'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2223 AND composer_id = 92 AND title = 'Seven'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 2248 AND composer_id = 87 AND title = 'Moby Dyptich'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'waltz'
WHERE id = 2249 AND composer_id = 86 AND title = '2개의 왈츠 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 2282 AND composer_id = 87 AND title = 'Presto barbaro from "On the Waterfront"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 2320 AND composer_id = 92 AND title = 'Music for "Works of Calder": III'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 2331 AND composer_id = 92 AND title = 'Twenty-Nine'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'operetta'
WHERE id = 2382 AND composer_id = 86 AND title = 'George White''s Scandals of 1924'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 2396 AND composer_id = 92 AND title = 'Mirakus²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2412 AND composer_id = 92 AND title = 'Music for Carillon no. 3'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 2434 AND composer_id = 94 AND title = 'The Sycamore Tree'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 2492 AND composer_id = 101 AND title = 'Masquerade'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'melodrama'
WHERE id = 2552 AND composer_id = 94 AND title = 'The Heart of the Matter'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 2588 AND composer_id = 95 AND title = 'Esquisse modale'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2605 AND composer_id = 92 AND title = 'Music for Carillon no. 5'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 2629 AND composer_id = 92 AND title = 'Four²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 2639 AND composer_id = 92 AND title = '62 Mesostics Re Merce Cunningham'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 2659 AND composer_id = 87 AND title = 'Choruses from ''The Lark'': Sanctus'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 2670 AND composer_id = 94 AND title = 'Christ’s Nativity'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2699 AND composer_id = 92 AND title = 'Opening Dance'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 2721 AND composer_id = 87 AND title = 'Choruses from ''The Lark'''
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 2730 AND composer_id = 92 AND title = 'Sixty-two Mesostics re Merce Cunningham'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2758 AND composer_id = 95 AND title = 'Morceau de lecture à vue'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 2808 AND composer_id = 92 AND title = 'Seven²'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'operetta'
WHERE id = 2821 AND composer_id = 86 AND title = 'La La Lucille'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 2822 AND composer_id = 92 AND title = 'Souvenir'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2869 AND composer_id = 92 AND title = 'For Paul Taylor and Anita Dencks'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 2879 AND composer_id = 92 AND title = 'A Chant with Claps'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2901 AND composer_id = 92 AND title = 'A Room'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 2906 AND composer_id = 37 AND title = 'Hymne pour l''élévation'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2950 AND composer_id = 92 AND title = '31′57.9864″'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 2994 AND composer_id = 92 AND title = 'Spontaneous Earth'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 7757 AND composer_id = 100 AND title = 'Embarquement pour Cythère'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orch_suite'
WHERE id = 7759 AND composer_id = 98 AND title = 'Set No. 2'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 7976 AND composer_id = 98 AND title = 'Turn Ye, Turn Ye'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 7985 AND composer_id = 98 AND title = 'Chromâtimelôdtune'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 8158 AND composer_id = 98 AND title = 'Postlude in F'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orch_suite'
WHERE id = 8169 AND composer_id = 98 AND title = 'Set no. 5, S. 14 "The Other Side of Pioneering, or Side Lights on American Enterprise"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 8205 AND composer_id = 98 AND title = 'Two Slants (Christian and Pagan) S. 380'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orch_suite'
WHERE id = 8248 AND composer_id = 98 AND title = 'Set no. 6, S. 15 "From the Side Hill"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 8454 AND composer_id = 100 AND title = 'Réflexions nocturnes nos. 1 & 2'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'dance_march'
WHERE id = 8505 AND composer_id = 98 AND title = 'Holiday Quickstep'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 8637 AND composer_id = 100 AND title = 'Where Silence Has Lease: First Gymnopédie (M53A)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'dance_march'
WHERE id = 8713 AND composer_id = 98 AND title = '4개의 래그타임 춤곡 S. 43'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8885 AND composer_id = 100 AND title = 'Air du Grand Prieur'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 8917 AND composer_id = 100 AND title = 'San Bernardo'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 9126 AND composer_id = 98 AND title = 'Set no. 7'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 9182 AND composer_id = 98 AND title = 'Adeste fidelis'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9298 AND composer_id = 100 AND title = 'Prière'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 9321 AND composer_id = 97 AND title = '5 Canons'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'cantata'
WHERE id = 9406 AND composer_id = 91 AND title = 'Trionfi'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9489 AND composer_id = 100 AND title = 'Esquisses bitonales'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9499 AND composer_id = 100 AND title = 'Les pantins dansent'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 9516 AND composer_id = 100 AND title = 'Nostalgie'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 9567 AND composer_id = 98 AND title = 'Runaway Horse on Main Street'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 9801 AND composer_id = 98 AND title = 'Three Outdoor Scenes'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 9806 AND composer_id = 98 AND title = 'Lord God, The Sea Is Mighty'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'sonata'
WHERE id = 10034 AND composer_id = 100 AND title = '작은 소나타'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'piano_chamber'
WHERE id = 10113 AND composer_id = 98 AND title = 'Largo Risoluto No. 2'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 10126 AND composer_id = 98 AND title = 'From the Steeples and the Mountains'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 10153 AND composer_id = 91 AND title = 'Concento di voci'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 10233 AND composer_id = 98 AND title = 'All-Forgiving, Look On Me'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 10560 AND composer_id = 98 AND title = 'Tone Roads S. 49'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'incidental'
WHERE id = 10576 AND composer_id = 100 AND title = 'Cinq Grimaces (pour “Le Songe d’une Nuit d’Été”)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10594 AND composer_id = 100 AND title = 'Soupirs fanés'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10652 AND composer_id = 100 AND title = 'Le Vizir autrichien'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 10744 AND composer_id = 98 AND title = 'Yale-Princeton Football Game'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'piano_chamber'
WHERE id = 10932 AND composer_id = 98 AND title = 'Largo Risoluto No. 1'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10967 AND composer_id = 100 AND title = 'Rêverie d’un plat'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 10968 AND composer_id = 98 AND title = 'Set of Five Take-Offs'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 11135 AND composer_id = 98 AND title = 'Set No. 3'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 11276 AND composer_id = 98 AND title = 'Set No. 1'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11412 AND composer_id = 44 AND title = 'The Quintette Plays Carmen'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11417 AND composer_id = 44 AND title = 'Trois Esquisses musicales'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 11488 AND composer_id = 44 AND title = 'Chœur d’étudiants, WD 111'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11491 AND composer_id = 44 AND title = 'Marine'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11587 AND composer_id = 44 AND title = 'Carmen: Malaguena'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11634 AND composer_id = 44 AND title = '탱고 <Perlenfischer-Tango>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11637 AND composer_id = 44 AND title = 'Toreador'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11706 AND composer_id = 44 AND title = 'Thème brillant'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11713 AND composer_id = 44 AND title = 'Spanish Kick ("Carmen Habanera")'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11721 AND composer_id = 44 AND title = '가사 없는 로망스 GB 133'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11824 AND composer_id = 44 AND title = '오리지널 카프리스 1번 C#단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11833 AND composer_id = 44 AND title = 'Méditation religieuse'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11850 AND composer_id = 44 AND title = '가사 없는 로망스 GB 129'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 11921 AND composer_id = 44 AND title = 'Casilda'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11956 AND composer_id = 44 AND title = '오리지널 카프리스 2번 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_excerpt'
WHERE id = 11957 AND composer_id = 44 AND title = 'Spanish Gypsy Dance (from “Carmen”)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 11962 AND composer_id = 44 AND title = 'Chasse fantastique, WD 51'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 12144 AND composer_id = 22 AND title = 'Allegro in D major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 12290 AND composer_id = 22 AND title = 'Allegro in F major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 12324 AND composer_id = 22 AND title = 'Alla Polacca in D major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 12351 AND composer_id = 22 AND title = 'Minuetto I & II in D major Wq. 112 No. 9'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 12393 AND composer_id = 22 AND title = 'Solfeggio in G major Wq. 112 No. 4'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 12405 AND composer_id = 22 AND title = 'Minuetto I & II in A major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 12451 AND composer_id = 22 AND title = 'Alla Polacca in G minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 12453 AND composer_id = 22 AND title = 'Alla polacca in D major Wq 116 No. 6'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'polonaise'
WHERE id = 12548 AND composer_id = 22 AND title = 'Polonoise in G minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'variations'
WHERE id = 12585 AND composer_id = 22 AND title = 'Les Folies d''Espagne'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 12677 AND composer_id = 22 AND title = 'Allegro in C major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 12717 AND composer_id = 22 AND title = 'Adagio in D minor'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 12871 AND composer_id = 22 AND title = 'Einleitung zum Credo'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 13346 AND composer_id = 22 AND title = 'Allegretto in D major'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'four_hands'
WHERE id = 13451 AND composer_id = 22 AND title = '4 Kleine Duetten Wq. 115'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 13460 AND composer_id = 22 AND title = '변주가 있는 아리오소 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'cantata'
WHERE id = 13578 AND composer_id = 22 AND title = 'Der Trommeln Schlag, der Pfeifen Spiel'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 13581 AND composer_id = 22 AND title = '"Wer ist so würdig als du"'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 13654 AND composer_id = 96 AND title = 'Alban Berg an das Frankfurter Opernhaus'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 14562 AND composer_id = 4 AND title = '이중 카논 G장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 15262 AND composer_id = 4 AND title = '2성 무한 카논 D장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 15399 AND composer_id = 4 AND title = '6성 3중 카논 G장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'oratorio_passion'
WHERE id = 26537 AND composer_id = 14 AND title = '종교극 <첫째 계명의 의무>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 26652 AND composer_id = 14 AND title = '네 악기를 위한 카논 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26653 AND composer_id = 14 AND title = '4개의 수수께끼 카논 K. 89a II'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26895 AND composer_id = 15 AND title = '음악적 농담 <Lob auf den Dicken>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26896 AND composer_id = 15 AND title = '음악적 농담 <Graf, Graf, liebster Graf>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26947 AND composer_id = 15 AND title = '카논 WoO 160'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26954 AND composer_id = 15 AND title = '수수께끼 카논 WoO 168'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26967 AND composer_id = 15 AND title = '카논 WoO 181'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26985 AND composer_id = 15 AND title = '음악적 농담 <Ich bin der Herr von zu>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26987 AND composer_id = 15 AND title = '음악적 농담 <Ich bin bereit! Amen>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26988 AND composer_id = 15 AND title = '수수께끼 카논 <Das Schöne zu dem Guten>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 26989 AND composer_id = 15 AND title = '음악적 인사 WoO 205'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 27006 AND composer_id = 15 AND title = '카논 A♭장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 27011 AND composer_id = 15 AND title = '음악적 농담 <Esel aller Esel>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 27012 AND composer_id = 15 AND title = '음악적 농담 <Ah, Tobias>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 27013 AND composer_id = 15 AND title = '음악적 농담 <Tobias>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 27015 AND composer_id = 15 AND title = '수수께끼 카논 <Languisco e moro>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 27016 AND composer_id = 15 AND title = '카논 G장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 27387 AND composer_id = 16 AND title = '칸틸레나 <Jesu Redemptor>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 27448 AND composer_id = 16 AND title = '카논집 <Die heiligen zehn Gebote>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 27495 AND composer_id = 16 AND title = '카논 G장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 28105 AND composer_id = 30 AND title = '<펠레나르본 부인의 회전목마>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 28634 AND composer_id = 6 AND title = '혼파이프 아리아 C단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'dance_march'
WHERE id = 28635 AND composer_id = 6 AND title = '혼파이프 D장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'mass_requiem'
WHERE id = 29536 AND composer_id = 23 AND title = '크레도 C장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29537 AND composer_id = 23 AND title = '<Invitatorium> F장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'mass_requiem'
WHERE id = 29540 AND composer_id = 23 AND title = '<Dies irae> C단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29555 AND composer_id = 23 AND title = '<Lectio del officio per gli morti> 1번'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29556 AND composer_id = 23 AND title = '<Lectio del officio per gli morti> 2번'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29557 AND composer_id = 23 AND title = '<Lectio del officio per gli morti> 3번'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29561 AND composer_id = 23 AND title = '<Let the solemn organs blow> D장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'stage', form_key = 'stage_other'
WHERE id = 29574 AND composer_id = 23 AND title = '세레나타 <Endimione>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'cantata'
WHERE id = 29584 AND composer_id = 23 AND title = '송가 <Happy Morn, auspicious rise>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29587 AND composer_id = 23 AND title = '칸초네타 <Io lo so, che il bel sembiante>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29588 AND composer_id = 23 AND title = '칸초네타 <Trova un sol, mia bella Clori>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29589 AND composer_id = 23 AND title = '칸초네타 <Che ciascun per te sospiri>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29590 AND composer_id = 23 AND title = '칸초네타 <Chi mai di questo core>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29591 AND composer_id = 23 AND title = '칸초네타 <Ascoltami, o Clori>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29592 AND composer_id = 23 AND title = '칸초네타 <Lascia ch''io possa, o Nice>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29593 AND composer_id = 23 AND title = '칸초네타 <Parlami pur sincera>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 29594 AND composer_id = 23 AND title = '칸초네타 <Eccomi alfin disciolto>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29686 AND composer_id = 36 AND title = '쿠오니암'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 29688 AND composer_id = 36 AND title = '기도 <Deh tu pietoso cielo>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'sacred'
WHERE id = 29694 AND composer_id = 36 AND title = '라우스 데오'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 29762 AND composer_id = 38 AND title = '5개의 새 프랑스 콩트르당스'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 29763 AND composer_id = 38 AND title = '4개의 새 콩트르당스'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 29764 AND composer_id = 38 AND title = '코티용 B♭장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 29786 AND composer_id = 38 AND title = '갈로파드 E♭장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 29787 AND composer_id = 38 AND title = '<수녀원 기숙생> 5개의 새 콩트르당스'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 29799 AND composer_id = 38 AND title = '안달루시아 춤 <라스 모야레스> G장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 29800 AND composer_id = 38 AND title = '레지에라멘테 E장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 30272 AND composer_id = 42 AND title = '포푸리 <Slaven-Potpourri>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 30467 AND composer_id = 42 AND title = '로망스 1번'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 30479 AND composer_id = 42 AND title = '로망스 2번 G단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 30685 AND composer_id = 42 AND title = '전주곡 <Hochzeits-Präludium>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 30718 AND composer_id = 42 AND title = '포푸리 <Hommage au public russe>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 30724 AND composer_id = 42 AND title = '목가 <Auf der Alm>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'oratorio_passion'
WHERE id = 30776 AND composer_id = 40 AND title = '성서 장면 <리브가>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 30827 AND composer_id = 40 AND title = '그랑 쾨르 (1846)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 30831 AND composer_id = 40 AND title = '작은 봉헌송 (1877)'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'organ'
WHERE id = 30833 AND composer_id = 40 AND title = '안단테와 기도'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 30848 AND composer_id = 41 AND title = '축전가 <St. Jodok spross aus edlem Stamm>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'choral'
WHERE id = 31414 AND composer_id = 46 AND title = '<하느님의 사람 알렉세이에 관한 시>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 31914 AND composer_id = 81 AND title = '작은 카논'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'orchestral', form_key = 'orchestral_other'
WHERE id = 31939 AND composer_id = 81 AND title = '러시아 민요에 의한 카논'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 31944 AND composer_id = 85 AND title = '<도나우강의 흐름>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32042 AND composer_id = 35 AND title = '<베네치아의 사육제> 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32044 AND composer_id = 35 AND title = '"Non più mesta" 주제에 의한 서주와 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 32047 AND composer_id = 35 AND title = '<카르마뇰라> 변주곡 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32079 AND composer_id = 35 AND title = '"Pria ch''io l''impegno" 변주 소나타 E장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32085 AND composer_id = 35 AND title = '<바르샤바 소나타>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'concerto', form_key = 'concertante'
WHERE id = 32095 AND composer_id = 35 AND title = '<전원 발레> 변주곡'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 32101 AND composer_id = 35 AND title = '<애국 찬가> 변주곡 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'solo'
WHERE id = 32102 AND composer_id = 35 AND title = '주제와 변주 A장조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 32247 AND composer_id = 4 AND title = '4성 무한 카논 A단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'chamber', form_key = 'chamber_other'
WHERE id = 32248 AND composer_id = 4 AND title = '4성 카논 A단조'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32353 AND composer_id = 33 AND title = '나폴리 칸초네타 <So bello non>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'vocal_other'
WHERE id = 32354 AND composer_id = 33 AND title = '아포리즘 <Doch was hör ich?>'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32723 AND composer_id = 83 AND title = '위대한 날이 왔다'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32724 AND composer_id = 83 AND title = '인민위원에게 바치는 맹세'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32727 AND composer_id = 83 AND title = '조국을 위한 건배'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32728 AND composer_id = 83 AND title = '흑해'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32729 AND composer_id = 83 AND title = '우리 조국 러시아는 폭풍 속에서 강해졌다'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32737 AND composer_id = 83 AND title = '10월의 새벽'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32961 AND composer_id = 92 AND title = 'In a Landscape'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32964 AND composer_id = 92 AND title = 'One'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'piano_other'
WHERE id = 32966 AND composer_id = 92 AND title = 'Soliloquy'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32973 AND composer_id = 100 AND title = 'Caresse'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'screen', form_key = 'soundtrack'
WHERE id = 32975 AND composer_id = 100 AND title = 'Cinéma'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'character'
WHERE id = 32984 AND composer_id = 100 AND title = 'Jack-in-the-Box'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 32996 AND composer_id = 100 AND title = 'Tendrement'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'piano', form_key = 'dance'
WHERE id = 33030 AND composer_id = 86 AND title = '탱고'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'song'
WHERE id = 33366 AND composer_id = 95 AND title = 'Vocalise'
  AND genre IS NULL AND form_key IS NULL;
UPDATE pieces SET genre = 'vocal', form_key = 'oratorio_passion'
WHERE id = 33852 AND composer_id = 37 AND title = '극적 전설 <파우스트의 겁벌>'
  AND genre IS NULL AND form_key IS NULL;
