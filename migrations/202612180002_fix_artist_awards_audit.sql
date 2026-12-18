-- 연주자 수상 기록 감사(2026-12-17)와 사용자 결정(2026-12-18)을 반영한다.
-- 자료·근거: seed_pipeline/curation/award-audit-2026-12-17/(REPORT.md, audit.jsonl 의 evidence_url·note).
-- 지우기 49줄 counter_evidence 20, duplicate 15, nominee 11, not_award 3, 고치기 87줄, 근거만 채우기 126줄.
-- 운영자 확인 줄(30, 247, 264, 272, 283, 296)과
--   「확인 못 함」 줄은 건드리지 않는다(사용자 결정으로 지우는 줄은 예외).
-- 지금 값이 감사 때(2026-12-17) 본 값과 같을 때만 바뀐다. 두 번 넣어도 같다.

-- 1. 지우기

-- id 56 Anne-Sophie Mutter | 2002 그래미상 | Winner
--   2002 실내악 수상은 앤젤레스 현악 사중주단(·크레머라타 발티카). 무터의 실내악 수상은 2000 하나뿐(줄 55 를 그것으로 고침). 슈만 실내악 수상 기록 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391067180
DELETE FROM artist_awards WHERE id = 56 AND artist_id <=> 211 AND year <=> '2002' AND award_name <=> '그래미상';

-- id 105 Piotr Anderszewski | 1990 리즈 국제 피아노 콩쿠르 | 4th Prize (기권)
--   1990 리즈 입상자 6명(피사로, 포그트, 르 사주, 소콜라이, 백혜선, 젤토노크)에 없음. 연주자 문서상 준결선에서 스스로 내려와 상을 받지 않음. 화제가 된 일화지 수상이 아님. 근거: https://en.wikipedia.org/w/index.php?oldid=1382280533
DELETE FROM artist_awards WHERE id = 105 AND artist_id <=> 251 AND year <=> '1990' AND award_name <=> '리즈 국제 피아노 콩쿠르';

-- id 119 Kit Armstrong | 2008 길모어 영 아티스트 상 | Recipient
--   2008 길모어 영 아티스트는 애덤 골카·레이철 나오미 구도. 역대 영 아티스트 목록에 킷 암스트롱 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1374375273
DELETE FROM artist_awards WHERE id = 119 AND artist_id <=> 258 AND year <=> '2008' AND award_name <=> '길모어 영 아티스트 상';

-- id 129 Leonidas Kavakos | 1985 시벨리우스 국제 바이올린 콩쿠르 | 1st Prize / Winner
--   같은 연주자의 줄 78 과 같은 수상
DELETE FROM artist_awards WHERE id = 129 AND artist_id <=> 264 AND year <=> '1985' AND award_name <=> '시벨리우스 국제 바이올린 콩쿠르';

-- id 130 Leonidas Kavakos | 1988 파가니니 국제 바이올린 콩쿠르 | 1st Prize / Winner
--   같은 연주자의 줄 79 과 같은 수상
DELETE FROM artist_awards WHERE id = 130 AND artist_id <=> 264 AND year <=> '1988' AND award_name <=> '파가니니 국제 바이올린 콩쿠르';

-- id 135 Itzhak Perlman | 1964 레번트릿 국제 콩쿠르 | 1st Prize / Winner
--   같은 연주자의 줄 80 과 같은 수상
DELETE FROM artist_awards WHERE id = 135 AND artist_id <=> 267 AND year <=> '1964' AND award_name <=> '레번트릿 국제 콩쿠르';

-- id 143 Daniel Hope | 2015 브리트 어워드 | Nominee
--   브리트 어워드 클래식 부문은 1982~1993 에만 있었고, 클래식 브리트도 2014~2017 엔 열리지 않아 2015 후보는 있을 수 없음. 연주자 문서에도 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1390612421
DELETE FROM artist_awards WHERE id = 143 AND artist_id <=> 270 AND year <=> '2015' AND award_name <=> '브리트 어워드';

-- id 158 Christian Thielemann | 2015 그람모폰 명예의 전당 | Inductee
--   그라모폰 명예의 전당 입회자 명단(첫 50명·이후 입회자)에 틸레만 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1329404899
DELETE FROM artist_awards WHERE id = 158 AND artist_id <=> 285 AND year <=> '2015' AND award_name <=> '그람모폰 명예의 전당';

-- id 159 Antonio Pappano | 2012 대영 제국 기사단 (KBE) | Recipient
--   같은 연주자의 줄 83 과 같은 수상
DELETE FROM artist_awards WHERE id = 159 AND artist_id <=> 286 AND year <=> '2012' AND award_name <=> '대영 제국 기사단 (KBE)';

-- id 166 Valery Gergiev | 2005 러시아 인민 예술가 | Recipient
--   같은 연주자의 줄 84 과 같은 수상
DELETE FROM artist_awards WHERE id = 166 AND artist_id <=> 289 AND year <=> '2005' AND award_name <=> '러시아 인민 예술가';

-- id 168 Riccardo Chailly | 2013 로열 필하모닉 협회 상 | Winner
--   2013 RPS 지휘자 상은 카라비츠. 역대 지휘자 상 목록에 샤이 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1386197045
DELETE FROM artist_awards WHERE id = 168 AND artist_id <=> 290 AND year <=> '2013' AND award_name <=> '로열 필하모닉 협회 상';

-- id 173 Diana Damrau | 2007 올리비에 상 | Winner
--   2007 올리비에 오페라 부문 수상자는 어맨다 루크로프트. 역대 수상·후보 목록에 담라우 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1386196802
DELETE FROM artist_awards WHERE id = 173 AND artist_id <=> 294 AND year <=> '2007' AND award_name <=> '올리비에 상';

-- id 174 Diana Damrau | 2008 바이에른 궁정 가수 | Appointed
--   같은 연주자의 줄 85 과 같은 수상
DELETE FROM artist_awards WHERE id = 174 AND artist_id <=> 294 AND year <=> '2008' AND award_name <=> '바이에른 궁정 가수';

-- id 175 Renée Fleming | 2013 그래미상 | Winner
--   같은 연주자의 줄 86 과 같은 수상
DELETE FROM artist_awards WHERE id = 175 AND artist_id <=> 295 AND year <=> '2013' AND award_name <=> '그래미상';

-- id 182 Jonas Kaufmann | 2013 오페르베트만 (Kammersänger) | Appointed
--   같은 연주자의 줄 87 과 같은 수상
DELETE FROM artist_awards WHERE id = 182 AND artist_id <=> 300 AND year <=> '2013' AND award_name <=> '오페르베트만 (Kammersänger)';

-- id 185 Juan Diego Flórez | 2007 페루 최고 영예 훈장 | Recipient
--   같은 연주자의 줄 88 과 같은 수상
DELETE FROM artist_awards WHERE id = 185 AND artist_id <=> 301 AND year <=> '2007' AND award_name <=> '페루 최고 영예 훈장';

-- id 187 Emmanuel Pahud | 1992 제네바 국제 음악 콩쿠르 | 1st Prize / Winner
--   같은 연주자의 줄 89 과 같은 수상
DELETE FROM artist_awards WHERE id = 187 AND artist_id <=> 305 AND year <=> '1992' AND award_name <=> '제네바 국제 음악 콩쿠르';

-- id 192 Sabine Meyer | 1990 에코 클래식 어워드 | Winner
--   같은 연주자의 줄 90 과 같은 수상
DELETE FROM artist_awards WHERE id = 192 AND artist_id <=> 309 AND year <=> '1990' AND award_name <=> '에코 클래식 어워드';

-- id 193 Vadym Kholodenko | 2013 반 클라이번 국제 피아노 콩쿠르 | Gold Medal / Winner
--   같은 연주자의 줄 91 과 같은 수상
DELETE FROM artist_awards WHERE id = 193 AND artist_id <=> 310 AND year <=> '2013' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르';

-- id 194 Beatrice Rana | 2013 반 클라이번 국제 피아노 콩쿠르 | Silver Medal / 2nd Prize
--   같은 연주자의 줄 92 과 같은 수상
DELETE FROM artist_awards WHERE id = 194 AND artist_id <=> 311 AND year <=> '2013' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르';

-- id 195 Beatrice Rana | 2011 몬트리올 국제 음악 콩쿠르 | 1st Prize / Winner
--   같은 연주자의 줄 93 과 같은 수상
DELETE FROM artist_awards WHERE id = 195 AND artist_id <=> 311 AND year <=> '2011' AND award_name <=> '몬트리올 국제 음악 콩쿠르';

-- id 196 Haochen Zhang | 2009 반 클라이번 국제 피아노 콩쿠르 | Gold Medal / 1st Prize (공동)
--   같은 연주자의 줄 94 과 같은 수상
DELETE FROM artist_awards WHERE id = 196 AND artist_id <=> 312 AND year <=> '2009' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르';

-- id 205 Vienna Philharmonic Orchestra | 2018 그래미상 | Nominee
--   2018 오케스트라 부문 수상·후보 명단(호넥, 랑그레, 슬래트킨, 틸슨 토머스, 벤스케)에 빈 필 없음. 「다수 노미네이트 및 수상」 근거 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 205 AND artist_id <=> 319 AND year <=> '2018' AND award_name <=> '그래미상';

-- id 209 Royal Concertgebouw Orchestra | 2010 그래미상 | Winner
--   2010 수상자는 레바인/보스턴. 콘세르트헤바우는 오케스트라 부문 후보(1999·2011·2017)만 있고 수상 없음. 하이팅크 말러 9번 수상 기록 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 209 AND artist_id <=> 321 AND year <=> '2010' AND award_name <=> '그래미상';

-- id 216 Dresden Staatskapelle | 1998 그래미상 | Nominee
--   1998 오케스트라 부문 후보 명단에 드레스덴 슈타츠카펠레 없음. 오케스트라 부문 수상·후보 기록 자체가 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 216 AND artist_id <=> 326 AND year <=> '1998' AND award_name <=> '그래미상';

-- id 220 Munich Philharmonic | 2023 오푸스 클래식 어워드 | Winner
--   2023 올해의 앙상블/오케스트라는 빈 필·작센 관악 필하모니. 뮌헨 필 수상 기록 없음. 근거: https://de.wikipedia.org/w/index.php?oldid=271905018
DELETE FROM artist_awards WHERE id = 220 AND artist_id <=> 340 AND year <=> '2023' AND award_name <=> '오푸스 클래식 어워드';

