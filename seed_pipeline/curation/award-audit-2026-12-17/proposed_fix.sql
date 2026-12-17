-- 제안 초안: 운영 DB 에 적용하지 말 것. migrations/ 에 넣지 않음.
-- 수상 기록 감사(2026-12-17) 결과로 고칠 값. 근거는 같은 폴더 audit.jsonl·REPORT.md.
-- 운영자가 검토해 채택한 문장만 새 번호 migration
--   (예: migrations/202612170001_fix_artist_awards_audit.sql)으로 옮긴다.
-- 모든 문장은 내보낸 때(awards.jsonl, 2026-12-17)의 값과 지금 값이 같을 때만 걸린다
--   (<=> 는 NULL 도 비교).
-- 적용 뒤 각 문장의 영향 행 수가 1 인지 확인할 것.
--   0 이면 그새 값이 바뀐 것이라 다시 감사한다.
-- award_name 을 고치는 줄은 award_name_en 도 같이 고친다
--   (202611090004 는 한국어 원문 해시가 같을 때만 넣으므로 다시 돌려도 덮지 않음).

-- 1. 같은 연주자의 같은 수상이 두 번 들어간 줄 지우기 (15줄)

-- id 129 Leonidas Kavakos | 1985 시벨리우스 국제 바이올린 콩쿠르 | Violin | 1st Prize / Winner
--   같은 연주자(264)의 줄 78 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1369751734 「[Laureates] |- |1985 |{{flagicon|USSR|1955}} Ilya Kaler {{flagicon|GRE}} Leonidas Kavakos |Not awarded |{{flagicon|HUN}} Vilmos Szabadi」
--   남길 줄: id 78 (1985 시벨리우스 국제 바이올린 콩쿠르)
DELETE FROM artist_awards WHERE id = 129 AND artist_id <=> 264 AND year <=> '1985' AND award_name <=> '시벨리우스 국제 바이올린 콩쿠르';

-- id 130 Leonidas Kavakos | 1988 파가니니 국제 바이올린 콩쿠르 | Violin | 1st Prize / Winner
--   같은 연주자(264)의 줄 79 와 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388343976 「[XXXV Edition - 1988] * 1st Prize: Leonidas Kavakos (Greece)」
--   남길 줄: id 79 (1988 파가니니 국제 바이올린 콩쿠르)
DELETE FROM artist_awards WHERE id = 130 AND artist_id <=> 264 AND year <=> '1988' AND award_name <=> '파가니니 국제 바이올린 콩쿠르';

-- id 135 Itzhak Perlman | 1964 레번트릿 국제 콩쿠르 | Violin | 1st Prize / Winner
--   같은 연주자(267)의 줄 80 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1291787290 「[Award winners] * 1964: Itzhak Perlman, violin」
--   남길 줄: id 80 (1964 레번트릿 국제 콩쿠르)
DELETE FROM artist_awards WHERE id = 135 AND artist_id <=> 267 AND year <=> '1964' AND award_name <=> '레번트릿 국제 콩쿠르';

-- id 159 Antonio Pappano | 2012 대영 제국 기사단 (KBE) | Knight Commander | Recipient
--   같은 연주자(286)의 줄 83 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1376809409 「ty of Musicians' Distinguished Musician Award. He was awarded the Gold Medal of the Royal Philharmonic Society in 2015. Pappano was knighted in the 2012 New Yea」
--   남길 줄: id 83 (2012 대영 제국 기사단 (KBE))
DELETE FROM artist_awards WHERE id = 159 AND artist_id <=> 286 AND year <=> '2012' AND award_name <=> '대영 제국 기사단 (KBE)';

-- id 166 Valery Gergiev | 2005 러시아 인민 예술가 | 최고 예술가 명예 | Recipient
--   같은 연주자(289)의 줄 84 와 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391972889 「ladimir Category:Heroes of Labour of the Russian Federation Category:Honoured Workers of the Arts Industry of the RSFSR Category:People's Artists of Russia Cate」
--   남길 줄: id 84 (2005 러시아 인민 예술가)
DELETE FROM artist_awards WHERE id = 166 AND artist_id <=> 289 AND year <=> '2005' AND award_name <=> '러시아 인민 예술가';

-- id 174 Diana Damrau | 2008 바이에른 궁정 가수 | Kammersängerin | Appointed
--   같은 연주자(294)의 줄 85 와 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390274361 「ich Tz * 2006: "Bavarian of the Year", named by the Bayerischer Rundfunk * 2007: Kulturpreis Bayern of E.ON Bayern AG * 2007: Bavarian Kammersängerin * 2008: "S」
--   남길 줄: id 85 (2008 바이에른 궁정 가수)
DELETE FROM artist_awards WHERE id = 174 AND artist_id <=> 294 AND year <=> '2008' AND award_name <=> '바이에른 궁정 가수';

-- id 175 Renée Fleming | 2013 그래미상 | 최우수 클래식 보컬 솔로 | Winner
--   같은 연주자(295)의 줄 86 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390919824 「[Recipients] |- ! scope="row" style="text-align:center;"| 2013 | Renee Fleming | Poèmes |」
--   남길 줄: id 86 (2013 그래미상)
DELETE FROM artist_awards WHERE id = 175 AND artist_id <=> 295 AND year <=> '2013' AND award_name <=> '그래미상';

-- id 182 Jonas Kaufmann | 2013 오페르베트만 (Kammersänger) | 궁정 가수 | Appointed
--   같은 연주자(300)의 줄 87 과 같은 내용. 상 이름 「오페르베트만」은 뜻 없는 표기.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388042389 「ine Readers Award * 2013 International Opera Awards: The Male Singer of the Year Award * 2013 Die Goldene Deutschland * 2013 Bayerischer Kammersänger – awarded 」
--   남길 줄: id 87 (2013 궁정가수 (Kammersänger))
DELETE FROM artist_awards WHERE id = 182 AND artist_id <=> 300 AND year <=> '2013' AND award_name <=> '오페르베트만 (Kammersänger)';

-- id 185 Juan Diego Flórez | 2007 페루 최고 영예 훈장 | Grand Cross of the Order of the Sun | Recipient
--   같은 연주자(301)의 줄 88 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1385985166 「ego Flórez Salom, January 13, 1973) is a Peruvian operatic tenor, particularly known for his roles in bel canto operas. On June 4, 2007, he received his country」
--   남길 줄: id 88 (2007 페루 최고 영예 훈장)
DELETE FROM artist_awards WHERE id = 185 AND artist_id <=> 301 AND year <=> '2007' AND award_name <=> '페루 최고 영예 훈장';

-- id 187 Emmanuel Pahud | 1992 제네바 국제 음악 콩쿠르 | Flute | 1st Prize / Winner
--   같은 연주자(305)의 줄 89 와 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1379537660 「[1st prize winners] *1992 Flute Emmanuel Pahud {{flag|Switzerland}}」
--   남길 줄: id 89 (1992 제네바 국제 음악 콩쿠르)
DELETE FROM artist_awards WHERE id = 187 AND artist_id <=> 305 AND year <=> '1992' AND award_name <=> '제네바 국제 음악 콩쿠르';

-- id 192 Sabine Meyer | 1990 에코 클래식 어워드 | Instrumentalist of the Year | Winner
--   같은 연주자(309)의 줄 90 과 같은 내용(영어 부문명만 다름). 줄 90 을 고치고 이 줄은 지움.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272664264 「[Instrumentalist/Instrumentalistin des Jahres] ** {{DEU|#}} Sabine Meyer (Klarinette)」
--   남길 줄: id 90 (1990 에코 클래식 어워드)
DELETE FROM artist_awards WHERE id = 192 AND artist_id <=> 309 AND year <=> '1990' AND award_name <=> '에코 클래식 어워드';

-- id 193 Vadym Kholodenko | 2013 반 클라이번 국제 피아노 콩쿠르 | Piano | Gold Medal / Winner
--   같은 연주자(310)의 줄 91 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1384624176 「[Medalists] |- |2013 |{{Flag medalist|Vadym Kholodenko|UKR}} |{{Flag medalist|Beatrice Rana|ITA}} |{{Flag medalist|Sean Chen|USA}}」
--   남길 줄: id 91 (2013 반 클라이번 국제 피아노 콩쿠르)
DELETE FROM artist_awards WHERE id = 193 AND artist_id <=> 310 AND year <=> '2013' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르';

-- id 194 Beatrice Rana | 2013 반 클라이번 국제 피아노 콩쿠르 | Piano | Silver Medal / 2nd Prize
--   같은 연주자(311)의 줄 92 와 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1384624176 「[Medalists] |- |2013 |{{Flag medalist|Vadym Kholodenko|UKR}} |{{Flag medalist|Beatrice Rana|ITA}} |{{Flag medalist|Sean Chen|USA}}」
--   남길 줄: id 92 (2013 반 클라이번 국제 피아노 콩쿠르)
DELETE FROM artist_awards WHERE id = 194 AND artist_id <=> 311 AND year <=> '2013' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르';

-- id 195 Beatrice Rana | 2011 몬트리올 국제 음악 콩쿠르 | Piano | 1st Prize / Winner
--   같은 연주자(311)의 줄 93 과 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390917770 「22}} | birth_place = Copertino, Italy | death_date = | death_place = | other_names = | occupation = Musician | awards = First Prize at Montreal International Pi」
--   남길 줄: id 93 (2011 몬트리올 국제 음악 콩쿠르)
DELETE FROM artist_awards WHERE id = 195 AND artist_id <=> 311 AND year <=> '2011' AND award_name <=> '몬트리올 국제 음악 콩쿠르';

-- id 196 Haochen Zhang | 2009 반 클라이번 국제 피아노 콩쿠르 | Piano | Gold Medal / 1st Prize (공동)
--   같은 연주자(312)의 줄 94 와 같은 내용.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1384624176 「[Medalists] |- |2009 |{{Flag medalist|Nobuyuki Tsujii|JPN}}{{break}}{{Flag medalist|Haochen Zhang|CHN}} |{{Flag medalist|Yeol Eum Son|KOR|variant=1997}} |Not Aw」
--   남길 줄: id 94 (2009 반 클라이번 국제 피아노 콩쿠르)
DELETE FROM artist_awards WHERE id = 196 AND artist_id <=> 312 AND year <=> '2009' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르';

-- 2. 공식 목록·연주자 문서가 반대 근거인 줄 지우기 (20줄)

-- id 56 Anne-Sophie Mutter | 2002 그래미상 | 최우수 실내악 퍼포먼스 | Winner
--   2002 실내악 수상은 앤젤레스 현악 사중주단(·크레머라타 발티카). 무터의 실내악 수상은 2000 하나뿐(줄 55 를 그것으로 고침). 슈만 실내악 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391067180 「[Recipients] |- ! scope="row" align="center"|2002 | The Angeles String Quartet | Haydn: The Complete String Quartets |」
DELETE FROM artist_awards WHERE id = 56 AND artist_id <=> 211 AND year <=> '2002' AND award_name <=> '그래미상';

-- id 105 Piotr Anderszewski | 1990 리즈 국제 피아노 콩쿠르 | Piano | 4th Prize (기권)
--   1990 리즈 입상자 6명(피사로, 포그트, 르 사주, 소콜라이, 백혜선, 젤토노크)에 없음. 연주자 문서상 준결선에서 스스로 내려와 상을 받지 않음. 화제가 된 일화지 수상이 아님.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1382280533 「play only Chopin for four rounds"), Anderszewski first came to public attention at the Leeds Piano Competition in 1990, when he walked off stage in the semi-fin」
DELETE FROM artist_awards WHERE id = 105 AND artist_id <=> 251 AND year <=> '1990' AND award_name <=> '리즈 국제 피아노 콩쿠르';

-- id 119 Kit Armstrong | 2008 길모어 영 아티스트 상 | Piano | Recipient
--   2008 길모어 영 아티스트는 애덤 골카·레이철 나오미 구도. 역대 영 아티스트 목록에 킷 암스트롱 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1374375273 「[Gilmore Young Artist Award] |- | 2008 || Adam Golka || Rachel Naomi Kudo」
DELETE FROM artist_awards WHERE id = 119 AND artist_id <=> 258 AND year <=> '2008' AND award_name <=> '길모어 영 아티스트 상';