-- id 221 NDR Elbphilharmonie Orchestra | 2018 그라모폰 어워드 | Winner
--   2018 오케스트라 부문 수상은 로트/레 시에클. NDR 엘프필하모니 수상 기록 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1388511173
DELETE FROM artist_awards WHERE id = 221 AND artist_id <=> 342 AND year <=> '2018' AND award_name <=> '그라모폰 어워드';

-- id 228 Montreal Symphony Orchestra | 1991 그래미상 | Nominee
--   1991 오케스트라 부문 후보 명단에 몬트리올 없음(후보는 1988·1990). 몬트리올 수상은 1996 클래식 앨범(트로이 사람들)·2000 협연(아르헤리치). 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 228 AND artist_id <=> 364 AND year <=> '1991' AND award_name <=> '그래미상';

-- id 271 Michael Fabiano | 2009 도밍고 오페랄리아 국제 성악 콩쿠르 | 1st Prize / Winner
--   오페랄리아 역대 수상자 목록 어디에도 파비아노 없음(2009 1위는 노비코바·쿠드랴). 근거: https://en.wikipedia.org/w/index.php?oldid=1389715674
DELETE FROM artist_awards WHERE id = 271 AND artist_id <=> 303 AND year <=> '2009' AND award_name <=> '도밍고 오페랄리아 국제 성악 콩쿠르';

-- id 279 Philharmonia Orchestra | 1991 그래미상 | Winner
--   1991 수상은 번스타인/시카고. 필하모니아는 오케스트라 부문 후보만 있고 수상 없음. 줄리니 브루크너 8번 수상 기록 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 279 AND artist_id <=> 338 AND year <=> '1991' AND award_name <=> '그래미상';

-- id 281 WDR Symphony Orchestra | 2017 에코 클래식 어워드 | Winner
--   2017 올해의 앙상블/오케스트라는 보스턴 심포니·RIAS 실내합창단·빈 피아노 트리오. WDR 교향악단 수상 없음. 근거: https://de.wikipedia.org/w/index.php?oldid=272664264
DELETE FROM artist_awards WHERE id = 281 AND artist_id <=> 341 AND year <=> '2017' AND award_name <=> '에코 클래식 어워드';

-- id 284 Mariinsky Theatre Orchestra | 2017 그래미상 | Winner
--   2017 오페라 수상은 콘론. 마린스키(키로프)는 오페라 부문 후보(1994~2001)만 있고 수상 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391645397
DELETE FROM artist_awards WHERE id = 284 AND artist_id <=> 346 AND year <=> '2017' AND award_name <=> '그래미상';

-- id 285 Accademia Nazionale di Santa Cecilia | 2010 그래미상 | Nominee
--   2010 오케스트라 부문 후보 명단에 산타 체칠리아 없음. 오케스트라 부문 후보 기록 자체가 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 285 AND artist_id <=> 347 AND year <=> '2010' AND award_name <=> '그래미상';

-- id 286 Oslo Philharmonic | 1992 그래미상 | Nominee
--   1992 오케스트라 부문 후보 명단에 오슬로 필 없음. 근거: https://en.wikipedia.org/w/index.php?oldid=1391583959
DELETE FROM artist_awards WHERE id = 286 AND artist_id <=> 349 AND year <=> '1992' AND award_name <=> '그래미상';

-- id 300 Sergei Tarasov | 1996 하마마쓰 국제 피아노 콩쿠르 1위 | None
--   하마마쓰 콩쿠르는 1991·1994·1997… 3년마다 열려 1996 회차가 없고, 역대 1위 명단에 타라소프 없음. 연주자 문서상 1996 우승은 시드니 콩쿠르(줄 299). 근거: https://en.wikipedia.org/w/index.php?oldid=1329732747
DELETE FROM artist_awards WHERE id = 300 AND artist_id <=> 365 AND year <=> '1996' AND award_name <=> '하마마쓰 국제 피아노 콩쿠르 1위';

-- id 33 Lang Lang | 2007 그래미상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 33 AND artist_id <=> 200 AND year <=> '2007' AND award_name <=> '그래미상' AND ranking <=> 'Nominee';

-- id 111 Marc-André Hamelin | 2004 그래미상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 111 AND artist_id <=> 253 AND year <=> '2004' AND award_name <=> '그래미상' AND ranking <=> 'Nominee';

-- id 118 Jan Lisiecki | 2013 주노상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 118 AND artist_id <=> 257 AND year <=> '2013' AND award_name <=> '주노상' AND ranking <=> 'Nominee';

-- id 181 Jonas Kaufmann | 2014 그래미상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 181 AND artist_id <=> 300 AND year <=> '2014' AND award_name <=> '그래미상' AND ranking <=> 'Nominee';

-- id 218 Seoul Philharmonic Orchestra | 2011 BBC 뮤직 매거진 상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 218 AND artist_id <=> 328 AND year <=> '2011' AND award_name <=> 'BBC 뮤직 매거진 상' AND ranking <=> 'Nominee';

-- id 223 Czech Philharmonic | 2020 그라모폰 어워드 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 223 AND artist_id <=> 348 AND year <=> '2020' AND award_name <=> '그라모폰 어워드' AND ranking <=> 'Nominee';

-- id 278 Philharmonia Orchestra | 2023 그라모폰 어워드 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 278 AND artist_id <=> 338 AND year <=> '2023' AND award_name <=> '그라모폰 어워드' AND ranking <=> 'Nominee';

-- id 282 Orchestre de Paris | 2008 그래미상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 282 AND artist_id <=> 343 AND year <=> '2008' AND award_name <=> '그래미상' AND ranking <=> 'Nominee';

-- id 290 Singapore Symphony Orchestra | 2023 그라모폰 어워드 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 290 AND artist_id <=> 353 AND year <=> '2023' AND award_name <=> '그라모폰 어워드' AND ranking <=> 'Nominee';

-- id 292 China Philharmonic Orchestra | 2009 BBC 뮤직 매거진 상 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 292 AND artist_id <=> 355 AND year <=> '2009' AND award_name <=> 'BBC 뮤직 매거진 상' AND ranking <=> 'Nominee';

-- id 293 Shanghai Symphony Orchestra | 2018 그라모폰 어워드 | Nominee
--   후보 기록(사용자 결정: 후보는 두지 않음)
DELETE FROM artist_awards WHERE id = 293 AND artist_id <=> 356 AND year <=> '2018' AND award_name <=> '그라모폰 어워드' AND ranking <=> 'Nominee';

-- id 208 London Symphony Orchestra | 2002 영국 왕실 지정 | Recipient
--   상이 아닌 기록: 영국 왕실 후원
DELETE FROM artist_awards WHERE id = 208 AND artist_id <=> 320 AND year <=> '2002' AND award_name <=> '영국 왕실 지정' AND category <=> 'Royal Patronage';

-- id 210 Royal Concertgebouw Orchestra | 2008 그라모폰 어워드 | Winner
--   상이 아닌 기록: 그라모폰 평론가 선정 세계 오케스트라 순위
DELETE FROM artist_awards WHERE id = 210 AND artist_id <=> 321 AND year <=> '2008' AND award_name <=> '그라모폰 어워드' AND category <=> '올해의 오케스트라';

-- id 219 Royal Philharmonic Orchestra | 2002 영국 왕실 지정 | Recipient
--   상이 아닌 기록: 영국 왕실 후원
DELETE FROM artist_awards WHERE id = 219 AND artist_id <=> 337 AND year <=> '2002' AND award_name <=> '영국 왕실 지정' AND category <=> 'Royal Patronage';

-- 2. 고치기 (고친 줄에 근거도 같이 넣는다)

-- id 15 Sunwook Kim | 2004 클라라 하스킬 국제 피아노 콩쿠르 | 3rd Prize
--   2005 우승. 2004 회차·3위 기록 없음(2005 결선 진출자는 피에몬테시·발리시).
UPDATE artist_awards SET year = '2005', ranking = '1st Prize / Winner', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1368358870', verified_at = '2026-12-17' WHERE id = 15 AND artist_id <=> 188 AND year <=> '2004' AND award_name <=> '클라라 하스킬 국제 피아노 콩쿠르' AND ranking <=> '3rd Prize';

-- id 18 Yeol Eum Son | 2005 비오티 국제 콩쿠르 | 1st Prize / Winner
--   비오티 콩쿠르 1위는 2002. 2005 1위는 가노 미즈카.
UPDATE artist_awards SET year = '2002', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1381652664', verified_at = '2026-12-17' WHERE id = 18 AND artist_id <=> 189 AND year <=> '2005' AND award_name <=> '비오티 국제 콩쿠르';

-- id 21 Bomsori Kim | 2013 뮌헨 ARD 국제 음악 콩쿠르 | 1st Prize (공동)
--   2013 바이올린 1위 없음, 2위 공동(김봄소리·크리스텔 리). 「1위 공동」은 틀림.
UPDATE artist_awards SET ranking = '2nd Prize (공동, 1위 없음)', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272960877', verified_at = '2026-12-17' WHERE id = 21 AND artist_id <=> 190 AND year <=> '2013' AND award_name <=> '뮌헨 ARD 국제 음악 콩쿠르' AND ranking <=> '1st Prize (공동)';

-- id 23 Clara-Jumi Kang | 2009 센다이 국제 음악 콩쿠르 | 1st Prize / Winner
--   센다이 바이올린 1위는 2010. 2009 회차 없음.
UPDATE artist_awards SET year = '2010', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386190923', verified_at = '2026-12-17' WHERE id = 23 AND artist_id <=> 191 AND year <=> '2009' AND award_name <=> '센다이 국제 음악 콩쿠르';

-- id 31 Sumi Jo | 1992 그래미상 | Winner
--   1993 시상식(제35회)에서 솔티의 「그림자 없는 여인」으로 수상. DB 1992 는 시상식 해가 아님.
UPDATE artist_awards SET year = '1993', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391645397', verified_at = '2026-12-17' WHERE id = 31 AND artist_id <=> 199 AND year <=> '1992' AND award_name <=> '그래미상';

-- id 39 Daniil Trifonov | 2017 그래미상 | Winner
--   「Transcendental」은 2018 시상식 수상.
UPDATE artist_awards SET year = '2018', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386205787', verified_at = '2026-12-17' WHERE id = 39 AND artist_id <=> 202 AND year <=> '2017' AND award_name <=> '그래미상';