-- id 143 Daniel Hope | 2015 브리트 어워드 | 올해의 클래식 앨범 | Nominee
--   브리트 어워드 클래식 부문은 1982~1993 에만 있었고, 클래식 브리트도 2014~2017 엔 열리지 않아 2015 후보는 있을 수 없음. 연주자 문서에도 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390612421 「[Defunct] * Classical Recording (1982–1993)」
DELETE FROM artist_awards WHERE id = 143 AND artist_id <=> 270 AND year <=> '2015' AND award_name <=> '브리트 어워드';

-- id 158 Christian Thielemann | 2015 그람모폰 명예의 전당 | Hall of Fame | Inductee
--   그라모폰 명예의 전당 입회자 명단(첫 50명·이후 입회자)에 틸레만 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1329404899 「[Conductors] Riccardo Muti」
DELETE FROM artist_awards WHERE id = 158 AND artist_id <=> 285 AND year <=> '2015' AND award_name <=> '그람모폰 명예의 전당';

-- id 168 Riccardo Chailly | 2013 로열 필하모닉 협회 상 | Conductor | Winner
--   2013 RPS 지휘자 상은 카라비츠. 역대 지휘자 상 목록에 샤이 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386197045 「[Conductor] * 2013 Kirill Karabits」
DELETE FROM artist_awards WHERE id = 168 AND artist_id <=> 290 AND year <=> '2013' AND award_name <=> '로열 필하모닉 협회 상';

-- id 173 Diana Damrau | 2007 올리비에 상 | 오페라 부문 최우수 공로상 | Winner
--   2007 올리비에 오페라 부문 수상자는 어맨다 루크로프트. 역대 수상·후보 목록에 담라우 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386196802 「[2000s] |- style="background:#B0C4DE" | Amanda Roocroft | Jenůfa (title role, London Coliseum)」
DELETE FROM artist_awards WHERE id = 173 AND artist_id <=> 294 AND year <=> '2007' AND award_name <=> '올리비에 상';

-- id 205 Vienna Philharmonic Orchestra | 2018 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   2018 오케스트라 부문 수상·후보 명단(호넥, 랑그레, 슬래트킨, 틸슨 토머스, 벤스케)에 빈 필 없음. 「다수 노미네이트 및 수상」 근거 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2018 | Manfred Honeck conducting the Pittsburgh Symphony Orchestra | "Shostakovich: Symphony No. 5; Barber: Adagio" |」
DELETE FROM artist_awards WHERE id = 205 AND artist_id <=> 319 AND year <=> '2018' AND award_name <=> '그래미상';

-- id 209 Royal Concertgebouw Orchestra | 2010 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2010 수상자는 레바인/보스턴. 콘세르트헤바우는 오케스트라 부문 후보(1999·2011·2017)만 있고 수상 없음. 하이팅크 말러 9번 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2010 | James Levine conducting the Boston Symphony Orchestra, Tanglewood Festival Chorus | "Ravel: Daphnis et Chloé" |」
DELETE FROM artist_awards WHERE id = 209 AND artist_id <=> 321 AND year <=> '2010' AND award_name <=> '그래미상';

-- id 216 Dresden Staatskapelle | 1998 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   1998 오케스트라 부문 후보 명단에 드레스덴 슈타츠카펠레 없음. 오케스트라 부문 수상·후보 기록 자체가 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「* Christopher Lyndon-Gee conducting the Arnhem Philadelphia Orchestra – Markevitch: Complete Orchestral Music, Vol. 1 (Le Nouvel Age; Sinfonietta In F; Cinema O」
DELETE FROM artist_awards WHERE id = 216 AND artist_id <=> 326 AND year <=> '1998' AND award_name <=> '그래미상';

-- id 220 Munich Philharmonic | 2023 오푸스 클래식 어워드 | 오케스트라/앙상블 | Winner
--   2023 올해의 앙상블/오케스트라는 빈 필·작센 관악 필하모니. 뮌헨 필 수상 기록 없음.
--   근거: https://de.wikipedia.org/w/index.php?oldid=271905018 「[Ensemble/Orchester des Jahres] |- |rowspan="2"|2023 |{{AUT|#}} Wiener Philharmoniker |Bruckner: Symphony No. 9 in D Minor, WAB 109 |Sony Classical |Ensemble/Or」
DELETE FROM artist_awards WHERE id = 220 AND artist_id <=> 340 AND year <=> '2023' AND award_name <=> '오푸스 클래식 어워드';

-- id 221 NDR Elbphilharmonie Orchestra | 2018 그라모폰 어워드 | 오케스트라 부문 | Winner
--   2018 오케스트라 부문 수상은 로트/레 시에클. NDR 엘프필하모니 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Orchestral: François-Xavier Roth conducting the Les Siècles, Ensemble Aedes – Ravel: Daphnis et Chloé」
DELETE FROM artist_awards WHERE id = 221 AND artist_id <=> 342 AND year <=> '2018' AND award_name <=> '그라모폰 어워드';

-- id 228 Montreal Symphony Orchestra | 1991 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   1991 오케스트라 부문 후보 명단에 몬트리올 없음(후보는 1988·1990). 몬트리올 수상은 1996 클래식 앨범(트로이 사람들)·2000 협연(아르헤리치).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「* Gerard Schwarz conducting the Seattle Symphony Orchestra – Hanson: Symphonies Nos. 3 & 6」
DELETE FROM artist_awards WHERE id = 228 AND artist_id <=> 364 AND year <=> '1991' AND award_name <=> '그래미상';

-- id 271 Michael Fabiano | 2009 도밍고 오페랄리아 국제 성악 콩쿠르 | Voice | 1st Prize / Winner
--   오페랄리아 역대 수상자 목록 어디에도 파비아노 없음(2009 1위는 노비코바·쿠드랴).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1389715674 「[List of winners] |- | rowspan="17" |2009, Pécs/Budapest | rowspan="2" |1st Prize |Julia Novikova |soprano |Russia」
DELETE FROM artist_awards WHERE id = 271 AND artist_id <=> 303 AND year <=> '2009' AND award_name <=> '도밍고 오페랄리아 국제 성악 콩쿠르';

-- id 279 Philharmonia Orchestra | 1991 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   1991 수상은 번스타인/시카고. 필하모니아는 오케스트라 부문 후보만 있고 수상 없음. 줄리니 브루크너 8번 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |1991 | Leonard Bernstein conducting the Chicago Symphony Orchestra | "Shostakovich: Symphonies No. 1 & 7" |」
DELETE FROM artist_awards WHERE id = 279 AND artist_id <=> 338 AND year <=> '1991' AND award_name <=> '그래미상';

-- id 281 WDR Symphony Orchestra | 2017 에코 클래식 어워드 | 올해의 오케스트라 | Winner
--   2017 올해의 앙상블/오케스트라는 보스턴 심포니·RIAS 실내합창단·빈 피아노 트리오. WDR 교향악단 수상 없음.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272664264 「[Ensemble/Orchester des Jahres] ** {{USA|#}} Boston Symphony Orchestra」
DELETE FROM artist_awards WHERE id = 281 AND artist_id <=> 341 AND year <=> '2017' AND award_name <=> '에코 클래식 어워드';

-- id 284 Mariinsky Theatre Orchestra | 2017 그래미상 | 최우수 오페라 레코딩 | Winner
--   2017 오페라 수상은 콘론. 마린스키(키로프)는 오페라 부문 후보(1994~2001)만 있고 수상 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391645397 「[Recipients] |- ! scope="row" style="text-align:center;"| 2017 | James Conlon (conductor); Joshua Guerrero, Christopher Maltman, Lucas Meachem, Patricia Racette」
DELETE FROM artist_awards WHERE id = 284 AND artist_id <=> 346 AND year <=> '2017' AND award_name <=> '그래미상';

-- id 285 Accademia Nazionale di Santa Cecilia | 2010 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   2010 오케스트라 부문 후보 명단에 산타 체칠리아 없음. 오케스트라 부문 후보 기록 자체가 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「* Antoni Wit conducting the Warsaw Philharmonic Orchestra – Szymanowski: Symphonies Nos. 1 & 4}}」
DELETE FROM artist_awards WHERE id = 285 AND artist_id <=> 347 AND year <=> '2010' AND award_name <=> '그래미상';

-- id 286 Oslo Philharmonic | 1992 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   1992 오케스트라 부문 후보 명단에 오슬로 필 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「* Rafael Kubelik conducting the Czech Philharmonic – Smetana: Ma Vlast}}」
DELETE FROM artist_awards WHERE id = 286 AND artist_id <=> 349 AND year <=> '1992' AND award_name <=> '그래미상';

-- id 300 Sergei Tarasov | 1996 하마마쓰 국제 피아노 콩쿠르 1위 | None | None
--   하마마쓰 콩쿠르는 1991·1994·1997… 3년마다 열려 1996 회차가 없고, 역대 1위 명단에 타라소프 없음. 연주자 문서상 1996 우승은 시드니 콩쿠르(줄 299).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1329732747 「[Top prize winners] * 1997 – Alessio Bax」
DELETE FROM artist_awards WHERE id = 300 AND artist_id <=> 365 AND year <=> '1996' AND award_name <=> '하마마쓰 국제 피아노 콩쿠르 1위';

-- 3. 연도·부문·순위·상 이름 고치기 (95줄)

-- id 15 Sunwook Kim | 2004 클라라 하스킬 국제 피아노 콩쿠르 | Piano | 3rd Prize
--   2005 우승. 2004 회차·3위 기록 없음(2005 결선 진출자는 피에몬테시·발리시).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1368358870 「[Winners 1963–2023] |- |2005||Sunwook Kim – South Korea||Francesco Piemontesi – Switzerland; Gottlieb Wallisch – Austria」
UPDATE artist_awards SET year = '2005', ranking = '1st Prize / Winner' WHERE id = 15 AND artist_id <=> 188 AND year <=> '2004' AND award_name <=> '클라라 하스킬 국제 피아노 콩쿠르' AND ranking <=> '3rd Prize';

-- id 18 Yeol Eum Son | 2005 비오티 국제 콩쿠르 | Piano | 1st Prize / Winner
--   비오티 콩쿠르 1위는 2002. 2005 1위는 가노 미즈카.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1381652664 「[2002] *1: {{flagicon|South Korea|1997}} Yeol-Eum Son」
UPDATE artist_awards SET year = '2002' WHERE id = 18 AND artist_id <=> 189 AND year <=> '2005' AND award_name <=> '비오티 국제 콩쿠르';

-- id 21 Bomsori Kim | 2013 뮌헨 ARD 국제 음악 콩쿠르 | Violin | 1st Prize (공동)
--   2013 바이올린 1위 없음, 2위 공동(김봄소리·크리스텔 리). 「1위 공동」은 틀림.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272960877 「[2013] * 2. Preis: Bomsori Kim (Südkorea)」
UPDATE artist_awards SET year = '2013', ranking = '2nd Prize (공동, 1위 없음)' WHERE id = 21 AND artist_id <=> 190 AND year <=> '2013' AND award_name <=> '뮌헨 ARD 국제 음악 콩쿠르' AND ranking <=> '1st Prize (공동)';

-- id 23 Clara-Jumi Kang | 2009 센다이 국제 음악 콩쿠르 | Violin | 1st Prize / Winner
--   센다이 바이올린 1위는 2010. 2009 회차 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386190923 「[2010] |- |rowspan="6" align=center| Violin | First | Clara-Jumi Kang | {{flag|Germany}}/{{flag|South Korea}}」
UPDATE artist_awards SET year = '2010' WHERE id = 23 AND artist_id <=> 191 AND year <=> '2009' AND award_name <=> '센다이 국제 음악 콩쿠르';

-- id 31 Sumi Jo | 1992 그래미상 | 최우수 오페라 레코딩 | Winner
--   1993 시상식(제35회)에서 솔티의 「그림자 없는 여인」으로 수상. DB 1992 는 시상식 해가 아님.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391645397 「Stephen Trainor, Morten Winding (producers), Georg Solti (conductor), Hildegard Behrens, José van Dam, Plácido Domingo, Sumi Jo, Reinhild Runkel, Júlia Várady |」
UPDATE artist_awards SET year = '1993' WHERE id = 31 AND artist_id <=> 199 AND year <=> '1992' AND award_name <=> '그래미상';

-- id 33 Lang Lang | 2007 그래미상 | 최우수 기악 솔로 퍼포먼스 | Nominee
--   2008 시상식 후보(협연 부문). 2007 후보 명단에는 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|- | Beethoven: Piano Concertos No. 1 & No. 4 | Lang Lang, soloist; Orchestre de Paris; Christoph Eschenbach, conductor」
UPDATE artist_awards SET year = '2008', notes = '베토벤 피아노 협주곡 1·4번 (에셴바흐, 파리 오케스트라)' WHERE id = 33 AND artist_id <=> 200 AND year <=> '2007' AND award_name <=> '그래미상' AND notes <=> NULL;

-- id 39 Daniil Trifonov | 2017 그래미상 | 최우수 기악 솔로 | Winner
--   「Transcendental」은 2018 시상식 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386205787 「[Recipients] |- ! scope="row" style="text-align:center;"| 2018 |Daniil Trifonov |Transcendental |」
UPDATE artist_awards SET year = '2018' WHERE id = 39 AND artist_id <=> 202 AND year <=> '2017' AND award_name <=> '그래미상';

-- id 41 Martha Argerich | 2005 그래미상 | 최우수 실내악 퍼포먼스 | Winner
--   연도·부문은 맞음. 「Martha Argerich and Friends」 는 2018 후보작이고 수상작이 아님.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391067180 「[Recipients] |- ! scope="row" align="center"|2005 | Martha Argerich, Mikhail Pletnev | Prokofiev (Arr. Pletnev): Cinderella - Suite for Two Pianos; Ravel: Ma Mè」
UPDATE artist_awards SET notes = '미하일 플레트뇨프와 함께, 프로코피예프(플레트뇨프 편곡) 「신데렐라」 모음곡·라벨 「어미 거위」' WHERE id = 41 AND artist_id <=> 204 AND year <=> '2005' AND award_name <=> '그래미상' AND notes <=> '앨범 "Martha Argerich and Friends"';

-- id 42 Martha Argerich | 2000 그래미상 | 최우수 기악 솔로 | Winner
--   연도·부문은 맞음. 바흐 잉글리시 모음곡은 쉬프(1990)·페라이아(1999·2000)의 수상작.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「kground:#FAEB86;" | Prokofiev: Piano Concertos No. 1 & No. 3/Bartók: Piano Concerto No. 3 in E Major, Sz. 119, BB 127 | Martha Argerich, soloist; Montreal Symph」
UPDATE artist_awards SET notes = '프로코피예프 피아노 협주곡 1·3번, 버르토크 피아노 협주곡 3번 (뒤투아, 몬트리올 심포니)' WHERE id = 42 AND artist_id <=> 204 AND year <=> '2000' AND award_name <=> '그래미상' AND notes <=> '바흐 잉글리시 스위트';

-- id 44 Evgeny Kissin | 2009 그래미상 | 최우수 기악 솔로 | Winner
--   2009 수상 없음. 실제 수상은 2006(독주, 스크랴빈·메트너·스트라빈스키)과 2010(협연, 프로코피예프). 「Kissin Plays Chopin」 수상 기록 없음. 가까운 2010 으로 제안.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|-style="background:#FAEB86;" | Prokofiev: Piano Concertos No. 2 & No. 3 | Evgeny Kissin, soloist; Philharmonia Orchestra; Vladimir Ashkenazy, conductor」
UPDATE artist_awards SET year = '2010', notes = '프로코피예프 피아노 협주곡 2·3번 (아시케나지, 필하모니아)' WHERE id = 44 AND artist_id <=> 206 AND year <=> '2009' AND award_name <=> '그래미상' AND notes <=> '앨범 "Kissin Plays Chopin"';

-- id 47 András Schiff | 1989 그래미상 | 최우수 기악 솔로 | Winner
--   바흐 잉글리시 모음곡은 1990 시상식 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391062332 「[Recipients] |- ! scope="row" align="center"|1990 | András Schiff | Bach: The English Suites |」
UPDATE artist_awards SET year = '1990' WHERE id = 47 AND artist_id <=> 208 AND year <=> '1989' AND award_name <=> '그래미상';

-- id 53 Joshua Bell | 1993 그래미상 | 최우수 실내악 퍼포먼스 | Winner
--   1993 실내악 부문 수상 기록 없음. 조슈아 벨의 그래미 수상은 2001 모 협주곡 하나.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|-style="background:#FAEB86;" | Maw: Violin Concerto | Joshua Bell, soloist; London Philharmonic; Roger Norrington, conductor; Grace Row, producer; Charles Harb」
UPDATE artist_awards SET year = '2001', category = '최우수 기악 솔로 퍼포먼스', notes = '모: 바이올린 협주곡 (노링턴, 런던 필하모닉)' WHERE id = 53 AND artist_id <=> 210 AND year <=> '1993' AND award_name <=> '그래미상' AND category <=> '최우수 실내악 퍼포먼스' AND notes <=> '버르토크 외 실내악';