-- id 41 Martha Argerich | 2005 그래미상 | Winner
--   연도·부문은 맞음. 「Martha Argerich and Friends」 는 2018 후보작이고 수상작이 아님.
UPDATE artist_awards SET notes = '미하일 플레트뇨프와 함께, 프로코피예프(플레트뇨프 편곡) 「신데렐라」 모음곡·라벨 「어미 거위」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391067180', verified_at = '2026-12-17' WHERE id = 41 AND artist_id <=> 204 AND year <=> '2005' AND award_name <=> '그래미상' AND notes <=> '앨범 "Martha Argerich and Friends"';

-- id 42 Martha Argerich | 2000 그래미상 | Winner
--   연도·부문은 맞음. 바흐 잉글리시 모음곡은 쉬프(1990)·페라이아(1999·2000)의 수상작.
UPDATE artist_awards SET notes = '프로코피예프 피아노 협주곡 1·3번, 버르토크 피아노 협주곡 3번 (뒤투아, 몬트리올 심포니)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 42 AND artist_id <=> 204 AND year <=> '2000' AND award_name <=> '그래미상' AND notes <=> '바흐 잉글리시 스위트';

-- id 44 Evgeny Kissin | 2009 그래미상 | Winner
--   2009 수상 없음. 실제 수상은 2006(독주, 스크랴빈·메트너·스트라빈스키)과 2010(협연, 프로코피예프). 「Kissin Plays Chopin」 수상 기록 없음. 가까운 2010 으로 제안.
UPDATE artist_awards SET year = '2010', notes = '프로코피예프 피아노 협주곡 2·3번 (아시케나지, 필하모니아)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 44 AND artist_id <=> 206 AND year <=> '2009' AND award_name <=> '그래미상' AND notes <=> '앨범 "Kissin Plays Chopin"';

-- id 47 András Schiff | 1989 그래미상 | Winner
--   바흐 잉글리시 모음곡은 1990 시상식 수상.
UPDATE artist_awards SET year = '1990', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391062332', verified_at = '2026-12-17' WHERE id = 47 AND artist_id <=> 208 AND year <=> '1989' AND award_name <=> '그래미상';

-- id 53 Joshua Bell | 1993 그래미상 | Winner
--   1993 실내악 부문 수상 기록 없음. 조슈아 벨의 그래미 수상은 2001 모 협주곡 하나.
UPDATE artist_awards SET year = '2001', category = '최우수 기악 솔로 퍼포먼스', notes = '모: 바이올린 협주곡 (노링턴, 런던 필하모닉)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 53 AND artist_id <=> 210 AND year <=> '1993' AND award_name <=> '그래미상' AND category <=> '최우수 실내악 퍼포먼스' AND notes <=> '버르토크 외 실내악';

-- id 55 Anne-Sophie Mutter | 2000 그래미상 | Winner
--   2000 수상은 실내악 부문. 드보르자크 협주곡 수상 기록 없음. 독주(협연) 수상은 1994·1999·2005.
UPDATE artist_awards SET category = '최우수 실내악 퍼포먼스', notes = '램버트 오키스와 함께, 베토벤 바이올린 소나타 전곡', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391067180', verified_at = '2026-12-17' WHERE id = 55 AND artist_id <=> 211 AND year <=> '2000' AND award_name <=> '그래미상' AND category <=> '최우수 기악 솔로' AND notes <=> '드보르자크 협주곡';

-- id 61 Maxim Vengerov | 2004 그래미상 | Winner
--   수상은 맞음. notes 「브리튼, 윌튼, 월튼」 표기만 정리.
UPDATE artist_awards SET notes = '브리튼 바이올린 협주곡·월튼 비올라 협주곡 (로스트로포비치, 런던 심포니)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 61 AND artist_id <=> 214 AND year <=> '2004' AND award_name <=> '그래미상' AND notes <=> '브리튼, 윌튼, 월튼 협주곡';

-- id 62 Yo-Yo Ma | 1978 레번트릿 국제 콩쿠르 | 1st Prize / Winner
--   1978 레번트릿 수상자는 미첼 스턴(바이올린)이고 요요 마는 없음. 같은 1978 에 요요 마가 받은 상은 에이버리 피셔 상(연주자 문서도 「1978: Avery Fisher Prize」). 상 이름이 바뀌어 들어간 것으로 보고 고치는 안.
UPDATE artist_awards SET award_name = '에이버리 피셔 상', award_name_en = 'Avery Fisher Prize', award_type = 'Industry Award', organization = 'Lincoln Center for the Performing Arts', category = '최고 예술가상', ranking = 'Winner', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386193052', verified_at = '2026-12-17' WHERE id = 62 AND artist_id <=> 215 AND year <=> '1978' AND award_name <=> '레번트릿 국제 콩쿠르' AND award_name_en <=> 'Leventritt International Competition' AND award_type <=> 'Competition' AND organization <=> 'Leventritt Competition' AND category <=> 'Cello' AND ranking <=> '1st Prize / Winner';

-- id 63 Yo-Yo Ma | 1985 그래미상 | Winner
--   액스와의 실내악 수상은 1986·1987·2022. 1985 수상은 바흐 무반주 모음곡(독주 부문).
UPDATE artist_awards SET year = '1986', notes = '에마누엘 액스와 함께, 브람스 첼로 소나타 1·2번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391067180', verified_at = '2026-12-17' WHERE id = 63 AND artist_id <=> 215 AND year <=> '1985' AND award_name <=> '그래미상' AND notes <=> '요요 마 & 엠마뉴엘 액스';

-- id 64 Yo-Yo Ma | 2021 그래미상 | Winner
--   2021 이 부문 수상자는 리처드 오닐. 「Three Cello Concertos」 수상 기록 없음. 이 부문 요요 마 수상은 2026 쇼스타코비치.
UPDATE artist_awards SET year = '2026', notes = '쇼스타코비치 첼로 협주곡 1·2번 (넬손스)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386205787', verified_at = '2026-12-17' WHERE id = 64 AND artist_id <=> 215 AND year <=> '2021' AND award_name <=> '그래미상' AND notes <=> '앨범 "Three Cello Concertos"';

-- id 65 Yo-Yo Ma | 2001 미국 예술 과학 아카데미 | Elected
--   미국 예술 과학 아카데미 회원 선출은 1993.
UPDATE artist_awards SET year = '1993', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389198670', verified_at = '2026-12-17' WHERE id = 65 AND artist_id <=> 215 AND year <=> '2001' AND award_name <=> '미국 예술 과학 아카데미';

-- id 66 Simon Rattle | 2016 그래미상 | Winner
--   2016 오케스트라 부문 수상자는 넬손스/보스턴. 래틀의 이 부문 수상은 2001 말러 10번 하나. 시벨리우스 전집 수상 기록 없음.
UPDATE artist_awards SET year = '2001', notes = '베를린 필하모닉, 말러 교향곡 10번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 66 AND artist_id <=> 220 AND year <=> '2016' AND award_name <=> '그래미상' AND notes <=> '시벨리우스 교향곡 전집';

-- id 67 Simon Rattle | 2003 그래미상 | Winner
--   2003 합창 부문 수상자는 로버트 스파노. 래틀 합창 부문 수상은 2008(브람스)·2009(스트라빈스키 시편 교향곡).
UPDATE artist_awards SET year = '2008', notes = '브람스 「독일 레퀴엠」 (베를린 필하모닉, 베를린 방송합창단)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390917488', verified_at = '2026-12-17' WHERE id = 67 AND artist_id <=> 220 AND year <=> '2003' AND award_name <=> '그래미상' AND notes <=> '말러 교향곡 2번';

-- id 68 Simon Rattle | 2005 대영 제국 기사단 (KBE) | Recipient
--   래틀은 KBE 가 아니라 1994 기사 작위(Knight Bachelor). 1987 CBE. 2005 서훈 기록 없음.
UPDATE artist_awards SET year = '1994', award_name = '기사 작위 (Knight Bachelor)', award_name_en = 'Knight Bachelor', category = 'Knight Bachelor', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384240121', verified_at = '2026-12-17' WHERE id = 68 AND artist_id <=> 220 AND year <=> '2005' AND award_name <=> '대영 제국 기사단 (KBE)' AND award_name_en <=> 'Knight Commander of the Order of the British Empire (KBE)' AND category <=> 'Knight Commander';

-- id 70 Boris Giltburg | 2020 오푸스 클래식 어워드 | Winner
--   오푸스 클래식 독주 음반 부문 수상은 2018(첫 해). 2020 수상 기록 없음.
UPDATE artist_awards SET year = '2018', notes = '라흐마니노프 피아노 협주곡 2번·회화적 연습곡 op.33 (프리에토, 로열 스코티시 내셔널 오케스트라)', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=271905018', verified_at = '2026-12-17' WHERE id = 70 AND artist_id <=> 223 AND year <=> '2020' AND award_name <=> '오푸스 클래식 어워드' AND notes <=> NULL;

-- id 76 Myung-Whun Chung | 1995 레지옹 도뇌르 훈장 | Recipient
--   레지옹 도뇌르는 1992(파리 오페라 공로). 1995 는 빅투아르 3관왕.
UPDATE artist_awards SET year = '1992', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1375624178', verified_at = '2026-12-17' WHERE id = 76 AND artist_id <=> 235 AND year <=> '1995' AND award_name <=> '레지옹 도뇌르 훈장';

-- id 81 Itzhak Perlman | 1981 그래미상 | Winner
--   연도·부문은 맞음(1981 독주 부문 3개: 베르크·스트라빈스키, 브람스 2중 협주곡, Spanish Album). 스턴과의 바흐 2중 협주곡 수상 기록 없음.
UPDATE artist_awards SET notes = '베르크·스트라빈스키 바이올린 협주곡 (오자와, 보스턴 심포니)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 81 AND artist_id <=> 267 AND year <=> '1981' AND award_name <=> '그래미상' AND notes <=> '아이작 스턴과 함께 (바흐 두 대의 바이올린을 위한 협주곡)';

-- id 82 Itzhak Perlman | 2008 그래미상 | Winner
--   2008 독주 부문 수상 없음(2008 은 평생 공로상 해). 미국 작품 앨범 수상은 1996.
UPDATE artist_awards SET year = '1996', notes = 'The American Album (번스타인·바버·포스, 오자와, 보스턴 심포니)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 82 AND artist_id <=> 267 AND year <=> '2008' AND award_name <=> '그래미상' AND notes <=> '미국 협주곡';

-- id 83 Antonio Pappano | 2012 대영 제국 기사단 (KBE) | Recipient
--   2012 기사 작위는 맞으나 KBE(대영 제국 훈장 2등급)가 아니라 Knight Bachelor(연주자 문서 분류 「Knights Bachelor」).
UPDATE artist_awards SET award_name = '기사 작위 (Knight Bachelor)', award_name_en = 'Knight Bachelor', category = 'Knight Bachelor', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1376809409', verified_at = '2026-12-17' WHERE id = 83 AND artist_id <=> 286 AND year <=> '2012' AND award_name <=> '대영 제국 기사단 (KBE)' AND award_name_en <=> 'Knight Commander of the Order of the British Empire (KBE)' AND category <=> 'Knight Commander';

-- id 85 Diana Damrau | 2008 바이에른 궁정 가수 | Appointed
--   바이에른 궁정가수 임명은 2007.
UPDATE artist_awards SET year = '2007', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390274361', verified_at = '2026-12-17' WHERE id = 85 AND artist_id <=> 294 AND year <=> '2008' AND award_name <=> '바이에른 궁정 가수';

-- id 90 Sabine Meyer | 1990 에코 클래식 어워드 | Winner
--   에코 클래식은 1994 에 처음 열려 1990 수상은 있을 수 없음. 올해의 기악 연주자 수상은 1994·1996·2000·2003. 가장 이른 1994 로 제안.
UPDATE artist_awards SET year = '1994', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 90 AND artist_id <=> 309 AND year <=> '1990' AND award_name <=> '에코 클래식 어워드';

-- id 101 Igor Levit | 2020 길모어 아티스트 상 | Winner
--   길모어 아티스트 상은 2018. 2020 수상 기록 없음.
UPDATE artist_awards SET year = '2018', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1374375273', verified_at = '2026-12-17' WHERE id = 101 AND artist_id <=> 249 AND year <=> '2020' AND award_name <=> '길모어 아티스트 상';

-- id 103 Murray Perahia | 1989 그래미상 | Winner
--   1989 수상은 실내악 부문.
UPDATE artist_awards SET category = '최우수 실내악 퍼포먼스', notes = '숄티·코크힐·글레니와 함께, 버르토크 두 대의 피아노와 타악기를 위한 소나타', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391067180', verified_at = '2026-12-17' WHERE id = 103 AND artist_id <=> 250 AND year <=> '1989' AND award_name <=> '그래미상' AND category <=> '최우수 기악 솔로 퍼포먼스' AND notes <=> '바르토크 소나타 외';

-- id 110 Radu Lupu | 1995 그래미상 | Winner
--   슈베르트 소나타 앨범은 1996 시상식 수상.
UPDATE artist_awards SET year = '1996', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391062332', verified_at = '2026-12-17' WHERE id = 110 AND artist_id <=> 252 AND year <=> '1995' AND award_name <=> '그래미상';

-- id 115 Alexander Melnikov | 2011 영국 그라모폰상 | Winner
--   그라모폰 2011 기악 부문 수상자는 페라이아(브람스). 멜니코프의 쇼스타코비치 전주곡과 푸가는 BBC 뮤직 매거진 상 수상작. 연도 2011 은 BBC 목록으로 다시 확인 필요.
UPDATE artist_awards SET award_name = 'BBC 뮤직 매거진 어워드', award_name_en = 'BBC Music Magazine Awards', organization = 'BBC Music Magazine', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1361463914', verified_at = '2026-12-17' WHERE id = 115 AND artist_id <=> 255 AND year <=> '2011' AND award_name <=> '영국 그라모폰상' AND award_name_en <=> 'UK Gramophone Award' AND organization <=> 'Gramophone';

-- id 117 Víkingur Ólafsson | 2019 에코 클래식 어워드 | Winner
--   에코 클래식은 2018 에 없어져 2019 수상은 있을 수 없음. 2019 바흐 앨범은 후속 상인 오푸스 클래식 수상(2020 「Debussy Rameau」도).
UPDATE artist_awards SET award_name = '오푸스 클래식 어워드', award_name_en = 'Opus Klassik', organization = 'Opus Klassik', category = '올해의 독주 음반 (피아노)', notes = '「Johann Sebastian Bach」 앨범', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=271905018', verified_at = '2026-12-17' WHERE id = 117 AND artist_id <=> 256 AND year <=> '2019' AND award_name <=> '에코 클래식 어워드' AND award_name_en <=> 'Echo Klassik Award' AND organization <=> 'Echo Klassik' AND category <=> '올해의 기악 솔로' AND notes <=> '바흐 리워크 앨범';

-- id 121 Paul Lewis | 2004 그라모폰 어워드 | Winner
--   2004 수상 기록 없음. 베토벤 소나타 4집이 2008 올해의 음반·기악 부문 수상.
UPDATE artist_awards SET year = '2008', notes = '베토벤 피아노 소나타 4집 (기악 부문 겸 올해의 음반)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 121 AND artist_id <=> 260 AND year <=> '2004' AND award_name <=> '그라모폰 어워드' AND notes <=> '베토벤 소나타';

-- id 122 Paul Lewis | 1994 런던 국제 피아노 콩쿠르 | 4th Prize
--   1994 런던 (월드) 피아노 콩쿠르 2위. 4위는 틀림.
UPDATE artist_awards SET ranking = '2nd Prize', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1387935650', verified_at = '2026-12-17' WHERE id = 122 AND artist_id <=> 260 AND year <=> '1994' AND award_name <=> '런던 국제 피아노 콩쿠르' AND ranking <=> '4th Prize';

-- id 124 Stephen Hough | 2011 맥아더 펠로우십 | Recipient
--   
UPDATE artist_awards SET year = '2001', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390819209', verified_at = '2026-12-17' WHERE id = 124 AND artist_id <=> 261 AND year <=> '2011' AND award_name <=> '맥아더 펠로우십';

-- id 125 Stephen Hough | 2016 대영 제국 기사단 (CBE) | Recipient
--   CBE 는 2014. 2022 에는 기사 작위(Knight Bachelor)를 받음.
UPDATE artist_awards SET year = '2014', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390042356', verified_at = '2026-12-17' WHERE id = 125 AND artist_id <=> 261 AND year <=> '2016' AND award_name <=> '대영 제국 기사단 (CBE)';

-- id 134 Midori Goto | 2021 케네디 센터 명예상 | Recipient
--   제43회(2020년도) 수상자. 시상식이 2021년 5월로 미뤄졌을 뿐 공식 연도는 2020.
UPDATE artist_awards SET year = '2020', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390338718', verified_at = '2026-12-17' WHERE id = 134 AND artist_id <=> 266 AND year <=> '2021' AND award_name <=> '케네디 센터 명예상';

-- id 137 Itzhak Perlman | 2016 그래미상 | Recipient
--   평생 공로상은 2008.
UPDATE artist_awards SET year = '2008', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386187674', verified_at = '2026-12-17' WHERE id = 137 AND artist_id <=> 267 AND year <=> '2016' AND award_name <=> '그래미상';

-- id 139 James Ehnes | 2021 그래미상 | Winner
--   2021 수상자는 리처드 오닐. 이자이 소나타 수상 기록 없음. 에인스 수상은 2008·2019.
UPDATE artist_awards SET year = '2019', notes = '커니스: 바이올린 협주곡 (모를로)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386205787', verified_at = '2026-12-17' WHERE id = 139 AND artist_id <=> 268 AND year <=> '2021' AND award_name <=> '그래미상' AND notes <=> '아이자이: 무반주 바이올린 소나타';

-- id 141 Jennifer Koh | 2016 에이버리 피셔 상 | Winner
--   에이버리 피셔 상(Prize) 목록에 고 없음. 받은 것은 1995 커리어 그랜트.
UPDATE artist_awards SET year = '1995', award_name = '에이버리 피셔 커리어 그랜트', award_name_en = 'Avery Fisher Career Grant', category = '커리어 개발', ranking = 'Recipient', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383466740', verified_at = '2026-12-17' WHERE id = 141 AND artist_id <=> 269 AND year <=> '2016' AND award_name <=> '에이버리 피셔 상' AND award_name_en <=> 'Avery Fisher Prize' AND category <=> '최고 예술가상' AND ranking <=> 'Winner';

-- id 145 Baiba Skride | 2001 퀸 엘리자베스 콩쿠르 | 2nd Prize
--   2001 바이올린 1위(우승). 2위는 캄 닝.
UPDATE artist_awards SET ranking = '1st Prize / Winner', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372030986', verified_at = '2026-12-17' WHERE id = 145 AND artist_id <=> 272 AND year <=> '2001' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND ranking <=> '2nd Prize';

-- id 147 Augustin Hadelich | 2016 그래미상 | Winner
--   연도·부문은 맞음. 수상작은 뒤티외 협주곡이며 드보르자크·브람스 협주곡이 아님.
UPDATE artist_awards SET notes = '뒤티외: 바이올린 협주곡 「꿈의 나무」 (모를로)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386205787', verified_at = '2026-12-17' WHERE id = 147 AND artist_id <=> 273 AND year <=> '2016' AND award_name <=> '그래미상' AND notes <=> '드보르자크, 브람스 협주곡';

-- id 153 Sheku Kanneh-Mason | 2020 브리트 어워드 | Winner
--   브리트 어워드 클래식 부문은 1982~1993 에만 있었음. 받은 상은 2018 클래식 브리트(남성 아티스트·비평가상).
UPDATE artist_awards SET year = '2018', award_name = '클래식 브리트 어워드', award_name_en = 'Classic BRIT Awards', category = '올해의 남성 아티스트', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386417625', verified_at = '2026-12-17' WHERE id = 153 AND artist_id <=> 279 AND year <=> '2020' AND award_name <=> '브리트 어워드' AND award_name_en <=> 'BRIT Award' AND category <=> '최우수 클래식 아티스트';

-- id 154 Jean-Guihen Queyras | 1998 뮌헨 ARD 국제 음악 콩쿠르 | 1st Prize / Winner
--   ARD 콩쿠르 수상은 1986 첼로 3위뿐. 1998 1위 기록 없음.
UPDATE artist_awards SET year = '1986', ranking = '3rd Prize', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272960877', verified_at = '2026-12-17' WHERE id = 154 AND artist_id <=> 280 AND year <=> '1998' AND award_name <=> '뮌헨 ARD 국제 음악 콩쿠르' AND ranking <=> '1st Prize / Winner';