-- id 55 Anne-Sophie Mutter | 2000 그래미상 | 최우수 기악 솔로 | Winner
--   2000 수상은 실내악 부문. 드보르자크 협주곡 수상 기록 없음. 독주(협연) 수상은 1994·1999·2005.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391067180 「[Recipients] |- ! scope="row" align="center"|2000 | Anne-Sophie Mutter, Lambert Orkis | Beethoven: The Violin Sonatas (Nos. 1-3, Op. 12; Nos. 1-3, Op. 30; "Spri」
UPDATE artist_awards SET category = '최우수 실내악 퍼포먼스', notes = '램버트 오키스와 함께, 베토벤 바이올린 소나타 전곡' WHERE id = 55 AND artist_id <=> 211 AND year <=> '2000' AND award_name <=> '그래미상' AND category <=> '최우수 기악 솔로' AND notes <=> '드보르자크 협주곡';

-- id 61 Maxim Vengerov | 2004 그래미상 | 최우수 기악 솔로 퍼포먼스 | Winner
--   수상은 맞음. notes 「브리튼, 윌튼, 월튼」 표기만 정리.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|-style="background:#FAEB86;" | Britten: Violin Concerto, Op. 15; Walton: Viola Concerto | Maxim Vengerov, soloist; London Symphony Orchestra; Mstislav Rostropo」
UPDATE artist_awards SET notes = '브리튼 바이올린 협주곡·월튼 비올라 협주곡 (로스트로포비치, 런던 심포니)' WHERE id = 61 AND artist_id <=> 214 AND year <=> '2004' AND award_name <=> '그래미상' AND notes <=> '브리튼, 윌튼, 월튼 협주곡';

-- id 62 Yo-Yo Ma | 1978 레번트릿 국제 콩쿠르 | Cello | 1st Prize / Winner
--   1978 레번트릿 수상자는 미첼 스턴(바이올린)이고 요요 마는 없음. 같은 1978 에 요요 마가 받은 상은 에이버리 피셔 상(연주자 문서도 「1978: Avery Fisher Prize」). 상 이름이 바뀌어 들어간 것으로 보고 고치는 안.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386193052 「[List of winners] * 1978: Yo-Yo Ma」
UPDATE artist_awards SET award_name = '에이버리 피셔 상', award_name_en = 'Avery Fisher Prize', award_type = 'Industry Award', organization = 'Lincoln Center for the Performing Arts', category = '최고 예술가상', ranking = 'Winner' WHERE id = 62 AND artist_id <=> 215 AND year <=> '1978' AND award_name <=> '레번트릿 국제 콩쿠르' AND award_name_en <=> 'Leventritt International Competition' AND award_type <=> 'Competition' AND organization <=> 'Leventritt Competition' AND category <=> 'Cello' AND ranking <=> '1st Prize / Winner';

-- id 63 Yo-Yo Ma | 1985 그래미상 | 최우수 실내악 퍼포먼스 | Winner
--   액스와의 실내악 수상은 1986·1987·2022. 1985 수상은 바흐 무반주 모음곡(독주 부문).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391067180 「[Recipients] |- ! scope="row" align="center"|1986 | Emmanuel Ax, Yo-Yo Ma | Brahms: Cello and Piano Sonatas in E Major and F Major |」
UPDATE artist_awards SET year = '1986', notes = '에마누엘 액스와 함께, 브람스 첼로 소나타 1·2번' WHERE id = 63 AND artist_id <=> 215 AND year <=> '1985' AND award_name <=> '그래미상' AND notes <=> '요요 마 & 엠마뉴엘 액스';

-- id 64 Yo-Yo Ma | 2021 그래미상 | 최우수 클래식 기악 솔로 | Winner
--   2021 이 부문 수상자는 리처드 오닐. 「Three Cello Concertos」 수상 기록 없음. 이 부문 요요 마 수상은 2026 쇼스타코비치.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386205787 「[Recipients] |- !2026 |Yo-Yo Ma (soloist); Andris Nelsons (conductor) |Shostakovich: The Cello Concertos | |」
UPDATE artist_awards SET year = '2026', notes = '쇼스타코비치 첼로 협주곡 1·2번 (넬손스)' WHERE id = 64 AND artist_id <=> 215 AND year <=> '2021' AND award_name <=> '그래미상' AND notes <=> '앨범 "Three Cello Concertos"';

-- id 65 Yo-Yo Ma | 2001 미국 예술 과학 아카데미 | Fellow | Elected
--   미국 예술 과학 아카데미 회원 선출은 1993.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1389198670 「of Music, Stony Brook University *2022: Honorary Doctor of Music, Columbia University ; ;Others *1978: Avery Fisher Prize *1993: Member of the American Academy 」
UPDATE artist_awards SET year = '1993' WHERE id = 65 AND artist_id <=> 215 AND year <=> '2001' AND award_name <=> '미국 예술 과학 아카데미';

-- id 66 Simon Rattle | 2016 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2016 오케스트라 부문 수상자는 넬손스/보스턴. 래틀의 이 부문 수상은 2001 말러 10번 하나. 시벨리우스 전집 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2001 | Simon Rattle conducting the Berliner Philharmonic | "Mahler: Symphony No. 10" |」
UPDATE artist_awards SET year = '2001', notes = '베를린 필하모닉, 말러 교향곡 10번' WHERE id = 66 AND artist_id <=> 220 AND year <=> '2016' AND award_name <=> '그래미상' AND notes <=> '시벨리우스 교향곡 전집';

-- id 67 Simon Rattle | 2003 그래미상 | 최우수 합창 퍼포먼스 | Winner
--   2003 합창 부문 수상자는 로버트 스파노. 래틀 합창 부문 수상은 2008(브람스)·2009(스트라빈스키 시편 교향곡).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390917488 「[Recipients] |- ! scope="row" style="text-align:center;"| 2008 | Simon Rattle (conductor); Simon Halsey (chorus master) | Brahms: Ein Deutsches Requiem | Rundfu」
UPDATE artist_awards SET year = '2008', notes = '브람스 「독일 레퀴엠」 (베를린 필하모닉, 베를린 방송합창단)' WHERE id = 67 AND artist_id <=> 220 AND year <=> '2003' AND award_name <=> '그래미상' AND notes <=> '말러 교향곡 2번';

-- id 68 Simon Rattle | 2005 대영 제국 기사단 (KBE) | Knight Commander | Recipient
--   래틀은 KBE 가 아니라 1994 기사 작위(Knight Bachelor). 1987 CBE. 2005 서훈 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1384240121 「irigent ('Honorary Conductor') upon Rattle. ==Awards== * 1987 New Year Honours, Commander of the British Empire (CBE) * 1994 Birthday Honours, Knight Bachelor *」
UPDATE artist_awards SET year = '1994', award_name = '기사 작위 (Knight Bachelor)', award_name_en = 'Knight Bachelor', category = 'Knight Bachelor' WHERE id = 68 AND artist_id <=> 220 AND year <=> '2005' AND award_name <=> '대영 제국 기사단 (KBE)' AND award_name_en <=> 'Knight Commander of the Order of the British Empire (KBE)' AND category <=> 'Knight Commander';

-- id 70 Boris Giltburg | 2020 오푸스 클래식 어워드 | 올해의 기악 솔로 | Winner
--   오푸스 클래식 독주 음반 부문 수상은 2018(첫 해). 2020 수상 기록 없음.
--   근거: https://de.wikipedia.org/w/index.php?oldid=271905018 「[Solistische Einspielung des Jahres (Gesang und Instrument)] |- |rowspan="6"| 2018 | {{ISR|#}} Boris Giltburg, {{GBR|#}} Royal Scottish National Orchestra & {{M」
UPDATE artist_awards SET year = '2018', notes = '라흐마니노프 피아노 협주곡 2번·회화적 연습곡 op.33 (프리에토, 로열 스코티시 내셔널 오케스트라)' WHERE id = 70 AND artist_id <=> 223 AND year <=> '2020' AND award_name <=> '오푸스 클래식 어워드' AND notes <=> NULL;

-- id 76 Myung-Whun Chung | 1995 레지옹 도뇌르 훈장 | 기사 작위 (Chevalier) | Recipient
--   레지옹 도뇌르는 1992(파리 오페라 공로). 1995 는 빅투아르 3관왕.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1375624178 「Toscanini prize, 1989 * 'Artist of the Year' (The Association of French Theatres and Music Critics), 1991 * Legion of Honour, 1992 * Conductor of the year (Vict」
UPDATE artist_awards SET year = '1992' WHERE id = 76 AND artist_id <=> 235 AND year <=> '1995' AND award_name <=> '레지옹 도뇌르 훈장';

-- id 81 Itzhak Perlman | 1981 그래미상 | 최우수 기악 솔로 퍼포먼스 | Winner
--   연도·부문은 맞음(1981 독주 부문 3개: 베르크·스트라빈스키, 브람스 2중 협주곡, Spanish Album). 스턴과의 바흐 2중 협주곡 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|-style="background:#FAEB86;" | Berg: Violin Concerto, Stravinsky: Violin Concerto in D | Itzhak Perlman, soloist; Boston Symphony Orchestra; Seiji Ozawa, condu」
UPDATE artist_awards SET notes = '베르크·스트라빈스키 바이올린 협주곡 (오자와, 보스턴 심포니)' WHERE id = 81 AND artist_id <=> 267 AND year <=> '1981' AND award_name <=> '그래미상' AND notes <=> '아이작 스턴과 함께 (바흐 두 대의 바이올린을 위한 협주곡)';

-- id 82 Itzhak Perlman | 2008 그래미상 | 최우수 기악 솔로 퍼포먼스 | Winner
--   2008 독주 부문 수상 없음(2008 은 평생 공로상 해). 미국 작품 앨범 수상은 1996.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|-style="background:#FAEB86;" | The American Album - Works of Bernstein, Barber, and Foss | Itzhak Perlman, soloist; Boston Symphony Orchestra; Seiji Ozawa, con」
UPDATE artist_awards SET year = '1996', notes = 'The American Album (번스타인·바버·포스, 오자와, 보스턴 심포니)' WHERE id = 82 AND artist_id <=> 267 AND year <=> '2008' AND award_name <=> '그래미상' AND notes <=> '미국 협주곡';

-- id 83 Antonio Pappano | 2012 대영 제국 기사단 (KBE) | Knight Commander | Recipient
--   2012 기사 작위는 맞으나 KBE(대영 제국 훈장 2등급)가 아니라 Knight Bachelor(연주자 문서 분류 「Knights Bachelor」).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1376809409 「ty of Musicians' Distinguished Musician Award. He was awarded the Gold Medal of the Royal Philharmonic Society in 2015. Pappano was knighted in the 2012 New Yea」
UPDATE artist_awards SET award_name = '기사 작위 (Knight Bachelor)', award_name_en = 'Knight Bachelor', category = 'Knight Bachelor' WHERE id = 83 AND artist_id <=> 286 AND year <=> '2012' AND award_name <=> '대영 제국 기사단 (KBE)' AND award_name_en <=> 'Knight Commander of the Order of the British Empire (KBE)' AND category <=> 'Knight Commander';

-- id 85 Diana Damrau | 2008 바이에른 궁정 가수 | Kammersängerin | Appointed
--   바이에른 궁정가수 임명은 2007.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390274361 「ich Tz * 2006: "Bavarian of the Year", named by the Bayerischer Rundfunk * 2007: Kulturpreis Bayern of E.ON Bayern AG * 2007: Bavarian Kammersängerin * 2008: "S」
UPDATE artist_awards SET year = '2007' WHERE id = 85 AND artist_id <=> 294 AND year <=> '2008' AND award_name <=> '바이에른 궁정 가수';

-- id 90 Sabine Meyer | 1990 에코 클래식 어워드 | 올해의 기악 솔로 | Winner
--   에코 클래식은 1994 에 처음 열려 1990 수상은 있을 수 없음. 올해의 기악 연주자 수상은 1994·1996·2000·2003. 가장 이른 1994 로 제안.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272664264 「[Instrumentalist/Instrumentalistin des Jahres] ** {{DEU|#}} Sabine Meyer (Klarinette)」
UPDATE artist_awards SET year = '1994' WHERE id = 90 AND artist_id <=> 309 AND year <=> '1990' AND award_name <=> '에코 클래식 어워드';

-- id 101 Igor Levit | 2020 길모어 아티스트 상 | Piano | Winner
--   길모어 아티스트 상은 2018. 2020 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1374375273 「[Previous winners] *2018 – Igor Levit (Russia/Germany)」
UPDATE artist_awards SET year = '2018' WHERE id = 101 AND artist_id <=> 249 AND year <=> '2020' AND award_name <=> '길모어 아티스트 상';

-- id 103 Murray Perahia | 1989 그래미상 | 최우수 기악 솔로 퍼포먼스 | Winner
--   1989 수상은 실내악 부문.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391067180 「[Recipients] |- ! scope="row" align="center"|1989 | Murray Perahia, Georg Solti, David Corkhill, Evelyn Glennie | Bartók: Sonata for 2 Pianos and Percussion; Br」
UPDATE artist_awards SET category = '최우수 실내악 퍼포먼스', notes = '숄티·코크힐·글레니와 함께, 버르토크 두 대의 피아노와 타악기를 위한 소나타' WHERE id = 103 AND artist_id <=> 250 AND year <=> '1989' AND award_name <=> '그래미상' AND category <=> '최우수 기악 솔로 퍼포먼스' AND notes <=> '바르토크 소나타 외';

-- id 110 Radu Lupu | 1995 그래미상 | 최우수 기악 솔로 퍼포먼스 | Winner
--   슈베르트 소나타 앨범은 1996 시상식 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391062332 「[Recipients] |- ! scope="row" align="center"|1996 | Radu Lupu | Schubert: Piano Sonatas (in B Flat major and A major) |」
UPDATE artist_awards SET year = '1996' WHERE id = 110 AND artist_id <=> 252 AND year <=> '1995' AND award_name <=> '그래미상';

-- id 111 Marc-André Hamelin | 2004 그래미상 | 최우수 기악 솔로 퍼포먼스 | Nominee
--   2004 후보 명단에 없음. 알캉 「독주 피아노를 위한 협주곡」 후보는 1994.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391062332 「* Marc-Andre Hamelin for Alkan: Concerto for Piano」
UPDATE artist_awards SET year = '1994' WHERE id = 111 AND artist_id <=> 253 AND year <=> '2004' AND award_name <=> '그래미상';

-- id 115 Alexander Melnikov | 2011 영국 그라모폰상 | 올해의 기악상 | Winner
--   그라모폰 2011 기악 부문 수상자는 페라이아(브람스). 멜니코프의 쇼스타코비치 전주곡과 푸가는 BBC 뮤직 매거진 상 수상작. 연도 2011 은 BBC 목록으로 다시 확인 필요.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1361463914 「ing an album of Beethoven's complete works for cello and piano on the Harmonia Mundi label. Melnikov's recording of the complete Preludes and Fugues by Shostako」
UPDATE artist_awards SET award_name = 'BBC 뮤직 매거진 어워드', award_name_en = 'BBC Music Magazine Awards', organization = 'BBC Music Magazine' WHERE id = 115 AND artist_id <=> 255 AND year <=> '2011' AND award_name <=> '영국 그라모폰상' AND award_name_en <=> 'UK Gramophone Award' AND organization <=> 'Gramophone';

-- id 117 Víkingur Ólafsson | 2019 에코 클래식 어워드 | 올해의 기악 솔로 | Winner
--   에코 클래식은 2018 에 없어져 2019 수상은 있을 수 없음. 2019 바흐 앨범은 후속 상인 오푸스 클래식 수상(2020 「Debussy Rameau」도).
--   근거: https://de.wikipedia.org/w/index.php?oldid=271905018 「[Solistische Einspielung des Jahres (Gesang und Instrument)] |- | {{ISL|#}} Víkingur Ólafsson | Johann Sebastian Bach | Deutsche Grammophon/Universal | Klavier」
UPDATE artist_awards SET award_name = '오푸스 클래식 어워드', award_name_en = 'Opus Klassik', organization = 'Opus Klassik', category = '올해의 독주 음반 (피아노)', notes = '「Johann Sebastian Bach」 앨범' WHERE id = 117 AND artist_id <=> 256 AND year <=> '2019' AND award_name <=> '에코 클래식 어워드' AND award_name_en <=> 'Echo Klassik Award' AND organization <=> 'Echo Klassik' AND category <=> '올해의 기악 솔로' AND notes <=> '바흐 리워크 앨범';

-- id 118 Jan Lisiecki | 2013 주노상 | 올해의 클래식 앨범 | Nominee
--   2013 주노 후보작은 모차르트 협주곡 20·21번. 쇼팽 협주곡 앨범은 2013 후보에 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1287706889 「**Jan Lisiecki, Mozart: Piano Concertos Nos. 20 & 21」
UPDATE artist_awards SET notes = '모차르트 피아노 협주곡 20·21번' WHERE id = 118 AND artist_id <=> 257 AND year <=> '2013' AND award_name <=> '주노상' AND notes <=> '쇼팽 협주곡 1, 2번';

-- id 121 Paul Lewis | 2004 그라모폰 어워드 | 올해의 레코딩 | Winner
--   2004 수상 기록 없음. 베토벤 소나타 4집이 2008 올해의 음반·기악 부문 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Record of the Year: Paul Lewis – Beethoven: Piano Sonatas, Vol. 4」
UPDATE artist_awards SET year = '2008', notes = '베토벤 피아노 소나타 4집 (기악 부문 겸 올해의 음반)' WHERE id = 121 AND artist_id <=> 260 AND year <=> '2004' AND award_name <=> '그라모폰 어워드' AND notes <=> '베토벤 소나타';

-- id 122 Paul Lewis | 1994 런던 국제 피아노 콩쿠르 | Piano | 4th Prize
--   1994 런던 (월드) 피아노 콩쿠르 2위. 4위는 틀림.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1387935650 「m's), Joan Havill (at the Guildhall School of Music and Drama) and Alfred Brendel, whom Lewis acknowledges as a mentor. His first international achievement was 」
UPDATE artist_awards SET ranking = '2nd Prize' WHERE id = 122 AND artist_id <=> 260 AND year <=> '1994' AND award_name <=> '런던 국제 피아노 콩쿠르' AND ranking <=> '4th Prize';

-- id 124 Stephen Hough | 2011 맥아더 펠로우십 | Genius Grant | Recipient
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390819209 「[2001] *Stephen Hough, pianist and composer」
UPDATE artist_awards SET year = '2001' WHERE id = 124 AND artist_id <=> 261 AND year <=> '2011' AND award_name <=> '맥아더 펠로우십';

-- id 125 Stephen Hough | 2016 대영 제국 기사단 (CBE) | Commander | Recipient
--   CBE 는 2014. 2022 에는 기사 작위(Knight Bachelor)를 받음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390042356 「e Project, which takes music and art into hospitals and of Music in Prisons (Irene Taylor Trust). Hough was appointed a Commander of the Order of the British Em」
UPDATE artist_awards SET year = '2014' WHERE id = 125 AND artist_id <=> 261 AND year <=> '2016' AND award_name <=> '대영 제국 기사단 (CBE)';

-- id 134 Midori Goto | 2021 케네디 센터 명예상 | Lifetime Achievement | Recipient
--   제43회(2020년도) 수상자. 시상식이 2021년 5월로 미뤄졌을 뿐 공식 연도는 2020.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390338718 「[2020s] |- | 2020 || Debbie Allen, Joan Baez, Garth Brooks, Midori, and Dick Van Dyke ||」
UPDATE artist_awards SET year = '2020' WHERE id = 134 AND artist_id <=> 266 AND year <=> '2021' AND award_name <=> '케네디 센터 명예상';

-- id 137 Itzhak Perlman | 2016 그래미상 | 평생 공로상 | Recipient
--   평생 공로상은 2008.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386187674 「[Lifetime Achievement Award recipients] |- |2008||Burt Bacharach, The Band, Cab Calloway, Doris Day, Itzhak Perlman, Max Roach, Earl Scruggs||style="text-align:」
UPDATE artist_awards SET year = '2008' WHERE id = 137 AND artist_id <=> 267 AND year <=> '2016' AND award_name <=> '그래미상';

-- id 139 James Ehnes | 2021 그래미상 | 최우수 클래식 기악 솔로 | Winner
--   2021 수상자는 리처드 오닐. 이자이 소나타 수상 기록 없음. 에인스 수상은 2008·2019.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386205787 「[Recipients] |- ! scope="row" style="text-align:center;"| 2019 |James Ehnes (soloist); Ludovic Morlot (conductor) |Kernis: Violin Concerto |」
UPDATE artist_awards SET year = '2019', notes = '커니스: 바이올린 협주곡 (모를로)' WHERE id = 139 AND artist_id <=> 268 AND year <=> '2021' AND award_name <=> '그래미상' AND notes <=> '아이자이: 무반주 바이올린 소나타';

-- id 141 Jennifer Koh | 2016 에이버리 피셔 상 | 최고 예술가상 | Winner
--   에이버리 피셔 상(Prize) 목록에 고 없음. 받은 것은 1995 커리어 그랜트.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383466740 「top medalist in the 1994 Tchaikovsky Competition. That year she also won a scholarship from the Concert Artists Guild. She received an Avery Fisher Career Grant」
UPDATE artist_awards SET year = '1995', award_name = '에이버리 피셔 커리어 그랜트', award_name_en = 'Avery Fisher Career Grant', category = '커리어 개발', ranking = 'Recipient' WHERE id = 141 AND artist_id <=> 269 AND year <=> '2016' AND award_name <=> '에이버리 피셔 상' AND award_name_en <=> 'Avery Fisher Prize' AND category <=> '최고 예술가상' AND ranking <=> 'Winner';

-- id 145 Baiba Skride | 2001 퀸 엘리자베스 콩쿠르 | Violin | 2nd Prize
--   2001 바이올린 1위(우승). 2위는 캄 닝.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1372030986 「[Violin] |- valign="top" ! 2001 | Baiba Skride (Tchaikovsky) | Kam Ning | Barnabás Kelemen | Alina Pogostkin | Ning Feng |」
UPDATE artist_awards SET ranking = '1st Prize / Winner' WHERE id = 145 AND artist_id <=> 272 AND year <=> '2001' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND ranking <=> '2nd Prize';

-- id 147 Augustin Hadelich | 2016 그래미상 | 최우수 클래식 기악 솔로 | Winner
--   연도·부문은 맞음. 수상작은 뒤티외 협주곡이며 드보르자크·브람스 협주곡이 아님.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386205787 「[Recipients] |- ! scope="row" style="text-align:center;"| 2016 |Augustin Hadelich (soloist) Ludovic Morlot (conductor) |Dutilleux: Violin Concerto, L'Arbre Des 」
UPDATE artist_awards SET notes = '뒤티외: 바이올린 협주곡 「꿈의 나무」 (모를로)' WHERE id = 147 AND artist_id <=> 273 AND year <=> '2016' AND award_name <=> '그래미상' AND notes <=> '드보르자크, 브람스 협주곡';

-- id 153 Sheku Kanneh-Mason | 2020 브리트 어워드 | 최우수 클래식 아티스트 | Winner
--   브리트 어워드 클래식 부문은 1982~1993 에만 있었음. 받은 상은 2018 클래식 브리트(남성 아티스트·비평가상).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386417625 「Duet Prize. In June 2017, he won the Classical category of the South Bank Sky Arts Award The Times Breakthrough prize. In June 2018, he won both the Male Artist」
UPDATE artist_awards SET year = '2018', award_name = '클래식 브리트 어워드', award_name_en = 'Classic BRIT Awards', category = '올해의 남성 아티스트' WHERE id = 153 AND artist_id <=> 279 AND year <=> '2020' AND award_name <=> '브리트 어워드' AND award_name_en <=> 'BRIT Award' AND category <=> '최우수 클래식 아티스트';

-- id 154 Jean-Guihen Queyras | 1998 뮌헨 ARD 국제 음악 콩쿠르 | Cello | 1st Prize / Winner
--   ARD 콩쿠르 수상은 1986 첼로 3위뿐. 1998 1위 기록 없음.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272960877 「[1986] * 3. Preis: Jean-Guihen Queyras (Frankreich)」
UPDATE artist_awards SET year = '1986', ranking = '3rd Prize' WHERE id = 154 AND artist_id <=> 280 AND year <=> '1998' AND award_name <=> '뮌헨 ARD 국제 음악 콩쿠르' AND ranking <=> '1st Prize / Winner';

-- id 160 Antonio Pappano | 2009 로열 필하모닉 협회 상 | Conductor | Winner
--   RPS 지휘자 상은 2005. 2009 수상자는 게르기예프.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386197045 「[Conductor] * 2005 Antonio Pappano」
UPDATE artist_awards SET year = '2005' WHERE id = 160 AND artist_id <=> 286 AND year <=> '2009' AND award_name <=> '로열 필하모닉 협회 상';

-- id 161 Antonio Pappano | 2003 그래미상 | 최우수 오페라 레코딩 | Winner
--   2003 오페라 수상은 바렌보임 「탄호이저」. 파파노는 오페라 부문 수상이 없고(후보 2002·2011·2012·2017), 반주자로 2016·2017 보컬 앨범 수상. 지우기도 가능.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390919824 「[Recipients] |- ! scope="row" style="text-align:center;"| 2016 | Joyce DiDonato (soloist), Antonio Pappano (accompanist) | Joyce & Tony - Live From Wigmore Hall」
UPDATE artist_awards SET year = '2016', category = '최우수 클래식 솔로 보컬 앨범', notes = '조이스 디도나토 반주, 「Joyce & Tony - Live from Wigmore Hall」' WHERE id = 161 AND artist_id <=> 286 AND year <=> '2003' AND award_name <=> '그래미상' AND category <=> '최우수 오페라 레코딩' AND notes <=> '바그너: 트리스탄과 이졸데';

-- id 162 Iván Fischer | 2018 로열 필하모닉 협회 상 | Conductor | Winner
--   RPS 지휘자 상은 2011. 2018 수상자는 유롭스키.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386197045 「[Conductor] * 2011 Iván Fischer」
UPDATE artist_awards SET year = '2011' WHERE id = 162 AND artist_id <=> 287 AND year <=> '2018' AND award_name <=> '로열 필하모닉 협회 상';

-- id 163 Iván Fischer | 2019 그라모폰 어워드 | 오케스트라 부문 | Winner
--   2019 오케스트라 부문 수상은 오라모/빈 필. 피셔 수상은 1998 오케스트라 부문, 2007 에디터스 초이스(말러 2번). 말러 1번 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Orchestral: Iván Fischer conducting the Budapest Festival Orchestra, Hungarian Radio Chorus – Bartók: The Miraculous Mandarin」
UPDATE artist_awards SET year = '1998', notes = '부다페스트 축제 오케스트라, 버르토크 「중국의 이상한 관리」' WHERE id = 163 AND artist_id <=> 287 AND year <=> '2019' AND award_name <=> '그라모폰 어워드' AND notes <=> '말러 교향곡 1번';

-- id 165 Mariss Jansons | 2007 바이에른 막시밀리안 훈장 | Art and Science | Recipient
--   막시밀리안 훈장은 2010. 2007 은 바이에른 공로 훈장.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388504165 「s (2nd class or Grand Commander), Latvia's highest state honour. He was awarded the Bavarian Order of Merit in 2007 and in 2010, the Bavarian Maximilian Order f」
UPDATE artist_awards SET year = '2010' WHERE id = 165 AND artist_id <=> 288 AND year <=> '2007' AND award_name <=> '바이에른 막시밀리안 훈장';

-- id 167 Riccardo Chailly | 2012 그라모폰 어워드 | 올해의 오케스트라 | Winner
--   「올해의 오케스트라」는 2018 에 생긴 부문이라 2012 에는 없음. 샤이·게반트하우스는 2014 올해의 음반·오케스트라 부문 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Record of the Year: Riccardo Chailly conducting the Leipzig Gewandhaus Orchestra – Brahms: Symphonies (Orchestral)」
UPDATE artist_awards SET year = '2014', category = '올해의 음반 / 오케스트라 부문', notes = '라이프치히 게반트하우스 오케스트라, 브람스 교향곡 전곡' WHERE id = 167 AND artist_id <=> 290 AND year <=> '2012' AND award_name <=> '그라모폰 어워드' AND category <=> '올해의 오케스트라' AND notes <=> '라이프치히 게반트하우스 오케스트라와 수상';

-- id 170 François-Xavier Roth | 2023 그라모폰 어워드 | 오케스트라 부문 | Winner
--   2023 오케스트라 부문 수상은 루이시/덴마크 국립 교향악단. 로트 수상은 2018 라벨. 스트라빈스키 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Orchestral: François-Xavier Roth conducting the Les Siècles, Ensemble Aedes – Ravel: Daphnis et Chloé」
UPDATE artist_awards SET year = '2018', notes = '레 시에클, 라벨 「다프니스와 클로에」' WHERE id = 170 AND artist_id <=> 292 AND year <=> '2023' AND award_name <=> '그라모폰 어워드' AND notes <=> '스트라빈스키 음반으로 수상';

-- id 171 Andris Nelsons | 2020 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2020 수상자는 두다멜/LA 필. 넬손스 수상은 2016·2017·2019·2026. 교향곡 6·7번 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2019 | Andris Nelsons conducting the Boston Symphony Orchestra | "Shostakovich: Symphonies No. 4 & 11" |」
UPDATE artist_awards SET year = '2019', notes = '쇼스타코비치 교향곡 4·11번 (보스턴 심포니)' WHERE id = 171 AND artist_id <=> 293 AND year <=> '2020' AND award_name <=> '그래미상' AND notes <=> '쇼스타코비치 교향곡 6, 7번 (보스턴 심포니)';

-- id 172 Andris Nelsons | 2016 에코 클래식 어워드 | 올해의 지휘자 | Winner
--   2016 올해의 지휘자는 파파노. 넬손스는 2011 수상.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272664264 「[Dirigent/Dirigentin des Jahres] * 2011: {{LVA|#}} Andris Nelsons」
UPDATE artist_awards SET year = '2011' WHERE id = 172 AND artist_id <=> 293 AND year <=> '2016' AND award_name <=> '에코 클래식 어워드';

-- id 176 Renée Fleming | 1998 그래미상 | 최우수 클래식 보컬 솔로 | Winner
--   1998 은 후보(「Signatures」). 첫 수상은 1999.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390919824 「[Recipients] |- ! scope="row" style="text-align:center;"| 1999 | Renée Fleming | The Beautiful Voice (Works of Charpentier, Gounod etc.) |」
UPDATE artist_awards SET year = '1999', notes = 'The Beautiful Voice' WHERE id = 176 AND artist_id <=> 295 AND year <=> '1998' AND award_name <=> '그래미상' AND notes <=> '';

-- id 178 Pretty Yende | 2010 한스 가보르 벨베데레 성악 콩쿠르 | Voice | 1st Prize / Winner
--   벨베데레 1위는 2009. 2010 에는 다른 콩쿠르 셋에서 입상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1389824927 「ra Riga, which gave her the opportunity to take part in the new year concert at the Latvian National Opera in December. She won first prize in operetta and oper」
UPDATE artist_awards SET year = '2009' WHERE id = 178 AND artist_id <=> 296 AND year <=> '2010' AND award_name <=> '한스 가보르 벨베데레 성악 콩쿠르';

-- id 183 Jonas Kaufmann | 2013 그라모폰 어워드 | 올해의 아티스트 | Winner
--   2013 올해의 아티스트는 앨리슨 볼섬. 카우프만은 같은 해 보컬 부문 수상(2007·2011·2012·2014·2016 에도 부문상).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Vocal: Donald Runnicles conducting the Deutsche Oper Berlin, Jonas Kaufmann – Wagner: Arias」
UPDATE artist_awards SET category = '보컬 부문', notes = '바그너 아리아 (러니클스, 베를린 도이체 오퍼)' WHERE id = 183 AND artist_id <=> 300 AND year <=> '2013' AND award_name <=> '그라모폰 어워드' AND category <=> '올해의 아티스트' AND notes <=> NULL;

-- id 184 Juan Diego Flórez | 2004 로렌스 올리비에 상 | Outstanding Achievement in Opera | Winner
--   올리비에 오페라 부문 수상은 2014(디도나토와 공동). 2004 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386196802 「[2010s] |- | Joyce DiDonato and Juan Diego Flórez | La donna del lago」
UPDATE artist_awards SET year = '2014', notes = '「호수의 여인」(조이스 디도나토와 공동)' WHERE id = 184 AND artist_id <=> 301 AND year <=> '2004' AND award_name <=> '로렌스 올리비에 상' AND notes <=> NULL;

-- id 191 Martin Fröst | 2014 레오니 소닝 음악상 | Winner | Manual Entry
--   수상은 맞음. 다만 category 칸에 「Winner」, ranking 칸에 「Manual Entry」, source 칸에 설명 글이 들어가 칸이 한 칸씩 밀림.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386194845 「[Laureates] |- | 2014 | {{sortname|Martin|Fröst}} | {{flag|Sweden}} |」
UPDATE artist_awards SET category = NULL, ranking = 'Winner', source = 'Manual Entry', notes = '북유럽 최고 음악상' WHERE id = 191 AND artist_id <=> 308 AND year <=> '2014' AND award_name <=> '레오니 소닝 음악상' AND category <=> 'Winner' AND ranking <=> 'Manual Entry' AND source <=> '북유럽 최고 음악상' AND notes <=> '';

-- id 202 Berlin Philharmonic Orchestra | 1987 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   1987 수상자는 숄티/시카고. 베를린 필 오케스트라 부문 수상은 1979(카라얀)·1993(번스타인)·2001(래틀)뿐이고 아바도 지휘 수상은 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |1993 | Leonard Bernstein conducting the Berlin Philharmonic | "Mahler: Symphony No. 9" |」
UPDATE artist_awards SET year = '1993', notes = '레너드 번스타인 지휘, 말러 교향곡 9번' WHERE id = 202 AND artist_id <=> 318 AND year <=> '1987' AND award_name <=> '그래미상' AND notes <=> '클라우디오 아바도 지휘';

-- id 203 Berlin Philharmonic Orchestra | 2003 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2003 수상자는 틸슨 토머스/샌프란시스코.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2001 | Simon Rattle conducting the Berliner Philharmonic | "Mahler: Symphony No. 10" |」
UPDATE artist_awards SET year = '2001', notes = '사이먼 래틀 지휘, 말러 교향곡 10번' WHERE id = 203 AND artist_id <=> 318 AND year <=> '2003' AND award_name <=> '그래미상' AND notes <=> '사이먼 래틀 지휘';

-- id 204 Berlin Philharmonic Orchestra | 2008 카라얀 상 | Global Musical Achievement | Recipient
--   카라얀 음악상(바덴바덴) 베를린 필 수상은 2004.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272008614 「[Preisträger] * 2004: Berliner Philharmoniker」
UPDATE artist_awards SET year = '2004' WHERE id = 204 AND artist_id <=> 318 AND year <=> '2008' AND award_name <=> '카라얀 상';

-- id 207 London Symphony Orchestra | 2003 그래미상 | 최우수 오페라 레코딩 | Winner
--   2003 오페라 수상은 바렌보임 「탄호이저」. 데이비스·LSO 오페라 수상은 2002(트로이 사람들)·2006(팔스타프).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391645397 「[Recipients] |- ! scope="row" style="text-align:center;"| 2002 | James Mallinson (producer), Simon Rhodes (engineer), Colin Davis (conductor), Michelle DeYoung,」
UPDATE artist_awards SET year = '2002', notes = '콜린 데이비스 지휘, 베를리오즈 「트로이 사람들」' WHERE id = 207 AND artist_id <=> 320 AND year <=> '2003' AND award_name <=> '그래미상' AND notes <=> '콜린 데이비스 지휘';

-- id 210 Royal Concertgebouw Orchestra | 2008 그라모폰 어워드 | 올해의 오케스트라 | Winner
--   「올해의 오케스트라」 상은 2018 에 생겨 2008 에는 없음. 2008 은 그라모폰 평론가가 뽑은 세계 오케스트라 순위 1위로 상이 아님. 순위로 옮길지 지울지 결정 필요.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388282663 「nsidered one of the world's leading orchestras.<ref>In a widely cited list compiled by the British magazine Gramophone in 2008, the KCO was in the number one po」
UPDATE artist_awards SET category = '세계 오케스트라 순위 1위 (평론가 선정)', ranking = '1위' WHERE id = 210 AND artist_id <=> 321 AND year <=> '2008' AND award_name <=> '그라모폰 어워드' AND category <=> '올해의 오케스트라' AND ranking <=> 'Winner';

-- id 211 New York Philharmonic | 1965 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   1965 오케스트라 부문 수상은 라인스도르프/보스턴이고 뉴욕 필은 후보. 같은 해 클래식 앨범 부문 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1387342377 「[Winners and nominees] |- ! scope="row" align="center"|1965 | Leonard Bernstein (conductor), New York Philharmonic | Bernstein: Symphony No. 3 (Kaddish) |」
UPDATE artist_awards SET category = '최우수 클래식 앨범', notes = '레너드 번스타인 지휘, 번스타인 교향곡 3번 「카디시」' WHERE id = 211 AND artist_id <=> 322 AND year <=> '1965' AND award_name <=> '그래미상' AND category <=> '최우수 오케스트라 퍼포먼스' AND notes <=> '레너드 번스타인 지휘';

-- id 212 Chicago Symphony Orchestra | 1983 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   연도·부문은 맞음. 1983 지휘자는 숄티가 아니라 레바인.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |1983 | Jay David Saks, Thomas Z. Shepard (producers), James Levine conducting the Chicago Symphony Orchestra | "Mahler: Symphony」
UPDATE artist_awards SET notes = '제임스 레바인 지휘, 말러 교향곡 7번' WHERE id = 212 AND artist_id <=> 323 AND year <=> '1983' AND award_name <=> '그래미상' AND notes <=> '게오르그 솔티 지휘';

-- id 213 Chicago Symphony Orchestra | 2011 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2011 오케스트라 부문 수상은 게레로/내슈빌. 무티·CSO 는 베르디 레퀴엠으로 2011 합창(·클래식 앨범) 수상. 베토벤 5번 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1390917488 「[Recipients] |- ! scope="row" style="text-align:center;"| 2011 | Riccardo Muti, conductor; Duain Wolfe, chorus master | Verdi: Requiem | Chicago Symphony Orches」
UPDATE artist_awards SET category = '최우수 합창 퍼포먼스', notes = '리카르도 무티 지휘, 베르디 레퀴엠' WHERE id = 213 AND artist_id <=> 323 AND year <=> '2011' AND award_name <=> '그래미상' AND category <=> '최우수 오케스트라 퍼포먼스' AND notes <=> '베토벤 교향곡 5번, 리카르도 무티 지휘';

-- id 214 Boston Symphony Orchestra | 1971 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   1971 수상은 불레즈/클리블랜드. 스타인버그 지휘 수상 기록 없음. 가까운 실제 수상(1965)으로 제안. 보스턴 수상: 1960·1962·1964·1965·2010·2016·2017·2019·2026.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |1965 | Erich Leinsdorf conducting the Boston Symphony Orchestra | "Mahler: Symphony No. 5 in C Sharp Minor; Berg: Wozzeck Excerp」
UPDATE artist_awards SET year = '1965', notes = '에리히 라인스도르프 지휘, 말러 교향곡 5번' WHERE id = 214 AND artist_id <=> 324 AND year <=> '1971' AND award_name <=> '그래미상' AND notes <=> '윌리엄 스타인버그 지휘';

-- id 217 Leipzig Gewandhaus Orchestra | 2012 그라모폰 어워드 | 오케스트라 부문 | Winner
--   2012 수상 없음(2012 오케스트라 부문은 다른 악단). 2014 올해의 음반·오케스트라 부문 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Orchestral: Riccardo Chailly conducting the Leipzig Gewandhaus Orchestra – Brahms: Symphonies」
UPDATE artist_awards SET year = '2014', category = '올해의 음반 / 오케스트라 부문', notes = '리카르도 샤이 지휘, 브람스 교향곡 전곡' WHERE id = 217 AND artist_id <=> 327 AND year <=> '2012' AND award_name <=> '그라모폰 어워드' AND category <=> '오케스트라 부문' AND notes <=> '리카르도 샤이 지휘';

-- id 224 Philadelphia Orchestra | 2007 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2007 수상은 틸슨 토머스/샌프란시스코. 살로넨 지휘 필라델피아 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2022 |Yannick Nézet-Séguin conducting the Philadelphia Orchestra |"Price: Symphonies Nos. 1 & 3" |」
UPDATE artist_awards SET year = '2022', notes = '야닉 네제-세갱 지휘, 프라이스 교향곡 1·3번' WHERE id = 224 AND artist_id <=> 357 AND year <=> '2007' AND award_name <=> '그래미상' AND notes <=> '에사 페카 살로넨 지휘';

-- id 225 Cleveland Orchestra | 1997 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   1997 수상은 틸슨 토머스/샌프란시스코. 불레즈·클리블랜드 수상은 1970·1971·1996·1998.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |1996 | Pierre Boulez conducting the Cleveland Orchestra | "Debussy: La Mer" |」
UPDATE artist_awards SET year = '1996', notes = '피에르 불레즈 지휘, 드뷔시 「바다」 외' WHERE id = 225 AND artist_id <=> 358 AND year <=> '1997' AND award_name <=> '그래미상' AND notes <=> '피에르 불레즈 지휘';

-- id 226 Los Angeles Philharmonic | 2022 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2022 수상은 네제-세갱/필라델피아. 두다멜·LA 필 수상은 2012·2020·2021.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2021 | Gustavo Dudamel conducting the Los Angeles Philharmonic | "Ives: Complete Symphonies" |」
UPDATE artist_awards SET year = '2021', notes = '구스타보 두다멜 지휘, 아이브스 교향곡 전곡' WHERE id = 226 AND artist_id <=> 360 AND year <=> '2022' AND award_name <=> '그래미상' AND notes <=> '구스타보 두다멜 지휘';

-- id 227 Metropolitan Opera Orchestra | 2001 그래미상 | 최우수 오페라 레코딩 | Winner
--   2001 오페라 수상은 나가노 「파우스트 박사」. 메트 오케스트라 오페라 수상: 1974·1990·1991·1992·2021·2023·2024. 가까운 1992 로 제안.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391645397 「[Recipients] |- ! scope="row" style="text-align:center;"| 1992 | Cord Garben (producer), James Levine (conductor), Hildegard Behrens, Reiner Goldberg, Matti Sal」
UPDATE artist_awards SET year = '1992', notes = '제임스 레바인 지휘, 바그너 「신들의 황혼」' WHERE id = 227 AND artist_id <=> 361 AND year <=> '2001' AND award_name <=> '그래미상' AND notes <=> '다수 수상 경력 보유';

-- id 234 Janine Jansen | 2003 에코 클래식 어워드 | 올해의 신인 | Winner
--   2003 신인상 명단(탈리, 볼도츠키, 레말루, 시르머, 폰 에카르트슈타인)에 얀선 없음. 에코 수상은 협주곡 음반 2006·2007·2010·2016, 실내악 2013. 가장 이른 2006 으로 제안.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272664264 「[Konzerteinspielung des Jahres] ** {{NLD|#}} Janine Jansen (A. Vivaldi: Die vier Jahreszeiten) (Musik des 18. Jahrhunderts)」
UPDATE artist_awards SET year = '2006', category = '올해의 협주곡 음반', notes = '비발디 「사계」' WHERE id = 234 AND artist_id <=> 212 AND year <=> '2003' AND award_name <=> '에코 클래식 어워드' AND category <=> '올해의 신인' AND notes <=> NULL;

-- id 235 Janine Jansen | 2015 로열 필하모닉 협회 상 | Instrumentalist | Winner
--   RPS 기악 연주자 상은 2009. 2015 수상자는 콜린 커리.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386197045 「[Instrumentalist] * 2009 Janine Jansen」
UPDATE artist_awards SET year = '2009' WHERE id = 235 AND artist_id <=> 212 AND year <=> '2015' AND award_name <=> '로열 필하모닉 협회 상';

-- id 239 Steven Isserlis | 2017 대영 제국 훈장 (CBE) | Commander | Recipient
--   근거: https://en.wikipedia.org/w/index.php?oldid=1359143581 「mophone Awards – Contemporary Album of the Year *1993: Royal Philharmonic Society Music Award *1993: Piatigorsky Prize *1998: Appointed Commander of the Order o」
UPDATE artist_awards SET year = '1998' WHERE id = 239 AND artist_id <=> 217 AND year <=> '2017' AND award_name <=> '대영 제국 훈장 (CBE)';

-- id 241 Gustavo Dudamel | 2023 할리우드 명예의 거리 | Star Recipient | Recipient
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391452767 「dal of Art 2018. On 18 October 2018, Dudamel was announced as the 25th recipient of the Dorothy and Lillian Gish Prize. Dudamel received a star on the Hollywood」
UPDATE artist_awards SET year = '2019' WHERE id = 241 AND artist_id <=> 218 AND year <=> '2023' AND award_name <=> '할리우드 명예의 거리';

-- id 242 Yannick Nézet-Séguin | 2021 그래미상 | 최우수 오페라 레코딩 | Winner
--   2021 오페라 수상은 로버트슨 「포기와 베스」. 「파파노: 드레드 스콧」 같은 수상작 없음. 네제-세갱 오페라 수상은 2023·2024.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391645397 「[Recipients] |- ! scope="row" style="text-align:center;"| 2023 |Yannick Nézet-Séguin (conductor); Angel Blue, Will Liverman, Latonia Moore and Walter Russell II」
UPDATE artist_awards SET year = '2023', notes = '블랜차드: 「Fire Shut Up in My Bones」 (메트로폴리탄 오페라)' WHERE id = 242 AND artist_id <=> 219 AND year <=> '2021' AND award_name <=> '그래미상' AND notes <=> '파파노: 드레드 스콧';

-- id 243 Yannick Nézet-Séguin | 2010 로열 필하모닉 협회 상 | Conductor | Winner
--   RPS 지휘자 상 역대 목록에 없음(2010 수상자는 크누센). 연주자 문서상 받은 것은 2009 RPS 젊은 아티스트 상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1389420039 「ets to listen to as part of his social media activities. ==Honours== * Virginia Parker Prize (2000) * Prix Opus (2005) * Royal Philharmonic Society Young artist」
UPDATE artist_awards SET year = '2009', category = 'Young Artist' WHERE id = 243 AND artist_id <=> 219 AND year <=> '2010' AND award_name <=> '로열 필하모닉 협회 상' AND category <=> 'Conductor';

-- id 251 Hao Rao | 2021 반 클라이번 국제 피아노 콩쿠르 | Piano | Quarter-finalist
--   2021 에는 클라이번 대회가 없었음(16회는 2022, 참가자 명단에도 없음). 같은 2021 에 열린 18회 쇼팽 콩쿠르에서 결선 진출(순위 없는 결선 진출자, 상금 4,000유로). 상 이름을 쇼팽 콩쿠르로 고치는 안.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1385670389 「[Awards] |- |€4,000 |Hao Rao |{{flag|China}}」
UPDATE artist_awards SET award_name = '쇼팽 국제 피아노 콩쿠르', award_name_en = 'International Chopin Piano Competition', organization = 'Fryderyk Chopin Institute', ranking = 'Finalist' WHERE id = 251 AND artist_id <=> 231 AND year <=> '2021' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND award_name_en <=> 'Van Cliburn International Piano Competition' AND organization <=> 'Van Cliburn Foundation' AND ranking <=> 'Quarter-finalist';

-- id 263 Alina Ibragimova | 2008 클래식 브리트 어워드 | 올해의 젊은 클래식 퍼포머 | Winner
--   클래식 브리트 젊은 영국 클래식 연주자 상은 2009.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386188600 「[2009] *Young British Classical Performer – Alina Ibragimova」
UPDATE artist_awards SET year = '2009' WHERE id = 263 AND artist_id <=> 274 AND year <=> '2008' AND award_name <=> '클래식 브리트 어워드';

-- id 264 Alina Ibragimova | 2010 로열 필하모닉 협회 상 | Instrumentalist | Winner
--   RPS 기악 연주자 상은 2019(2010 수상자는 스티븐 허프). 2010 은 RPS 「젊은 아티스트」 상일 수 있으나 그 부문 목록이 문서에 없어 확인 못 함 — 운영자 판단.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386197045 「[Instrumentalist] * 2019 Alina Ibragimova」
UPDATE artist_awards SET year = '2019' WHERE id = 264 AND artist_id <=> 274 AND year <=> '2010' AND award_name <=> '로열 필하모닉 협회 상';

-- id 266 Alban Gerhardt | 2009 에코 클래식 어워드 | 올해의 기악 솔로 | Winner
--   2009 수상은 기악 연주자 부문이 아니라 실내악 음반 부문. 신인상(1998)도 받음.
--   근거: https://de.wikipedia.org/w/index.php?oldid=272664264 「[Kammermusik-Einspielung des Jahres] ** {{DEU|#}} Alban Gerhardt, {{DEU|#}} Markus Becker (19. Jahrhundert – Gemischtes Kammerensemble)」
UPDATE artist_awards SET category = '올해의 실내악 음반', notes = '마르쿠스 베커와 함께' WHERE id = 266 AND artist_id <=> 278 AND year <=> '2009' AND award_name <=> '에코 클래식 어워드' AND category <=> '올해의 기악 솔로' AND notes <=> NULL;

-- id 274 Javier Camarena | 2019 오페라 뉴스상 | Distinguished Achievement | Winner
--   오페라 뉴스 상 15회(2020년도) 수상. 발표는 2019년 11월이라 연도 표기 차이.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391969858 「[Opera News Awards] *15th{{thinsp|{{mdash}}}}2020: Thomas Allen, Javier Camarena, Anthony Roth Costanzo, Diana Damrau, Ana María Martínez」
UPDATE artist_awards SET year = '2020' WHERE id = 274 AND artist_id <=> 304 AND year <=> '2019' AND award_name <=> '오페라 뉴스상';

-- id 280 BBC Symphony Orchestra | 2009 그래미상 | 최우수 오페라 레코딩 | Winner
--   2009 오페라 수상은 콘론 「마하고니」. 벤저민 「Into the Little Hill」 수상 기록 없음. BBC 심포니 오페라 수상은 1973 하나.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391645397 「[Recipients] |- ! scope="row" style="text-align:center;"| 1973 | Erik Smith (producer); Colin Davis (conductor) | Berlioz: Benvenuto Cellini | BBC Symphony Orch」
UPDATE artist_awards SET year = '1973', notes = '콜린 데이비스 지휘, 베를리오즈 「벤베누토 첼리니」' WHERE id = 280 AND artist_id <=> 339 AND year <=> '2009' AND award_name <=> '그래미상' AND notes <=> '데이비스 지휘, 벤자민: 오페라 "Into the Little Hill"';

-- id 282 Orchestre de Paris | 2008 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   2008 후보는 맞지만 오케스트라 부문이 아니라 협연 부문(랑랑). 오케스트라 부문 후보는 1977 하나. 협연 후보를 악단 수상 기록으로 둘지는 결정 필요.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1383041487 「|- | Beethoven: Piano Concertos No. 1 & No. 4 | Lang Lang, soloist; Orchestre de Paris; Christoph Eschenbach, conductor」
UPDATE artist_awards SET category = '최우수 기악 솔로 퍼포먼스 (협연)', notes = '랑랑 협연, 에셴바흐 지휘, 베토벤 피아노 협주곡 1·4번' WHERE id = 282 AND artist_id <=> 343 AND year <=> '2008' AND award_name <=> '그래미상' AND category <=> '최우수 오케스트라 퍼포먼스' AND notes <=> '다수 노미네이트 및 수상';

-- id 289 Yomiuri Nippon Symphony Orchestra | 2002 산토리 음악상 | Orchestra | Winner
--   산토리 음악상 49회(2017). 2002 수상 기록 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1358063756 「[Recipients] |- | align=center|49 || align=center|2017 || Yomiuri Nippon Symphony Orchestra ||」
UPDATE artist_awards SET year = '2017' WHERE id = 289 AND artist_id <=> 352 AND year <=> '2002' AND award_name <=> '산토리 음악상';

-- id 290 Singapore Symphony Orchestra | 2023 그라모폰 어워드 | 오케스트라 부문 | Nominee
--   연주자 문서는 2021 올해의 오케스트라 3위라고 적음. 2023 후보 근거 없음.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1369300135 「(SNYO), the Singapore International Piano Festival and the biennial National Piano and Violin Competition. It achieved third place in 2021 for Gramophone{{'}}s 」
UPDATE artist_awards SET year = '2021', notes = '올해의 오케스트라 3위' WHERE id = 290 AND artist_id <=> 353 AND year <=> '2023' AND award_name <=> '그라모폰 어워드' AND notes <=> NULL;

-- id 291 Hong Kong Philharmonic | 2016 그라모폰 클래식 뮤직 어워드 | 오케스트라 부문 | Nominee
--   2016 에는 「올해의 오케스트라」 부문이 없었음. 홍콩 필은 2019 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1388511173 「Orchestra of the Year: Hong Kong Philharmonic Orchestra」
UPDATE artist_awards SET year = '2019', category = '올해의 오케스트라', ranking = 'Winner' WHERE id = 291 AND artist_id <=> 354 AND year <=> '2016' AND award_name <=> '그라모폰 클래식 뮤직 어워드' AND category <=> '오케스트라 부문' AND ranking <=> 'Nominee';

-- id 294 San Francisco Symphony | 2005 그래미상 | 최우수 오케스트라 퍼포먼스 | Winner
--   2005 수상은 마젤/뉴욕 필. 틸슨 토머스·SFS 수상은 1997·2000·2003·2007·2013, 말러 4번 수상 기록 없음. 가까운 2003 으로 제안(2007 말러 7번도 가능).
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2003 | Michael Tilson Thomas conducting the San Francisco Symphony | "Mahler: Symphony No. 6" |」
UPDATE artist_awards SET year = '2003', notes = '마이클 틸슨 토머스 지휘, 말러 교향곡 6번' WHERE id = 294 AND artist_id <=> 359 AND year <=> '2005' AND award_name <=> '그래미상' AND notes <=> '마이클 틸슨 토마스 지휘, 말러 4번';

-- id 295 Pittsburgh Symphony Orchestra | 2018 그래미상 | 최우수 오케스트라 퍼포먼스 | Nominee
--   2018 은 후보가 아니라 수상.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1391583959 「[Recipients] |- ! scope="" row |2018 | Manfred Honeck conducting the Pittsburgh Symphony Orchestra | "Shostakovich: Symphony No. 5; Barber: Adagio" |」
UPDATE artist_awards SET ranking = 'Winner' WHERE id = 295 AND artist_id <=> 362 AND year <=> '2018' AND award_name <=> '그래미상' AND ranking <=> 'Nominee';

-- id 296 Toronto Symphony Orchestra | 1995 주노상 | 올해의 클래식 앨범 | Winner
--   1995 대편성 수상은 타펠무지크(바흐 브란덴부르크), 독주·실내악 수상은 에리카 굿먼. 목록상 토론토 심포니의 수상 연도는 2001(사라스테). 다른 해 수상이 더 있을 수 있어 운영자 확인 권장.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1346189841 「st Classical Album: Large Ensemble or Soloist(s) With Large Ensemble Accompaniment (2000–2002)] |- ! scope="row"|2001 | Toronto Symphony Orchestra with Jukka-Pe」
UPDATE artist_awards SET year = '2001' WHERE id = 296 AND artist_id <=> 363 AND year <=> '1995' AND award_name <=> '주노상';

-- id 299 Sergei Tarasov | 1995 시드니 국제 피아노 콩쿠르 1위 | None | None
--   표 줄은 「VI | 1996 | Sergey Tarasov」(스크립트가 해를 잘못 읽어 해 없이 찾음). 시드니 콩쿠르 6회는 1996. 연주자 문서도 「won the 1996 Sydney International Piano Competition」.
--   근거: https://en.wikipedia.org/w/index.php?oldid=1386193278 「|- | rowspan="12" style="text-align:center;"| VI | rowspan="12" style="text-align:center;"| 1996 | {{flagicon|Russia}} Sergey Tarasov | rowspan="12" | Warren Th」
UPDATE artist_awards SET year = '1996' WHERE id = 299 AND artist_id <=> 365 AND year <=> '1995' AND award_name <=> '시드니 국제 피아노 콩쿠르 1위';

-- 4. SQL 없음: 근거를 못 찾아 운영자 확인이 필요한 줄 (54줄)
-- id 30 Sumi Jo | 1993 황금 기사상 (Golden Knight Award): 한국어 문서는 「황금기러기상」(1993)으로 적음. 상 이름(황금 기사상/Golden Knight)이 다르고 공식 목록을 못 구해 확정 못 함. 이름을 「황금 기러기상」으로 고칠지 운영자 판단.
-- id 52 Hilary Hahn | 1995 에이버리 피셔 커리어 그랜트: 커리어 그랜트 수상자 명단에 이름은 있으나 해 표시가 없어 1995 는 확인 못 함.
-- id 57 Anne-Sophie Mutter | 2008 엘베 필하모니 음악상: 해당 상의 수상자 목록을 못 구했고 연주자 문서에도 언급 없음.
-- id 84 Valery Gergiev | 2005 러시아 인민 예술가: 러시아 인민 예술가 칭호는 연주자 문서 분류로 확인되나 수여 연도(2005)는 문서에 없음. 「최고 예술가 명예」 범주 이름도 모호.
-- id 95 Haydn Kwon | 2024 베르비에 페스티벌 아카데미 상: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요. (베르비에 아카데미 상은 국제 행사지만 목록 없음)
-- id 96 Minkyung Baek | 2022 윤이상 국제 음악 콩쿠르: 윤이상 콩쿠르 2022 입상자 표를 못 구했고 연주자 문서도 없음. 노트에도 「정보가 제한적」이라 적혀 있음.
-- id 97 Doori Na | 2020 한국음악협회 해외파견 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 98 Junchan Kim | 2021 더블린 국제 피아노 콩쿠르: 더블린 콩쿠르 2021 청소년 부문 목록을 못 구했고 연주자 문서 없음.
-- id 127 Jean-Efflam Bavouzet | 2014 BBC 뮤직 매거진 상: BBC 뮤직 매거진 상을 받았다는 언급만 있고 연도·음반은 없음. 수상 목록 문서 없음.
-- id 151 Gautier Capuçon | 2000 프랑크푸르트 유럽 문화상: 독일어 위키백과 「Europäischer Kulturpreis」 문서에 카퓌송·2000 기록 없음. 상 이름(프랑크푸르트 유럽 문화상)부터 불확실해 운영자 확인 필요.
-- id 157 Christian Thielemann | 2011 바그너 명예 훈장: 「바그너 명예 훈장」(2011)은 확인 못 함. 연주자 문서에 있는 바그너 관련 상은 2015 라이프치히 리하르트 바그너 상.
-- id 169 Kirill Petrenko | 2020 올해의 지휘자상: 「올해의 지휘자상」은 주최가 적혀 있지 않아(오페른벨트? 인터내셔널 오페라 어워드?) 대조할 목록을 정할 수 없음.
-- id 180 Maria Agresta | 2014 프랑코 아바티 상: 해당 상의 수상자 목록을 못 구했고 연주자 문서에도 언급 없음. 연주자 위키데이터도 없음.
-- id 186 Piotr Beczała | 2014 오페르베트만 (Kammersänger): 오스트리아 궁정가수 칭호는 문서 분류로 확인되나 연도(2014)는 확인 못 함. 상 이름 「오페르베트만」은 뜻 없는 표기라 「오스트리아 궁정가수」로 고치기 권장.
-- id 189 Sharon Bezaly | 2003 BBC 뮤직 매거진 어워드: BBC 뮤직 매거진 문서에 연도별 수상 목록이 없음. 연주자 문서에는 2002 에코 클래식 기악 연주자상과 BBC 라디오 3 신세대 아티스트(2006~08)만 있음.
-- id 206 Vienna Philharmonic Orchestra | 2002 빈 황금 훈장: 빈 필하모닉의 빈 시 훈장 수여를 확인할 목록·문서 언급이 없음.
-- id 208 London Symphony Orchestra | 2002 영국 왕실 지정: 「영국 왕실 지정」은 상이 아니라 후원 관계로 보이고 연도 근거도 없음. 수상 기록으로 둘지 운영자 판단.
-- id 218 Seoul Philharmonic Orchestra | 2011 BBC 뮤직 매거진 상: 후보(Nominee) 기록이라 BBC 뮤직 매거진 후보 목록이 필요하나 못 구함. 연주자 문서상 BBC 뮤직 매거진 상 수상은 진은숙 음반(현대 음악 부문).
-- id 219 Royal Philharmonic Orchestra | 2002 영국 왕실 지정: 「영국 왕실 지정」은 상이 아니라 후원 관계로 보이고 연도 근거도 없음. 수상 기록으로 둘지 운영자 판단.
-- id 222 St. Petersburg Philharmonic | 1990 명예 훈장: 「인민 예술가」는 개인 칭호라 악단 수상으로 맞지 않음. 노트상 레닌그라드 필 시절 수상이라 하나 근거 없음.
-- id 223 Czech Philharmonic | 2020 그라모폰 어워드: 그라모폰 후보(최종 후보) 명단을 못 구함. 체코 필은 2024 올해의 오케스트라·2010 오케스트라 부문 수상이 확인됨(목록). 2020 후보는 확인 못 함.
-- id 229 Hyungjun Kwon | 2019 중앙 음악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 230 Danny Koo | 2023 예술의전당 예술대상: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 231 Hyo-Sun Lim | 2001 에네스쿠 국제 콩쿠르: 2001 에네스쿠 피아노 2위는 마테이 바르가로 목록과 다름. 다만 임효선의 위키데이터·문서가 없어 동명이인·다른 부문 여부를 못 가림. 운영자 확인 필요.
-- id 236 Mischa Maisky | 1973 카사도 국제 첼로 콩쿠르: 카사도 콩쿠르(피렌체) 목록을 못 구했고 연주자 문서에 언급 없음.
-- id 247 Pavel Kolesnikov | 2012 호르헤 볼렛 국제 피아노 콩쿠르: 2012 에 받은 큰 상은 호넨스 콩쿠르. 호르헤 볼렛 콩쿠르 2012 우승은 확인 못 함 — 상 이름 착오일 가능성. 지우기 전 운영자 확인.
-- id 248 Pavel Kolesnikov | 2014 오픈 클래식 상: 해당 상의 수상자 목록을 못 구했고 연주자 문서에도 언급 없음.
-- id 249 Alexandra Dovgan | 2018 모스크바 국제 그랜드 피아노 콩쿠르: 모스크바 그랜드 피아노 콩쿠르 목록을 못 구했고 연주자 문서에 언급 없음.
-- id 254 David Hwang | 2001 동아 음악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 256 Hyun-Ah Song | 2010 이대웅 성악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 257 Taehyun Kim | 2017 금호 영 아티스트: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 258 Ji-Yoon Lee | 2018 중앙 음악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 259 Hee-Chul Bae | 1999 난파 음악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 260 Jinhee Kim | 2002 삼익-자일러 피아노 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 261 Taek Gi Lee | 2005 동아 음악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 262 Mun-Sung Kim | 2000 중앙 음악 콩쿠르: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 268 Truls Mørk | 2002 에디슨 어워드: 에디슨 상 문서에 클래식 부문 목록이 없음. 연주자 문서에도 언급 없음.
-- id 272 Michael Fabiano | 2014 비크투아르 드 라 뮤지크 클래식: 빅투아르 수상자 목록(프랑스어 위키백과)에 파비아노가 없고 「올해의 해외 아티스트」 부문도 목록에서 못 찾음. 부문 목록 자체가 없을 수 있어 반대 근거로 쓰지 않음. 연주자 문서에도 언급 없음 — 운영자 확인.
-- id 273 Javier Camarena | 2004 카를로스 모렐리 국제 성악 콩쿠르: 해당 상의 수상자 목록을 못 구했고 연주자 문서에도 언급 없음.
-- id 275 KBS Symphony Orchestra | 2006 한국음악상: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 276 Korean Symphony Orchestra | 2012 한국평론가협회 올해의 음악가상: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 277 Bucheon Philharmonic Orchestra | 2006 한국의 10대 연주단체 선정: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 278 Philharmonia Orchestra | 2023 그라모폰 어워드: 그라모폰 2023 후보 명단을 못 구함. 「다수 수상 경력 보유」는 근거 없는 문구.
-- id 283 Orchestra National de France | 2016 비크투아르 드 라 뮤지크 클래식: 빅투아르 「올해의 기악 앙상블」 목록이 2008 에서 끝나 2016 은 대조할 목록이 없음. 연주자 문서에도 언급 없음 — 운영자 확인.
-- id 287 NHK Symphony Orchestra | 2016 일본 레코드 아카데미상: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요.
-- id 288 Tokyo Metropolitan Symphony Orchestra | 2012 교향악단 연주 평가 1위: 국내(한국·일본) 상·콩쿠르로 위키백과 목록·연주자 문서가 없어 대조 못 함. 주최 측 공식 발표로 확인 필요. 「평가 1위」는 상이 아님.
-- id 292 China Philharmonic Orchestra | 2009 BBC 뮤직 매거진 상: 후보(Nominee) 기록이라 후보 목록이 필요하나 못 구함.
-- id 293 Shanghai Symphony Orchestra | 2018 그라모폰 어워드: 그라모폰 2018 후보 명단을 못 구함.
-- id 298 Sergei Tarasov | 1991 앨라배마 국제 피아노 콩쿠르 1위: 해당 상의 수상자 목록을 못 구했고 연주자 문서에도 언급 없음. (연주자 문서의 입상 이력에 앨라배마 없음)
-- id 303 Sergei Tarasov | 2000 바르샤바 작곡가 국제 콩쿠르 1위: 해당 상의 수상자 목록을 못 구했고 연주자 문서에도 언급 없음. 바르샤바 작곡가 콩쿠르는 피아니스트 수상과 맞지 않아 의심스러움.
-- id 304 Krystian Zimerman | 1973 루트비히 판 베토벤 국제 피아노 콩쿠르 우승: 1973 베토벤 콩쿠르(흐라데츠 크랄로베)는 목록을 못 구했고 영어·한국어 연주자 문서에 언급 없음.
-- id 312 Artur Rubinstein | 1910 안톤 루빈스타인 국제 콩쿠르: 1910 안톤 루빈시테인 콩쿠르 참가는 알려져 있으나 문서에 수상 기록이 없음.
-- id 315 Artur Rubinstein | 1971 프랑스 레지옹 도뇌르 훈장: 레지옹 도뇌르 그랑 오피시에는 확인되나 연도(1971)는 문서에 없음.
-- id 323 Vladimir Samoylovych Horowitz | 1972 영국 왕립 필하모닉 협회 금메달: RPS 금메달은 연주자 문서 분류로 확인되나 수여 연도(1972)는 확인 못 함.

-- 5. 선택 제안(주석 처리): 근거 URL 을 담을 칸이 없다.
--    source 는 VARCHAR(100) 이고 뜻도 출처 종류(Manual Entry)라
--    공식 사이트 URL 은 넘칠 수 있다.
--    채택하면 별도 additive migration 으로 추가한다.
-- ALTER TABLE artist_awards
--     ADD COLUMN evidence_url VARCHAR(500) NULL,
--     ADD COLUMN verified_at DATE NULL;