-- id 160 Antonio Pappano | 2009 로열 필하모닉 협회 상 | Winner
--   RPS 지휘자 상은 2005. 2009 수상자는 게르기예프.
UPDATE artist_awards SET year = '2005', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386197045', verified_at = '2026-12-17' WHERE id = 160 AND artist_id <=> 286 AND year <=> '2009' AND award_name <=> '로열 필하모닉 협회 상';

-- id 161 Antonio Pappano | 2003 그래미상 | Winner
--   2003 오페라 수상은 바렌보임 「탄호이저」. 파파노는 오페라 부문 수상이 없고(후보 2002·2011·2012·2017), 반주자로 2016·2017 보컬 앨범 수상. 지우기도 가능.
UPDATE artist_awards SET year = '2016', category = '최우수 클래식 솔로 보컬 앨범', notes = '조이스 디도나토 반주, 「Joyce & Tony - Live from Wigmore Hall」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390919824', verified_at = '2026-12-17' WHERE id = 161 AND artist_id <=> 286 AND year <=> '2003' AND award_name <=> '그래미상' AND category <=> '최우수 오페라 레코딩' AND notes <=> '바그너: 트리스탄과 이졸데';

-- id 162 Iván Fischer | 2018 로열 필하모닉 협회 상 | Winner
--   RPS 지휘자 상은 2011. 2018 수상자는 유롭스키.
UPDATE artist_awards SET year = '2011', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386197045', verified_at = '2026-12-17' WHERE id = 162 AND artist_id <=> 287 AND year <=> '2018' AND award_name <=> '로열 필하모닉 협회 상';

-- id 163 Iván Fischer | 2019 그라모폰 어워드 | Winner
--   2019 오케스트라 부문 수상은 오라모/빈 필. 피셔 수상은 1998 오케스트라 부문, 2007 에디터스 초이스(말러 2번). 말러 1번 수상 기록 없음.
UPDATE artist_awards SET year = '1998', notes = '부다페스트 축제 오케스트라, 버르토크 「중국의 이상한 관리」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 163 AND artist_id <=> 287 AND year <=> '2019' AND award_name <=> '그라모폰 어워드' AND notes <=> '말러 교향곡 1번';

-- id 165 Mariss Jansons | 2007 바이에른 막시밀리안 훈장 | Recipient
--   막시밀리안 훈장은 2010. 2007 은 바이에른 공로 훈장.
UPDATE artist_awards SET year = '2010', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388504165', verified_at = '2026-12-17' WHERE id = 165 AND artist_id <=> 288 AND year <=> '2007' AND award_name <=> '바이에른 막시밀리안 훈장';

-- id 167 Riccardo Chailly | 2012 그라모폰 어워드 | Winner
--   「올해의 오케스트라」는 2018 에 생긴 부문이라 2012 에는 없음. 샤이·게반트하우스는 2014 올해의 음반·오케스트라 부문 수상.
UPDATE artist_awards SET year = '2014', category = '올해의 음반 / 오케스트라 부문', notes = '라이프치히 게반트하우스 오케스트라, 브람스 교향곡 전곡', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 167 AND artist_id <=> 290 AND year <=> '2012' AND award_name <=> '그라모폰 어워드' AND category <=> '올해의 오케스트라' AND notes <=> '라이프치히 게반트하우스 오케스트라와 수상';

-- id 170 François-Xavier Roth | 2023 그라모폰 어워드 | Winner
--   2023 오케스트라 부문 수상은 루이시/덴마크 국립 교향악단. 로트 수상은 2018 라벨. 스트라빈스키 수상 기록 없음.
UPDATE artist_awards SET year = '2018', notes = '레 시에클, 라벨 「다프니스와 클로에」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 170 AND artist_id <=> 292 AND year <=> '2023' AND award_name <=> '그라모폰 어워드' AND notes <=> '스트라빈스키 음반으로 수상';

-- id 171 Andris Nelsons | 2020 그래미상 | Winner
--   2020 수상자는 두다멜/LA 필. 넬손스 수상은 2016·2017·2019·2026. 교향곡 6·7번 수상 기록 없음.
UPDATE artist_awards SET year = '2019', notes = '쇼스타코비치 교향곡 4·11번 (보스턴 심포니)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 171 AND artist_id <=> 293 AND year <=> '2020' AND award_name <=> '그래미상' AND notes <=> '쇼스타코비치 교향곡 6, 7번 (보스턴 심포니)';

-- id 172 Andris Nelsons | 2016 에코 클래식 어워드 | Winner
--   2016 올해의 지휘자는 파파노. 넬손스는 2011 수상.
UPDATE artist_awards SET year = '2011', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 172 AND artist_id <=> 293 AND year <=> '2016' AND award_name <=> '에코 클래식 어워드';

-- id 176 Renée Fleming | 1998 그래미상 | Winner
--   1998 은 후보(「Signatures」). 첫 수상은 1999.
UPDATE artist_awards SET year = '1999', notes = 'The Beautiful Voice', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390919824', verified_at = '2026-12-17' WHERE id = 176 AND artist_id <=> 295 AND year <=> '1998' AND award_name <=> '그래미상' AND notes <=> '';

-- id 178 Pretty Yende | 2010 한스 가보르 벨베데레 성악 콩쿠르 | 1st Prize / Winner
--   벨베데레 1위는 2009. 2010 에는 다른 콩쿠르 셋에서 입상.
UPDATE artist_awards SET year = '2009', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389824927', verified_at = '2026-12-17' WHERE id = 178 AND artist_id <=> 296 AND year <=> '2010' AND award_name <=> '한스 가보르 벨베데레 성악 콩쿠르';

-- id 183 Jonas Kaufmann | 2013 그라모폰 어워드 | Winner
--   2013 올해의 아티스트는 앨리슨 볼섬. 카우프만은 같은 해 보컬 부문 수상(2007·2011·2012·2014·2016 에도 부문상).
UPDATE artist_awards SET category = '보컬 부문', notes = '바그너 아리아 (러니클스, 베를린 도이체 오퍼)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 183 AND artist_id <=> 300 AND year <=> '2013' AND award_name <=> '그라모폰 어워드' AND category <=> '올해의 아티스트' AND notes <=> NULL;

-- id 184 Juan Diego Flórez | 2004 로렌스 올리비에 상 | Winner
--   올리비에 오페라 부문 수상은 2014(디도나토와 공동). 2004 기록 없음.
UPDATE artist_awards SET year = '2014', notes = '「호수의 여인」(조이스 디도나토와 공동)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386196802', verified_at = '2026-12-17' WHERE id = 184 AND artist_id <=> 301 AND year <=> '2004' AND award_name <=> '로렌스 올리비에 상' AND notes <=> NULL;

-- id 191 Martin Fröst | 2014 레오니 소닝 음악상 | Manual Entry
--   수상은 맞음. 다만 category 칸에 「Winner」, ranking 칸에 「Manual Entry」, source 칸에 설명 글이 들어가 칸이 한 칸씩 밀림.
UPDATE artist_awards SET category = NULL, ranking = 'Winner', source = 'Manual Entry', notes = '북유럽 최고 음악상', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386194845', verified_at = '2026-12-17' WHERE id = 191 AND artist_id <=> 308 AND year <=> '2014' AND award_name <=> '레오니 소닝 음악상' AND category <=> 'Winner' AND ranking <=> 'Manual Entry' AND source <=> '북유럽 최고 음악상' AND notes <=> '';

-- id 202 Berlin Philharmonic Orchestra | 1987 그래미상 | Winner
--   1987 수상자는 숄티/시카고. 베를린 필 오케스트라 부문 수상은 1979(카라얀)·1993(번스타인)·2001(래틀)뿐이고 아바도 지휘 수상은 없음.
UPDATE artist_awards SET year = '1993', notes = '레너드 번스타인 지휘, 말러 교향곡 9번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 202 AND artist_id <=> 318 AND year <=> '1987' AND award_name <=> '그래미상' AND notes <=> '클라우디오 아바도 지휘';

-- id 203 Berlin Philharmonic Orchestra | 2003 그래미상 | Winner
--   2003 수상자는 틸슨 토머스/샌프란시스코.
UPDATE artist_awards SET year = '2001', notes = '사이먼 래틀 지휘, 말러 교향곡 10번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 203 AND artist_id <=> 318 AND year <=> '2003' AND award_name <=> '그래미상' AND notes <=> '사이먼 래틀 지휘';

-- id 204 Berlin Philharmonic Orchestra | 2008 카라얀 상 | Recipient
--   카라얀 음악상(바덴바덴) 베를린 필 수상은 2004.
UPDATE artist_awards SET year = '2004', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272008614', verified_at = '2026-12-17' WHERE id = 204 AND artist_id <=> 318 AND year <=> '2008' AND award_name <=> '카라얀 상';

-- id 207 London Symphony Orchestra | 2003 그래미상 | Winner
--   2003 오페라 수상은 바렌보임 「탄호이저」. 데이비스·LSO 오페라 수상은 2002(트로이 사람들)·2006(팔스타프).
UPDATE artist_awards SET year = '2002', notes = '콜린 데이비스 지휘, 베를리오즈 「트로이 사람들」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391645397', verified_at = '2026-12-17' WHERE id = 207 AND artist_id <=> 320 AND year <=> '2003' AND award_name <=> '그래미상' AND notes <=> '콜린 데이비스 지휘';

-- id 211 New York Philharmonic | 1965 그래미상 | Winner
--   1965 오케스트라 부문 수상은 라인스도르프/보스턴이고 뉴욕 필은 후보. 같은 해 클래식 앨범 부문 수상.
UPDATE artist_awards SET category = '최우수 클래식 앨범', notes = '레너드 번스타인 지휘, 번스타인 교향곡 3번 「카디시」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1387342377', verified_at = '2026-12-17' WHERE id = 211 AND artist_id <=> 322 AND year <=> '1965' AND award_name <=> '그래미상' AND category <=> '최우수 오케스트라 퍼포먼스' AND notes <=> '레너드 번스타인 지휘';

-- id 212 Chicago Symphony Orchestra | 1983 그래미상 | Winner
--   연도·부문은 맞음. 1983 지휘자는 숄티가 아니라 레바인.
UPDATE artist_awards SET notes = '제임스 레바인 지휘, 말러 교향곡 7번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 212 AND artist_id <=> 323 AND year <=> '1983' AND award_name <=> '그래미상' AND notes <=> '게오르그 솔티 지휘';

-- id 213 Chicago Symphony Orchestra | 2011 그래미상 | Winner
--   2011 오케스트라 부문 수상은 게레로/내슈빌. 무티·CSO 는 베르디 레퀴엠으로 2011 합창(·클래식 앨범) 수상. 베토벤 5번 수상 기록 없음.
UPDATE artist_awards SET category = '최우수 합창 퍼포먼스', notes = '리카르도 무티 지휘, 베르디 레퀴엠', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390917488', verified_at = '2026-12-17' WHERE id = 213 AND artist_id <=> 323 AND year <=> '2011' AND award_name <=> '그래미상' AND category <=> '최우수 오케스트라 퍼포먼스' AND notes <=> '베토벤 교향곡 5번, 리카르도 무티 지휘';

-- id 214 Boston Symphony Orchestra | 1971 그래미상 | Winner
--   1971 수상은 불레즈/클리블랜드. 스타인버그 지휘 수상 기록 없음. 가까운 실제 수상(1965)으로 제안. 보스턴 수상: 1960·1962·1964·1965·2010·2016·2017·2019·2026.
UPDATE artist_awards SET year = '1965', notes = '에리히 라인스도르프 지휘, 말러 교향곡 5번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 214 AND artist_id <=> 324 AND year <=> '1971' AND award_name <=> '그래미상' AND notes <=> '윌리엄 스타인버그 지휘';

-- id 217 Leipzig Gewandhaus Orchestra | 2012 그라모폰 어워드 | Winner
--   2012 수상 없음(2012 오케스트라 부문은 다른 악단). 2014 올해의 음반·오케스트라 부문 수상.
UPDATE artist_awards SET year = '2014', category = '올해의 음반 / 오케스트라 부문', notes = '리카르도 샤이 지휘, 브람스 교향곡 전곡', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 217 AND artist_id <=> 327 AND year <=> '2012' AND award_name <=> '그라모폰 어워드' AND category <=> '오케스트라 부문' AND notes <=> '리카르도 샤이 지휘';

-- id 224 Philadelphia Orchestra | 2007 그래미상 | Winner
--   2007 수상은 틸슨 토머스/샌프란시스코. 살로넨 지휘 필라델피아 수상 기록 없음.
UPDATE artist_awards SET year = '2022', notes = '야닉 네제-세갱 지휘, 프라이스 교향곡 1·3번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 224 AND artist_id <=> 357 AND year <=> '2007' AND award_name <=> '그래미상' AND notes <=> '에사 페카 살로넨 지휘';

-- id 225 Cleveland Orchestra | 1997 그래미상 | Winner
--   1997 수상은 틸슨 토머스/샌프란시스코. 불레즈·클리블랜드 수상은 1970·1971·1996·1998.
UPDATE artist_awards SET year = '1996', notes = '피에르 불레즈 지휘, 드뷔시 「바다」 외', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 225 AND artist_id <=> 358 AND year <=> '1997' AND award_name <=> '그래미상' AND notes <=> '피에르 불레즈 지휘';

-- id 226 Los Angeles Philharmonic | 2022 그래미상 | Winner
--   2022 수상은 네제-세갱/필라델피아. 두다멜·LA 필 수상은 2012·2020·2021.
UPDATE artist_awards SET year = '2021', notes = '구스타보 두다멜 지휘, 아이브스 교향곡 전곡', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 226 AND artist_id <=> 360 AND year <=> '2022' AND award_name <=> '그래미상' AND notes <=> '구스타보 두다멜 지휘';

-- id 227 Metropolitan Opera Orchestra | 2001 그래미상 | Winner
--   2001 오페라 수상은 나가노 「파우스트 박사」. 메트 오케스트라 오페라 수상: 1974·1990·1991·1992·2021·2023·2024. 가까운 1992 로 제안.
UPDATE artist_awards SET year = '1992', notes = '제임스 레바인 지휘, 바그너 「신들의 황혼」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391645397', verified_at = '2026-12-17' WHERE id = 227 AND artist_id <=> 361 AND year <=> '2001' AND award_name <=> '그래미상' AND notes <=> '다수 수상 경력 보유';

-- id 234 Janine Jansen | 2003 에코 클래식 어워드 | Winner
--   2003 신인상 명단(탈리, 볼도츠키, 레말루, 시르머, 폰 에카르트슈타인)에 얀선 없음. 에코 수상은 협주곡 음반 2006·2007·2010·2016, 실내악 2013. 가장 이른 2006 으로 제안.
UPDATE artist_awards SET year = '2006', category = '올해의 협주곡 음반', notes = '비발디 「사계」', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 234 AND artist_id <=> 212 AND year <=> '2003' AND award_name <=> '에코 클래식 어워드' AND category <=> '올해의 신인' AND notes <=> NULL;

-- id 235 Janine Jansen | 2015 로열 필하모닉 협회 상 | Winner
--   RPS 기악 연주자 상은 2009. 2015 수상자는 콜린 커리.
UPDATE artist_awards SET year = '2009', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386197045', verified_at = '2026-12-17' WHERE id = 235 AND artist_id <=> 212 AND year <=> '2015' AND award_name <=> '로열 필하모닉 협회 상';

-- id 239 Steven Isserlis | 2017 대영 제국 훈장 (CBE) | Recipient
--   
UPDATE artist_awards SET year = '1998', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1359143581', verified_at = '2026-12-17' WHERE id = 239 AND artist_id <=> 217 AND year <=> '2017' AND award_name <=> '대영 제국 훈장 (CBE)';

-- id 241 Gustavo Dudamel | 2023 할리우드 명예의 거리 | Recipient
--   
UPDATE artist_awards SET year = '2019', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391452767', verified_at = '2026-12-17' WHERE id = 241 AND artist_id <=> 218 AND year <=> '2023' AND award_name <=> '할리우드 명예의 거리';

-- id 242 Yannick Nézet-Séguin | 2021 그래미상 | Winner
--   2021 오페라 수상은 로버트슨 「포기와 베스」. 「파파노: 드레드 스콧」 같은 수상작 없음. 네제-세갱 오페라 수상은 2023·2024.
UPDATE artist_awards SET year = '2023', notes = '블랜차드: 「Fire Shut Up in My Bones」 (메트로폴리탄 오페라)', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391645397', verified_at = '2026-12-17' WHERE id = 242 AND artist_id <=> 219 AND year <=> '2021' AND award_name <=> '그래미상' AND notes <=> '파파노: 드레드 스콧';

-- id 243 Yannick Nézet-Séguin | 2010 로열 필하모닉 협회 상 | Winner
--   RPS 지휘자 상 역대 목록에 없음(2010 수상자는 크누센). 연주자 문서상 받은 것은 2009 RPS 젊은 아티스트 상.
UPDATE artist_awards SET year = '2009', category = 'Young Artist', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389420039', verified_at = '2026-12-17' WHERE id = 243 AND artist_id <=> 219 AND year <=> '2010' AND award_name <=> '로열 필하모닉 협회 상' AND category <=> 'Conductor';

-- id 251 Hao Rao | 2021 반 클라이번 국제 피아노 콩쿠르 | Quarter-finalist
--   2021 에는 클라이번 대회가 없었음(16회는 2022, 참가자 명단에도 없음). 같은 2021 에 열린 18회 쇼팽 콩쿠르에서 결선 진출(순위 없는 결선 진출자, 상금 4,000유로). 상 이름을 쇼팽 콩쿠르로 고치는 안.
UPDATE artist_awards SET award_name = '쇼팽 국제 피아노 콩쿠르', award_name_en = 'International Chopin Piano Competition', organization = 'Fryderyk Chopin Institute', ranking = 'Finalist', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1385670389', verified_at = '2026-12-17' WHERE id = 251 AND artist_id <=> 231 AND year <=> '2021' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND award_name_en <=> 'Van Cliburn International Piano Competition' AND organization <=> 'Van Cliburn Foundation' AND ranking <=> 'Quarter-finalist';

-- id 263 Alina Ibragimova | 2008 클래식 브리트 어워드 | Winner
--   클래식 브리트 젊은 영국 클래식 연주자 상은 2009.
UPDATE artist_awards SET year = '2009', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188600', verified_at = '2026-12-17' WHERE id = 263 AND artist_id <=> 274 AND year <=> '2008' AND award_name <=> '클래식 브리트 어워드';

-- id 266 Alban Gerhardt | 2009 에코 클래식 어워드 | Winner
--   2009 수상은 기악 연주자 부문이 아니라 실내악 음반 부문. 신인상(1998)도 받음.
UPDATE artist_awards SET category = '올해의 실내악 음반', notes = '마르쿠스 베커와 함께', evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 266 AND artist_id <=> 278 AND year <=> '2009' AND award_name <=> '에코 클래식 어워드' AND category <=> '올해의 기악 솔로' AND notes <=> NULL;

-- id 274 Javier Camarena | 2019 오페라 뉴스상 | Winner
--   오페라 뉴스 상 15회(2020년도) 수상. 발표는 2019년 11월이라 연도 표기 차이.
UPDATE artist_awards SET year = '2020', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391969858', verified_at = '2026-12-17' WHERE id = 274 AND artist_id <=> 304 AND year <=> '2019' AND award_name <=> '오페라 뉴스상';

-- id 280 BBC Symphony Orchestra | 2009 그래미상 | Winner
--   2009 오페라 수상은 콘론 「마하고니」. 벤저민 「Into the Little Hill」 수상 기록 없음. BBC 심포니 오페라 수상은 1973 하나.
UPDATE artist_awards SET year = '1973', notes = '콜린 데이비스 지휘, 베를리오즈 「벤베누토 첼리니」', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391645397', verified_at = '2026-12-17' WHERE id = 280 AND artist_id <=> 339 AND year <=> '2009' AND award_name <=> '그래미상' AND notes <=> '데이비스 지휘, 벤자민: 오페라 "Into the Little Hill"';

-- id 289 Yomiuri Nippon Symphony Orchestra | 2002 산토리 음악상 | Winner
--   산토리 음악상 49회(2017). 2002 수상 기록 없음.
UPDATE artist_awards SET year = '2017', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1358063756', verified_at = '2026-12-17' WHERE id = 289 AND artist_id <=> 352 AND year <=> '2002' AND award_name <=> '산토리 음악상';

-- id 291 Hong Kong Philharmonic | 2016 그라모폰 클래식 뮤직 어워드 | Nominee
--   2016 에는 「올해의 오케스트라」 부문이 없었음. 홍콩 필은 2019 수상.
UPDATE artist_awards SET year = '2019', category = '올해의 오케스트라', ranking = 'Winner', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 291 AND artist_id <=> 354 AND year <=> '2016' AND award_name <=> '그라모폰 클래식 뮤직 어워드' AND category <=> '오케스트라 부문' AND ranking <=> 'Nominee';

-- id 294 San Francisco Symphony | 2005 그래미상 | Winner
--   2005 수상은 마젤/뉴욕 필. 틸슨 토머스·SFS 수상은 1997·2000·2003·2007·2013, 말러 4번 수상 기록 없음. 가까운 2003 으로 제안(2007 말러 7번도 가능).
UPDATE artist_awards SET year = '2003', notes = '마이클 틸슨 토머스 지휘, 말러 교향곡 6번', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 294 AND artist_id <=> 359 AND year <=> '2005' AND award_name <=> '그래미상' AND notes <=> '마이클 틸슨 토마스 지휘, 말러 4번';

-- id 295 Pittsburgh Symphony Orchestra | 2018 그래미상 | Nominee
--   2018 은 후보가 아니라 수상.
UPDATE artist_awards SET ranking = 'Winner', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 295 AND artist_id <=> 362 AND year <=> '2018' AND award_name <=> '그래미상' AND ranking <=> 'Nominee';

-- id 299 Sergei Tarasov | 1995 시드니 국제 피아노 콩쿠르 1위 | None
--   표 줄은 「VI | 1996 | Sergey Tarasov」(스크립트가 해를 잘못 읽어 해 없이 찾음). 시드니 콩쿠르 6회는 1996. 연주자 문서도 「won the 1996 Sydney International Piano Competition」.
UPDATE artist_awards SET year = '1996', evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386193278', verified_at = '2026-12-17' WHERE id = 299 AND artist_id <=> 365 AND year <=> '1995' AND award_name <=> '시드니 국제 피아노 콩쿠르 1위';

-- 3. 맞는 줄에 근거 넣기

UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 8 AND artist_id <=> 186 AND year <=> '2015' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 9 AND artist_id <=> 186 AND year <=> '2011' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1329732747', verified_at = '2026-12-17' WHERE id = 10 AND artist_id <=> 186 AND year <=> '2009' AND award_name <=> '하마마쓰 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 11 AND artist_id <=> 187 AND year <=> '2022' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1379400562', verified_at = '2026-12-17' WHERE id = 12 AND artist_id <=> 187 AND year <=> '2019' AND award_name <=> '윤이상 국제 음악 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1379400562', verified_at = '2026-12-17' WHERE id = 13 AND artist_id <=> 187 AND year <=> '2018' AND award_name <=> '클리블랜드 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391603070', verified_at = '2026-12-17' WHERE id = 14 AND artist_id <=> 188 AND year <=> '2006' AND award_name <=> '리즈 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 16 AND artist_id <=> 189 AND year <=> '2011' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 17 AND artist_id <=> 189 AND year <=> '2009' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1385767836', verified_at = '2026-12-17' WHERE id = 19 AND artist_id <=> 190 AND year <=> '2016' AND award_name <=> '비에니아프스키 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372532110', verified_at = '2026-12-17' WHERE id = 20 AND artist_id <=> 190 AND year <=> '2015' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383692115', verified_at = '2026-12-17' WHERE id = 22 AND artist_id <=> 191 AND year <=> '2010' AND award_name <=> '인디애나폴리스 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1369751734', verified_at = '2026-12-17' WHERE id = 24 AND artist_id <=> 192 AND year <=> '2022' AND award_name <=> '시벨리우스 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388343976', verified_at = '2026-12-17' WHERE id = 25 AND artist_id <=> 192 AND year <=> '2015' AND award_name <=> '파가니니 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386197311', verified_at = '2026-12-17' WHERE id = 26 AND artist_id <=> 193 AND year <=> '1985' AND award_name <=> '클리블랜드 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://ru.wikipedia.org/w/index.php?oldid=155399110', verified_at = '2026-12-17' WHERE id = 27 AND artist_id <=> 196 AND year <=> '2007' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 28 AND artist_id <=> 196 AND year <=> '2005' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 29 AND artist_id <=> 197 AND year <=> '2005' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1367630544', verified_at = '2026-12-17' WHERE id = 32 AND artist_id <=> 199 AND year <=> '1986' AND award_name <=> '카를로 알베르토 카펠리 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389016046', verified_at = '2026-12-17' WHERE id = 34 AND artist_id <=> 200 AND year <=> '1995' AND award_name <=> '차이콥스키 국제 청소년 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 35 AND artist_id <=> 201 AND year <=> '2011' AND award_name <=> '에코 클래식 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1374375273', verified_at = '2026-12-17' WHERE id = 36 AND artist_id <=> 201 AND year <=> '2006' AND award_name <=> '길모어 영 아티스트 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383302152', verified_at = '2026-12-17' WHERE id = 37 AND artist_id <=> 202 AND year <=> '2011' AND award_name <=> '루빈슈타인 국제 피아노 마스터 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 38 AND artist_id <=> 202 AND year <=> '2011' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 40 AND artist_id <=> 204 AND year <=> '1965' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 43 AND artist_id <=> 205 AND year <=> '1966' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383646725', verified_at = '2026-12-17' WHERE id = 45 AND artist_id <=> 206 AND year <=> '1997' AND award_name <=> '트라이엄프 상 (Triumph Award)' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 46 AND artist_id <=> 207 AND year <=> '1960' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://ru.wikipedia.org/w/index.php?oldid=155399110', verified_at = '2026-12-17' WHERE id = 48 AND artist_id <=> 208 AND year <=> '1974' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 49 AND artist_id <=> 209 AND year <=> '2024' AND award_name <=> '그라모폰 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386193052', verified_at = '2026-12-17' WHERE id = 50 AND artist_id <=> 209 AND year <=> '2024' AND award_name <=> '에이버리 피셔 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 51 AND artist_id <=> 209 AND year <=> '2003' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386193052', verified_at = '2026-12-17' WHERE id = 54 AND artist_id <=> 210 AND year <=> '2007' AND award_name <=> '에이버리 피셔 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372030986', verified_at = '2026-12-17' WHERE id = 58 AND artist_id <=> 213 AND year <=> '2009' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1356412218', verified_at = '2026-12-17' WHERE id = 59 AND artist_id <=> 213 AND year <=> '2008' AND award_name <=> '예후디 메뉴인 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1273202345', verified_at = '2026-12-17' WHERE id = 60 AND artist_id <=> 214 AND year <=> '1990' AND award_name <=> '칼 플레시 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372030986', verified_at = '2026-12-17' WHERE id = 69 AND artist_id <=> 223 AND year <=> '2013' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 71 AND artist_id <=> 227 AND year <=> '2009' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 72 AND artist_id <=> 228 AND year <=> '2021' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 73 AND artist_id <=> 229 AND year <=> '2021' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 74 AND artist_id <=> 230 AND year <=> '2021' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1291787290', verified_at = '2026-12-17' WHERE id = 75 AND artist_id <=> 234 AND year <=> '1967' AND award_name <=> '에드거 레번트릿 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 77 AND artist_id <=> 235 AND year <=> '1974' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1369751734', verified_at = '2026-12-17' WHERE id = 78 AND artist_id <=> 264 AND year <=> '1985' AND award_name <=> '시벨리우스 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388343976', verified_at = '2026-12-17' WHERE id = 79 AND artist_id <=> 264 AND year <=> '1988' AND award_name <=> '파가니니 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1291787290', verified_at = '2026-12-17' WHERE id = 80 AND artist_id <=> 267 AND year <=> '1964' AND award_name <=> '레번트릿 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390919824', verified_at = '2026-12-17' WHERE id = 86 AND artist_id <=> 295 AND year <=> '2013' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388042389', verified_at = '2026-12-17' WHERE id = 87 AND artist_id <=> 300 AND year <=> '2013' AND award_name <=> '궁정가수 (Kammersänger)' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1385985166', verified_at = '2026-12-17' WHERE id = 88 AND artist_id <=> 301 AND year <=> '2007' AND award_name <=> '페루 최고 영예 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1379537660', verified_at = '2026-12-17' WHERE id = 89 AND artist_id <=> 305 AND year <=> '1992' AND award_name <=> '제네바 국제 음악 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 91 AND artist_id <=> 310 AND year <=> '2013' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 92 AND artist_id <=> 311 AND year <=> '2013' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390917770', verified_at = '2026-12-17' WHERE id = 93 AND artist_id <=> 311 AND year <=> '2011' AND award_name <=> '몬트리올 국제 음악 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 94 AND artist_id <=> 312 AND year <=> '2009' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383302152', verified_at = '2026-12-17' WHERE id = 99 AND artist_id <=> 249 AND year <=> '2005' AND award_name <=> '루빈슈타인 국제 피아노 마스터 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 100 AND artist_id <=> 249 AND year <=> '2020' AND award_name <=> '그라모폰 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391603070', verified_at = '2026-12-17' WHERE id = 102 AND artist_id <=> 250 AND year <=> '1972' AND award_name <=> '리즈 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391062332', verified_at = '2026-12-17' WHERE id = 104 AND artist_id <=> 250 AND year <=> '1999' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1374375273', verified_at = '2026-12-17' WHERE id = 106 AND artist_id <=> 251 AND year <=> '2002' AND award_name <=> '길모어 아티스트 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386197045', verified_at = '2026-12-17' WHERE id = 107 AND artist_id <=> 251 AND year <=> '2001' AND award_name <=> '로열 필하모닉 협회 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384624176', verified_at = '2026-12-17' WHERE id = 108 AND artist_id <=> 252 AND year <=> '1966' AND award_name <=> '반 클라이번 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391603070', verified_at = '2026-12-17' WHERE id = 109 AND artist_id <=> 252 AND year <=> '1969' AND award_name <=> '리즈 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388494300', verified_at = '2026-12-17' WHERE id = 113 AND artist_id <=> 254 AND year <=> '2004' AND award_name <=> 'BBC 영 뮤지션 오브 더 이어' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 114 AND artist_id <=> 254 AND year <=> '2012' AND award_name <=> '그라모폰 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 116 AND artist_id <=> 256 AND year <=> '2019' AND award_name <=> '그라모폰 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372030986', verified_at = '2026-12-17' WHERE id = 120 AND artist_id <=> 259 AND year <=> '2007' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1312013350', verified_at = '2026-12-17' WHERE id = 123 AND artist_id <=> 261 AND year <=> '1983' AND award_name <=> '나움부르크 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1380207818', verified_at = '2026-12-17' WHERE id = 126 AND artist_id <=> 262 AND year <=> '1986' AND award_name <=> '쾰른 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://fr.wikipedia.org/w/index.php?oldid=242253383', verified_at = '2026-12-17' WHERE id = 128 AND artist_id <=> 263 AND year <=> '2011' AND award_name <=> '비크투아르 드 라 뮤지크 클래식' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1384902381', verified_at = '2026-12-17' WHERE id = 133 AND artist_id <=> 266 AND year <=> '2012' AND award_name <=> '크리스탈 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390338718', verified_at = '2026-12-17' WHERE id = 136 AND artist_id <=> 267 AND year <=> '2003' AND award_name <=> '케네디 센터 명예상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 138 AND artist_id <=> 268 AND year <=> '2008' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 140 AND artist_id <=> 269 AND year <=> '1994' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 142 AND artist_id <=> 270 AND year <=> '2004' AND award_name <=> '에코 클래식 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388343976', verified_at = '2026-12-17' WHERE id = 144 AND artist_id <=> 271 AND year <=> '2006' AND award_name <=> '파가니니 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383692115', verified_at = '2026-12-17' WHERE id = 146 AND artist_id <=> 273 AND year <=> '2006' AND award_name <=> '인디애나폴리스 국제 바이올린 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391530684', verified_at = '2026-12-17' WHERE id = 148 AND artist_id <=> 275 AND year <=> '2012' AND award_name <=> '크레디트 스위스 영 아티스트 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388937150', verified_at = '2026-12-17' WHERE id = 149 AND artist_id <=> 276 AND year <=> '2004' AND award_name <=> '크레디트 스위스 영 아티스트 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 150 AND artist_id <=> 276 AND year <=> '2013' AND award_name <=> '에코 클래식 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388494300', verified_at = '2026-12-17' WHERE id = 152 AND artist_id <=> 279 AND year <=> '2016' AND award_name <=> 'BBC 영 뮤지션 오브 더 이어' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1359821740', verified_at = '2026-12-17' WHERE id = 155 AND artist_id <=> 283 AND year <=> '2017' AND award_name <=> '크레디트 스위스 영 아티스트 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1365731834', verified_at = '2026-12-17' WHERE id = 156 AND artist_id <=> 284 AND year <=> '2014' AND award_name <=> '비크투아르 드 라 뮤지크 클래식' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 164 AND artist_id <=> 288 AND year <=> '2006' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386186797', verified_at = '2026-12-17' WHERE id = 177 AND artist_id <=> 295 AND year <=> '2012' AND award_name <=> '미국 예술 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://fr.wikipedia.org/w/index.php?oldid=242253383', verified_at = '2026-12-17' WHERE id = 179 AND artist_id <=> 297 AND year <=> '2015' AND award_name <=> '비크투아르 드 라 뮤지크 클래식' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 188 AND artist_id <=> 305 AND year <=> '2009' AND award_name <=> '에코 클래식 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 190 AND artist_id <=> 307 AND year <=> '2004' AND award_name <=> '에코 클래식 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 197 AND artist_id <=> 313 AND year <=> '2015' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 198 AND artist_id <=> 314 AND year <=> '2015' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372030986', verified_at = '2026-12-17' WHERE id = 199 AND artist_id <=> 315 AND year <=> '2016' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391603070', verified_at = '2026-12-17' WHERE id = 200 AND artist_id <=> 316 AND year <=> '2018' AND award_name <=> '리즈 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://de.wikipedia.org/w/index.php?oldid=272664264', verified_at = '2026-12-17' WHERE id = 201 AND artist_id <=> 317 AND year <=> '2014' AND award_name <=> '에코 클래식 어워드' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391583959', verified_at = '2026-12-17' WHERE id = 215 AND artist_id <=> 325 AND year <=> '2006' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 232 AND artist_id <=> 203 AND year <=> '1997' AND award_name <=> '그래미상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://ru.wikipedia.org/w/index.php?oldid=155399110', verified_at = '2026-12-17' WHERE id = 237 AND artist_id <=> 216 AND year <=> '1966' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386197045', verified_at = '2026-12-17' WHERE id = 238 AND artist_id <=> 217 AND year <=> '1993' AND award_name <=> '로열 필하모닉 협회 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1382907636', verified_at = '2026-12-17' WHERE id = 240 AND artist_id <=> 218 AND year <=> '2004' AND award_name <=> '구스타프 말러 지휘 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1329732747', verified_at = '2026-12-17' WHERE id = 244 AND artist_id <=> 221 AND year <=> '2012' AND award_name <=> '하마마쓰 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1372030986', verified_at = '2026-12-17' WHERE id = 245 AND artist_id <=> 221 AND year <=> '2007' AND award_name <=> '퀸 엘리자베스 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://ru.wikipedia.org/w/index.php?oldid=155399110', verified_at = '2026-12-17' WHERE id = 250 AND artist_id <=> 226 AND year <=> '2015' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1385670389', verified_at = '2026-12-17' WHERE id = 252 AND artist_id <=> 232 AND year <=> '2021' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1385670389', verified_at = '2026-12-17' WHERE id = 253 AND artist_id <=> 233 AND year <=> '2021' AND award_name <=> '쇼팽 국제 피아노 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386090157', verified_at = '2026-12-17' WHERE id = 265 AND artist_id <=> 278 AND year <=> '1993' AND award_name <=> '레너드 로즈 국제 첼로 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386531270', verified_at = '2026-12-17' WHERE id = 267 AND artist_id <=> 281 AND year <=> '2002' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://ru.wikipedia.org/w/index.php?oldid=155399110', verified_at = '2026-12-17' WHERE id = 269 AND artist_id <=> 282 AND year <=> '1982' AND award_name <=> '차이콥스키 국제 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1334861381', verified_at = '2026-12-17' WHERE id = 297 AND artist_id <=> 365 AND year <=> '1988' AND award_name <=> '프라하의 봄 국제 음악 콩쿠르 1위' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://ru.wikipedia.org/w/index.php?oldid=155399110', verified_at = '2026-12-17' WHERE id = 301 AND artist_id <=> 365 AND year <=> '1998' AND award_name <=> '차이콥스키 국제 콩쿠르 4위' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1334861381', verified_at = '2026-12-17' WHERE id = 302 AND artist_id <=> 365 AND year <=> '1999' AND award_name <=> '스페인 하엔 국제 피아노 콩쿠르 1위' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386188723', verified_at = '2026-12-17' WHERE id = 305 AND artist_id <=> 366 AND year <=> '1975' AND award_name <=> '제9회 쇼팽 국제 피아노 콩쿠르 우승' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386194845', verified_at = '2026-12-17' WHERE id = 306 AND artist_id <=> 366 AND year <=> '1994' AND award_name <=> '레오니 소닝 음악상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389120787', verified_at = '2026-12-17' WHERE id = 307 AND artist_id <=> 366 AND year <=> '2005' AND award_name <=> '프랑스 레지옹 도뇌르 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389120787', verified_at = '2026-12-17' WHERE id = 308 AND artist_id <=> 366 AND year <=> '2010' AND award_name <=> '폴란드 ''문화 훈장 - 글로리아 아르티스'' 금메달' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389120787', verified_at = '2026-12-17' WHERE id = 309 AND artist_id <=> 366 AND year <=> '2013' AND award_name <=> '폴란드 부활 기사단 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386193114', verified_at = '2026-12-17' WHERE id = 310 AND artist_id <=> 366 AND year <=> '2022' AND award_name <=> '프리미엄 임페리알' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1388511173', verified_at = '2026-12-17' WHERE id = 311 AND artist_id <=> 366 AND year <=> '1994, 1999' AND award_name <=> '그라모폰 상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1387333602', verified_at = '2026-12-17' WHERE id = 313 AND artist_id <=> 368 AND year <=> '1976' AND award_name <=> '미국 대통령 자유 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1387333602', verified_at = '2026-12-17' WHERE id = 314 AND artist_id <=> 368 AND year <=> '1977' AND award_name <=> '대영제국 훈장 2등급 (KBE, 명에 기사작위)' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390338718', verified_at = '2026-12-17' WHERE id = 316 AND artist_id <=> 368 AND year <=> '1978' AND award_name <=> '케네디 센터 공로상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1383041487', verified_at = '2026-12-17' WHERE id = 317 AND artist_id <=> 368 AND year <=> '1976 등' AND award_name <=> '총 6회 이상 그래미 어워드 수상 (베토벤 피아노 협주곡 전곡, 브람스 협주곡 등)' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391062332', verified_at = '2026-12-17' WHERE id = 318 AND artist_id <=> 367 AND year <=> '1963 등' AND award_name <=> '그래미 어워드 총 25회 수상 (호로비츠 인 모스크바 등)' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386187674', verified_at = '2026-12-17' WHERE id = 319 AND artist_id <=> 367 AND year <=> '1990' AND award_name <=> '그래미 평생 공로상' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391600299', verified_at = '2026-12-17' WHERE id = 320 AND artist_id <=> 367 AND year <=> '1986' AND award_name <=> '미국 대통령 자유 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1386186797', verified_at = '2026-12-17' WHERE id = 321 AND artist_id <=> 367 AND year <=> '1989' AND award_name <=> '미국 국가 예술 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1391600299', verified_at = '2026-12-17' WHERE id = 322 AND artist_id <=> 367 AND year <=> '1985' AND award_name <=> '프랑스 레지옹 도뇌르 훈장' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1389705602', verified_at = '2026-12-17' WHERE id = 324 AND artist_id <=> 298 AND year <=> '1998' AND award_name <=> '모니우슈코 국제 성악 콩쿠르' AND evidence_url IS NULL;
UPDATE artist_awards SET evidence_url = 'https://en.wikipedia.org/w/index.php?oldid=1390356539', verified_at = '2026-12-17' WHERE id = 325 AND artist_id <=> 298 AND year <=> '2015' AND award_name <=> '인터내셔널 오페라 어워드 독자상' AND evidence_url IS NULL;
