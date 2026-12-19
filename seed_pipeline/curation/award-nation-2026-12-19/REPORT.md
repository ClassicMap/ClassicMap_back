# 수상 근거·부문 영어와 연주자 국적 여러 개 (2026-12-19)

리드 지시 세 가지와 리뷰 뒤 결정 두 가지입니다. migration 여섯 개를 만들었고, 운영에는 넣지 않았습니다.

- `202612190007_add_artist_award_category_en.sql`: `artist_awards.category_en` 칸(DDL)
- `202612190008_add_artist_nationalities.sql`: `artist_nationalities` 표(DDL)
- `202612190009_fill_artist_nationalities_from_legacy.sql`: 국적 1단계, 729명
- `202612190010_fill_artist_award_category_en.sql`: 부문 영어, 1,638줄
- `202612190011_add_second_artist_nationalities.sql`: 두 번째 국적, 28명 31줄
- `202612190012_set_primary_nationality_for_international_artists.sql`: International 이던 2명의 대표 국적

DDL 과 데이터는 파일을 나눴습니다. MySQL 은 DDL 을 되돌리지 못하기 때문입니다.

## 1. API

- `GET /artists/{id}` 의 `awards[]` 줄마다 `evidenceUrl`(string|null), `verifiedAt`(string|null, YYYY-MM-DD), `categoryEn`(string|null)을 더했습니다.
- 수상을 내보내는 응답은 이것 하나입니다(`ArtistAward` 를 쓰는 곳이 상세뿐).
- 연주자를 내보내는 응답에 `nationalities: string[]`(ISO 3166-1 alpha-2, `display_order` 순)를 더했습니다.
  - 목록 `GET /artists`, 상세 `GET /artists/{id}`, 검색 `GET /artists/search` 입니다. `nationality` 가 나가는 곳은 `Artist` 하나뿐입니다.
  - 한 번의 `artist_id IN (…)` 질의로 채웁니다(목록에서 연주자마다 묻지 않음).
  - 표에 줄이 없으면 빈 배열입니다. 기존 `nationality` 는 그대로 나갑니다.
- 관리자 `POST /artists`·`PUT /artists/{id}` 가 `nationality` 를 넣거나 바꾸면 대표 국적 줄(display_order 0)을 맞춥니다.
  - 대응표는 `src/artist/nationality.rs` 한 곳에 있고, migration 202612190009 의 값·`nationality_map.json` 과 같은지 단위 테스트가 맞대어 봅니다.
  - 대응표로 코드가 나오면 대표 줄을 `source='admin'` 으로 바꿔 넣습니다. 대표 국적이 이미 그 나라면 그대로 둡니다.
  - 그 나라가 두 번째 국적으로 있었으면 그 줄을 지우고 대표 줄로 넣습니다(같은 나라 줄은 하나).
  - 대응 못 하는 값(소련·International 등)이면 표는 그대로 두고 경고 로그만 남깁니다. 칸만 바뀌므로 `nationality` 와 `nationalities[0]` 이 어긋날 수 있습니다.
  - 로마자는 대소문자를 가리지 않고 앞뒤 공백을 뗍니다(migration 은 utf8mb4_unicode_ci 로 맞댐).
  - `nationality` 를 안 보내거나 지금 값과 같으면 표를 건드리지 않습니다.
  - 0008 의 `source` CHECK 에 `admin` 을 더했습니다(0008 은 아직 어디에도 적용되지 않음).

응답 예(운영 사본에 migration 을 넣은 뒤):

```json
// GET /artists/204 의 awards 한 줄
{"id":383,"artistId":204,"year":"2006","awardName":"그래미상","awardNameEn":"Grammy Award",
 "category":"최우수 기악 솔로 퍼포먼스","categoryEn":"Best Instrumental Soloist(s) Performance (with orchestra)",
 "evidenceUrl":"https://en.wikipedia.org/w/index.php?oldid=1383041487","verifiedAt":"2026-12-19", …}
// nationalities
186 조성진 ["KR"], 244 이지윤 ["KR"], 204 아르헤리치 ["AR","CH"], 206 키신 ["RU","IL","GB"], 495 오이스트라흐 []
```

## 2. 부문 영어(category_en)

### 규칙

- 원문 부문명이 영어면 그대로 씁니다(그라모폰·클래식 브리트·RPS·인터내셔널 오페라·콩쿠르 악기 이름 등). 굽은 따옴표만 곧은 따옴표로 바꿉니다.
- 그래미는 줄마다 원문 문서 제목에서 「Grammy Award for 」를 뗀 값입니다.
  - 한국어 「최우수 기악 솔로 퍼포먼스」는 원문 문서가 셋(협연 있음·없음·통합)이라 줄마다 갈립니다.
  - 문서 제목은 지금 부문 이름입니다. 해마다 바뀐 옛 부문 이름은 따로 적지 않았습니다.
- 원문이 영어가 아닌 상은 같은 상 영어 문서에 대응 부문이 있을 때만 그 문서 표기를 씁니다. 첫 글자만 대문자로 맞췄습니다.
  - 에코(독일어 목록): en 「Echo Klassik」 표의 칸 셋(Female Singer·Male Singer·Conductor of the Year)뿐
  - 오푸스(독일어 목록): en 「Opus Klassik」 절 다섯(Female singer·Male singer·Conductor·Instrumentalist of the year, Life's work)
  - 빅투아르(프랑스어 목록): en 「Victoires de la musique classique」 「Categories」 목록. 수상자 대조가 아니라 부문 목록 대응입니다.
  - 에디슨 평생 공로상: en 「Edison Award」의 「''Oeuvreprijs'' (lifetime achievement award)」
  - 호암 예술상(한국어 목록): en 「Ho-Am Prize in the Arts」의 「awarded in five fields: …, Arts and …」 → `Arts`
  - 그래미 평생 공로상: en 문서 제목 「Grammy Lifetime Achievement Award」 → `Lifetime Achievement Award`
  - 대원음악상: 영어 문서가 없어(「Daewon Music Award」·「Daewon Cultural Foundation」 모두 없음) NULL
- 독일어·프랑스어 원문을 `category_en` 에 넣지 않았습니다. 「Kammersängerin」(바이에른 궁정 가수, 1줄)도 독일어라 NULL 입니다.

### 줄을 잇는 방법

- 재구축(#208)·QID 채우기(#209)가 넣은 줄: 고친 `build.py` 를 저장된 `found.jsonl` 로 다시 돌렸습니다.
  - 새 산출은 `category_en` 칸 말고는 옛 도구 재실행과 같았습니다(insert·update·delete·candidates 전부).
  - 옛 도구 재실행과 커밋된 #208 `insert.jsonl` 의 차이는 notes 「—」 3줄뿐입니다. #210 의 `clean_note` 때문이고 운영(0006 적용 뒤)과 같습니다.
  - 운영 줄과 (연주자, 상 이름, 해, 부문, notes, 근거 URL)이 정확히 1:1 로 맞았습니다(2,167줄 전부).
- 그 밖의 줄(재구축 전부터 남은 207줄): 아래 규칙으로만 채웠습니다.
  - 부문에 한글이 없으면 같은 값(103줄). 원문이 영어가 아닌 상과 「Kammersängerin」은 뺐습니다.
    이 103줄은 원문에서 뽑은 게 아니라 재구축 전부터 있던 영어 표기(콩쿠르 Piano·Violin, 「Knight Bachelor」 「Genius Grant」 「Star Recipient」 등)를 복사한 것입니다. 표기는 이미 화면에 나가던 값입니다.
  - 같은 연주자·상·해·한국어 부문으로 뽑힌 원문 줄(겹침이라 넣지 않은 것)의 영어가 하나로 정해지면 그 값(52줄)
  - 그래미 한국어 부문이 원문 문서 하나에서만 나오면 그 문서 제목(4줄). 실내악(문서 둘)·기악 솔로 퍼포먼스(문서 셋)는 정하지 않았습니다.

### 결과

| | 줄 |
|---|---:|
| 운영 수상 줄 | 2,374 |
| 부문이 빈 줄(영어도 NULL) | 125 |
| 부문 영어를 채운 줄 | 1,638 |
| 부문은 있는데 근거가 없어 NULL | 611 |

근거 없는 611줄:

| 상 | 줄 | 까닭 |
|---|---:|---|
| 에코 클래식 | 493 | 영어 문서에 그 부문이 없음(음반 부문·기악·신인·평생 공로 등) |
| 오푸스 클래식 | 93 | 같음 |
| 대원음악상 | 14 | 영어 문서 없음 |
| 남은 줄 | 11 | 그라모폰 두 부문 합친 줄 3, 에이버리 피셔 커리어 그랜트 「커리어 개발」 2, 레지옹 도뇌르 「기사 작위 (Chevalier)」·궁정 가수·Kammersängerin·BBC 뮤직 매거진 「올해의 기악상」 4, 그래미 1981 펄만 「최우수 기악 솔로 퍼포먼스」 1(같은 해 협연 있음·없음 두 원문이 모두 있어 못 정함), 빅투아르 2014 토마 1 |

NULL 로 남은 611줄의 부문 이름은 서로 다른 것이 36가지입니다. 상마다 셈 값은 아래와 같고, 같은 이름이 두 상에 걸치기도 해 상별 가짓수의 합은 이보다 큽니다.

| 상 | 줄 | 서로 다른 부문 이름 |
|---|---:|---:|
| 에코 클래식 어워드 | 493 | 19 |
| 오푸스 클래식 어워드 | 93 | 18 |
| 대원음악상 | 14 | 3 |
| 그라모폰 어워드 | 3 | 2 |
| 에이버리 피셔 커리어 그랜트 | 2 | 1 |
| BBC 뮤직 매거진 어워드 | 1 | 1 |
| 궁정가수 (Kammersänger) | 1 | 1 |
| 그래미상 | 1 | 1 |
| 레지옹 도뇌르 훈장 | 1 | 1 |
| 바이에른 궁정 가수 | 1 | 1 |
| 비크투아르 드 라 뮤지크 클래식 | 1 | 1 |

줄마다 규칙과 근거는 `decisions/category_en.jsonl` 에 있습니다.

### 도구

- `award-rebuild-2026-12-19/tools/category_en.py` 를 새로 만들고 `build.py` 가 넣는 줄에 `category_en` 을 내게 했습니다.
- `make_migration.py` 의 INSERT 칸에도 `category_en` 을 더했습니다. QID 채우기 도구도 이 칸 목록을 가져다 씁니다.
- 이미 적용된 `202612190001`·`202612190003` 은 다시 만들지 마세요(sqlx 체크섬). 다시 돌릴 때는 새 번호로 만듭니다.
- 두 migration 생성기는 `category_en` 이 없는 옛 `insert.jsonl` 도 읽게 `r.get` 으로 꺼냅니다(그때는 NULL).

## 3. 연주자 국적 여러 개

### 표

`artist_nationalities(artist_id FK CASCADE, country_code CHAR(2) ascii_bin, display_order, source, evidence_url)`, 기본 키 (artist_id, country_code).

- `country_code` 는 대문자 두 글자만 받습니다(CHECK).
- `source` 는 `legacy_nationality` 와 `wikidata+wikipedia` 둘입니다(CHECK).
- `artists.nationality` 는 호환용으로 그대로 둡니다.

### ISO 코드 목록

`iso3166_alpha2.json` 은 위키데이터 P297 전부에서 현행이 아닌 11개를 뺀 249개입니다. 대응표와 P27 코드를 이 목록으로 검사합니다.

- 뺀 코드: AC·CP·CQ·DG·TA(예외 예약), AN·SU·DD·YU·PC(폐지), XK(사용자 지정)

### 1단계: 지금 값 옮기기(729명)

운영 국적 값 101가지를 `nationality_map.json` 에 하나하나 적었습니다.

- 영어·한국어·두 글자 코드 표기를 같은 코드로 모읍니다(United States·USA·미국 → US, UK·영국·United Kingdom → GB, LV·Latvia → LV 등).
- Scotland(왕립 스코틀랜드 국립 관현악단 814)는 GB, Hong Kong(홍콩 필하모닉 354)은 HK, 중화민국(Hu Nai-yuan 484)은 TW, 네덜란드 왕국은 NL 입니다.
- 빗금 값 8가지는 앞 나라만 옮겼습니다. 뒤 나라는 2단계 규칙을 따랐습니다(아래).

옮기지 않은 값(11명, 국적 줄 없음 → `nationalities: []`). 이 가운데 228·232 는 아래 「대표 국적 고치기」로 채웠습니다.

| 값 | 연주자 |
|---|---|
| International | 브루스 리우(228), 하오 라오(231), 레오노라 아르멜리니(232), 제이제이 준 리 부이(233) |
| 소련 | 에밀 길렐스(373), Bulbul(374), Mark Reizen(425), Julian Sitkovetsky(472), Valery Agafonov(483), 다비드 오이스트라흐(495) |
| 유고슬라비아 | Tugomir Franc(375) |

### 2단계: 두 번째 국적(28명 31줄)

규칙(리드 지시):

- 위키데이터와 이어진 사람(P31 Q5)만 봅니다. 악단은 뺐습니다.
- P27 진술 가운데 deprecated 순위와 끝난 때(P582)가 붙은 것은 뺐습니다.
- 나라 항목이 현행 ISO 코드(P297)를 갖고 폐지(P576)가 없을 때만 코드로 바꿨습니다. 소련·러시아 제국·오스트리아 제국·체코슬로바키아·중화민국(Q13426199) 등은 여기서 빠집니다.
- 그 나라를 위키백과 문서(en 또는 ko)가 국적·시민권·귀화로 적을 때만 넣었습니다.
  - 인정한 글: 시민권·국적·귀화 문장, 정보 상자의 국적·시민권 칸, 「…로 귀화한 사람」 분류
  - 인정하지 않은 글: 첫 문장 꾸밈말(「Taiwanese-Australian」)뿐인 것, 「~계」, 출생지(「German-born」)

후보는 67명 77쌍이었습니다. 넣기 31쌍, 대표 국적 2쌍(아래), 후보 16쌍, 넣지 않음 28쌍입니다.

- 문서는 2026-12-19 판을 받았고, `evidence_url` 은 그 판 주소(oldid)입니다.
- `display_order` 는 대표 국적(0) 다음에 빗금 값 뒤 나라를 1, 나머지는 나라 코드 순입니다.

넣은 31쌍:

| id | 이름 | 지금 값 | 더한 나라 | 근거 | 인용 |
|---:|---|---|---|---|---|
| 201 | 유자 왕 | 중국/미국 | US | en 정보 상자 시민권, ko 정보 상자 국적 미국 | 「citizenship = United States」 |
| 203 | 예핌 브론프만 | 미국 | IL | ko 정보 상자 국적 | 「국적 = 이스라엘, 미국」 |
| 204 | 마르타 아르헤리치 | 아르헨티나 | CH | en 본문 시민권 | 「holds citizenship for Switzerland and Argentina」 |
| 205 | 그리고리 소콜로프 | 러시아 | ES | en 본문 국적 취득(2022) | 「he was granted Spanish nationality」 |
| 206 | 예브게니 키신 | 러시아/이스라엘 | GB | en 본문 시민권, ko 「러시아, 영국, 이스라엘 국적」 | 「He became a British citizen in 2002」 |
| 206 | 예브게니 키신 | 러시아/이스라엘 | IL | en 본문 시민권, ko 「러시아, 영국, 이스라엘 국적」 | 「an Israeli citizen in 2013」 |
| 216 | 미샤 마이스키 | 라트비아/이스라엘 | IL | en 본문 시민권, ko 「이스라엘로 이민 후 거기서 시민권을 얻었다」 | 「where he holds citizenship」 |
| 249 | 이고르 레비트 | Russia | DE | ko 정보 상자 국적(en 첫 문장 Russian-German) | 「국적 = 독일」 |
| 252 | 라두 루푸 | Romania | GB | en·ko 「영국으로 귀화한 사람」 분류 | 「Category:Naturalised citizens of the United Kingdom」 |
| 261 | 스티븐 허프 | UK | AU | en 본문 시민권, ko 「2005년에 호주 시민이 되었기 때문에 이중 국적」 | 「his assumption of Australian citizenship」 |
| 270 | 다니엘 호프 | UK | DE | en 본문 국적 | 「He holds Irish and German nationality」 |
| 270 | 다니엘 호프 | UK | IE | en 본문 국적 | 「He holds Irish and German nationality」 |
| 288 | 마리스 얀손스 | LV | RU | en 본문·정보 상자 시민권 | 「He held both Latvian and Russian citizenship」 |
| 291 | 키릴 페트렌코 | Russia | AT | ko 본문 국적(en 첫 문장 Russian-Austrian) | 「러시아-오스트리아 국적의 지휘자」 |
| 300 | 요나스 카우프만 | Germany | AT | en 본문 이중 시민권(2021) | 「Kaufmann has German and Austrian dual citizenship」 |
| 367 | 블라디미르 호로비츠 | 우크라이나 | US | en 본문 시민권, ko 정보 상자 국적 미국·「미국으로 귀화한 사람」 분류 | 「became an American citizen in 1944」 |
| 368 | 아르투르 루빈스타인 | 폴란드 | US | ko 본문 귀화·정보 상자 국적 「폴란드, 미국」 | 「1946년 미국에 귀화했고」 |
| 564 | 카티아 부니아티슈빌리 | Georgia | FR | ko 정보 상자 국적(en 첫 문장 Georgian and French) | 「국적 = 조지아, 프랑스」 |
| 567 | 발렌티나 리시차 | Ukraine | US | ko 정보 상자 국적 | 「국적 = 미국」 |
| 583 | 파보 예르비 | Estonia | US | en 본문 시민권 | 「He obtained American citizenship in 1985」 |
| 615 | 테오도르 쿠렌치스 | Greece | RU | en 「러시아로 귀화한 사람」 분류(첫 문장 Greek and Russian) | 「Category:Naturalized citizens of Russia」 |
| 632 | 다니엘 바렌보임 | Argentina | ES | en 본문 시민권 | 「Barenboim holds citizenship in Argentina, Israel, Palestine, and Spain」 |
| 632 | 다니엘 바렌보임 | Argentina | IL | en 본문 시민권 | 「Barenboim holds citizenship in Argentina, Israel, Palestine, and Spain」 |
| 668 | 이온 마린 | Romania | AT | en 본문 시민권(1988) | 「he received the Austrian citizenship by presidential decree」 |
| 676 | 로베르토 알라냐 | France | IT | en 본문 시민권 | 「while also retaining his previous Italian citizenship」 |
| 752 | 유진 오르만디 | Hungary | US | ko 본문 귀화·정보 상자 국적 미국 | 「1920년 미국으로 건너가 1927년 귀화하였다」 |
| 753 | 바버라 헨드릭스 | United States | SE | en 본문 시민권(스위스는 P27 에 없어 넣지 않음) | 「She is a citizen of Switzerland and of Sweden」 |
| 817 | 네메 예르비 | Estonia | US | en 본문 시민권 | 「He became an American citizen in 1985」 |
| 824 | 기돈 크레메르 | Latvia | DE | en 본문 시민권 | 「obtaining also German citizenship」 |
| 862 | 레오폴드 스토코프스키 | United States | GB | ko 정보 상자 국적(en 첫 문장 British conductor) | 「국적 = 영국」 |
| 913 | 바실리 페트렌코 | Russia | GB | en 본문 시민권 | 「He became a British citizen in 2015」 |

후보로 남긴 16쌍(`decisions/second_nationality.jsonl` verdict=candidate):

| id | 이름 | 지금 값 | 나라 | 까닭 | 인용 |
|---:|---|---|---|---|---|
| 191 | 강주미 | South Korea | DE | 첫 문장 꾸밈말뿐, ko 는 「한국계 독일의」 | 「is a South Korean and German classical violinist」 |
| 208 | 안드라시 쉬프 | 영국/헝가리 | HU | ko 정보 상자뿐이고 같은 칸의 오스트리아는 en 이 버렸다고 적음(솔티 664 와 같게 후보) | 「국적 = 헝가리, 오스트리아, 영국」 |
| 213 | 레이 첸 | 대만/호주 | AU | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「is a Taiwanese-Australian violinist」 |
| 215 | 요요 마 | 프랑스/미국 | US | ko 정보 상자 국적이 「중국계 미국인」, en 은 첫 문장 「American cellist」뿐 | 「국적 = 중국계 미국인」 |
| 266 | 미도리 | Japan | US | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「is a Japanese-born American violinist」 |
| 267 | 이츠하크 펄만 | USA | IL | en 첫 문장 꾸밈말, ko 정보 상자는 「이스라엘계 미국인」 | 「is an Israeli-American violinist」 |
| 284 | 카미유 토마 | France | BE | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「is a Franco-Belgian cellist」 |
| 632 | 다니엘 바렌보임 | Argentina | PS | en 본문이 「명예」 시민권이라고도 적어 애매 | 「accepted honorary Palestinian citizenship」 |
| 634 | 앙드레 프레빈 | United States | DE | 첫 문장 꾸밈말뿐, ko 는 미국만 | 「was a German and American conductor」 |
| 635 | 베르트랑 드 비이 | France | CH | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「is a French and Swiss conductor」 |
| 664 | 게오르그 솔티 | United Kingdom | HU | ko 정보 상자는 헝가리를 적지만 en 은 망명 뒤 사실상 무국적이었다고 적음 | 「being effectively stateless as a Hungarian exile」 |
| 738 | 프리츠 라이너 | Hungary | US | 첫 문장 꾸밈말뿐, ko 는 헝가리 출신 | 「was an American conductor」 |
| 739 | 루돌프 피르쿠슈니 | Czechia | US | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「was a Czech and American classical pianist」 |
| 810 | 로리스 체크나보리안 | Armenia | IR | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「is an Iranian Armenian composer and conductor」 |
| 822 | 존 윌리엄스 | Australia | GB | 첫 문장 꾸밈말뿐 | 「is an Australian and English guitarist」 |
| 827 | 세르히오 티엠포 | Argentina | VE | 첫 문장 꾸밈말뿐, ko 문서 없음 | 「is a Venezuelan-Argentine classical pianist」 |

특히 볼 것:

- 이지윤(244): P27 이 대한민국·일본이지만 en 문서가 없고, ko 문서는 「대한민국의 바이올리니스트」만 적어 일본을 넣지 않았습니다.
- 대니구(195): P27 이 없어 이번 대상이 아닙니다.
- 쉬프(208) 오스트리아: P27 에 있지만 en 문서가 「gave up his Austrian citizenship」이라 넣지 않았습니다.
- 쉬프(208) 헝가리: 근거가 ko 정보 상자 「국적 = 헝가리, 오스트리아, 영국」 하나뿐이고, 같은 칸의 오스트리아는 en 이 버렸다고 적어 솔티와 같게 후보로 남겼습니다. 지금 값 「영국/헝가리」의 뒤 나라입니다.
- 메타(574) 미국: en 문서가 「A permanent resident of the United States, Mehta retains his Indian citizenship」이라 넣지 않았습니다.
- 바렌보임(632) 팔레스타인: 「holds citizenship in … Palestine」과 「honorary Palestinian citizenship」이 함께 있어 후보로 남겼습니다.
- 솔티(664) 헝가리: ko 정보 상자에는 있지만 en 은 망명 뒤 사실상 무국적이었다고 적어 후보로 남겼습니다.

빗금 값의 뒤 나라:

| id | 이름 | 값 | 뒤 나라 | 결과 |
|---:|---|---|---|---|
| 201 | 유자 왕 | 중국/미국 | US | 넣음 |
| 206 | 예브게니 키신 | 러시아/이스라엘 | IL | 넣음 |
| 208 | 안드라시 쉬프 | 영국/헝가리 | HU | 후보(ko 정보 상자뿐) |
| 213 | 레이 첸 | 대만/호주 | AU | 후보(첫 문장 꾸밈말뿐) |
| 214 | 막심 벤게로프 | 이스라엘/러시아 | RU | P27 에 러시아 없음 |
| 215 | 요요 마 | 프랑스/미국 | US | 후보(ko 정보 상자 「중국계 미국인」) |
| 216 | 미샤 마이스키 | 라트비아/이스라엘 | IL | 넣음 |
| 220 | 사이먼 래틀 | 영국/독일 | DE | P27 에 독일 없음 |

### 대표 국적 고치기(202612190012)

리뷰 뒤 리드 결정입니다. 지금 값이 International 이라 대표 국적이 없던 4명 가운데, 202612190005(#210)의 소리타·가르시아처럼 위키데이터 P27 과 위키백과 문서가 같은 나라인 사람만 고쳤습니다.

- `nationality` 칸을 #210 과 같은 영어 국가명으로 바꾸고, 대표 국적 줄(display_order 0, `wikidata+wikipedia`, 근거 문서)을 넣습니다.
- id 와 옛 값(International)이 같을 때만 바꾸고, 국적 줄이 없을 때만 넣습니다.

| id | 이름 | 고친 값 | 코드 | 근거 |
|---:|---|---|---|---|
| 228 | 브루스 리우 | Canada | CA | P27 캐나다, en 「Bruce Liu (…) is a Canadian pianist.」 (oldid=1391837422) |
| 232 | 레오노라 아르멜리니 | Italy | IT | P27 이탈리아, en 「Leonora Armellini (born 25 June 1992) is an Italian pianist.」 (oldid=1307378873) |

보류한 2명(`nationality` International, `nationalities: []` 그대로):

- 하오 라오(231): 위키데이터와 이어져 있지 않습니다.
- 제이제이 준 리 부이(233): P27 은 캐나다지만 en·ko 위키백과 문서가 없습니다.

### 대표 국적(지금 값)이 P27 과 어긋나는 사람

이번에는 고치지 않았습니다. 지금 값은 호환용 칸에서 옮긴 것이라 그대로 두었습니다. 대표 국적(display_order 0)이라 화면에 맨 앞으로 나갑니다.
특히 호프(270)는 `["GB","DE","IE"]` 가 되는데, GB 는 P27·문서 어디에도 없습니다.

- 강주미(191) KR / P27 DE, 유자 왕(201) CN / P27 US, 레이 첸(213) TW / P27 AU, 레비트(249) RU / P27 DE
- 호프(270) GB / P27 DE·IE(en 문서 「He holds Irish and German nationality」), 토마(284) FR / P27 BE, 페트렌코(291) RU / P27 AT·DE
- 베잘리(306) IL / P27 SE, 호로비츠(367) UA / P27 US(UA 는 deprecated), 클라이버(561) AT / P27 DE, 리시차(567) UA / P27 RU·US
- 올솝(585) US / P27 GB, 피르쿠슈니(739) CZ / P27 US, 스토코프스키(862) US / P27 GB

## 다음 일

- 위 「대표 국적이 P27 과 어긋나는 사람」 14명의 대표 국적(12/19 리드 결정: 이번에는 안 고침).
- 하오 라오(231)·제이제이 준 리 부이(233)는 근거가 생기면 같은 규칙으로 고칩니다.

에코·오푸스·빅투아르의 영어 부문(부문 이름끼리 맞춘 것)은 12/19 리드 결정으로 그대로 둡니다.

## 시험

`QP=<qp.sh> bash scripts/test_award_nation.sh`

운영에서 artists·artist_awards 를 읽기 전용으로 내보내 임시 MySQL 8.0 에 올립니다. entity_images 는 정의만, v_artists_full 은 운영 뷰 정의로 만듭니다.

- 국적 1단계: 729줄, 다시 넣으면 0. 줄 없는 연주자 11명(값별 수까지), 값이 대응표와 같음
- 부문 영어: 1,638문장이 모두 1줄, 다시 넣으면 0. 값이 `decisions/category_en.jsonl` 과 같고, 수상 줄의 다른 칸은 그대로. 부문 없는 줄·한글 값 0
- 국적 2단계: 31문장이 모두 1줄, 다시 넣으면 0. 두 나라 이상 28명, 연주자 안 순서 겹침 0
- 대표 국적: 4문장이 모두 1줄, 다시 넣으면 0. 228 Canada·CA, 232 Italy·IT, 줄 없는 연주자 9명(International 2·소련 6·유고슬라비아 1), 국적 줄 전체 762
- artists 는 228·232 말고 그대로
- 저장소 통합 테스트(`tests/artist_nationalities_integration.rs`): 상세(204·186·244·206·495), 목록 100명, 검색 「아르헤리치」의 `nationalities` 와 수상 줄 JSON 칸, 228 의 `["CA"]`
  - 관리자 경로: 시험 연주자를 「캐나다」로 만들고 「중국/미국」「United States」(두 번째 국적이던 US)「미국」「소련」으로 바꿔 대표 줄·경고를 보고 지웁니다.
  - 이 시험으로 `country_code`(ascii_bin)가 BINARY 로 읽혀 디코드가 실패하는 것을 찾아 고쳤습니다.
- HTTP 서버를 띄워 부르지는 않았습니다. 처리기는 저장소 값을 그대로 `Json` 으로 냅니다.
- sqlx MIGRATOR(서버가 넣는 길)로 0007~0012 를 두 번 넣어 mysql 길과 같은 결과인지 봅니다.
- 기대값이 12/19 운영 상태로 박혀 있어, 운영에 넣은 뒤에는 그대로 다시 돌릴 수 없습니다.

## 파일

- `artists.jsonl`·`awards.jsonl`: 12/19 운영 읽기(`tools/export.py`)
- `iso3166_alpha2.json`·`nationality_map.json`: ISO 코드 목록과 국적 값 대응표
- `p27.jsonl`: 이어진 연주자 724명의 P27 전부와 후보 나라(`tools/p27.py`)
- `evidence.jsonl`: 후보 77쌍의 문서 글(`tools/evidence.py`)
- `decisions/second_nationality.jsonl`: 두 번째 국적 판정(`tools/judge.py` 의 판정표, 인용이 원문에 있는지 검사)
- `decisions/category_en.jsonl`: 수상 줄마다 부문 영어·규칙·근거(`tools/category_en_fill.py`)
- `raw/manifest.tsv`: 받은 파일 SHA-256(`raw/wd`·`raw/wiki` 는 커밋하지 않음)
- `tools/make_migrations.py`: migration 0009~0012 생성

## 다시 만들기

```bash
D=seed_pipeline/curation/award-nation-2026-12-19
R=seed_pipeline/curation/award-rebuild-2026-12-19
python3 -I $D/tools/export.py <qp.sh> $D
python3 -I $D/tools/fetch.py iso $D
python3 -I $D/tools/fetch.py entities $D <연주자 QID 목록> artists
python3 -I $D/tools/fetch.py entities $D <P27 나라 QID 목록> countries
python3 -I $D/tools/fetch.py pages $D en <후보 en 제목>; python3 -I $D/tools/fetch.py pages $D ko <후보 ko 제목>
python3 -I $D/tools/p27.py $D && python3 -I $D/tools/evidence.py $D && python3 -I $D/tools/judge.py $D
# #208·#209 폴더를 각각 받아 둔 raw/wd(·raw/wiki)와 함께 임시 폴더에 펼치고, 고친 build.py 를 저장된 found.jsonl 로 돌린다
python3 -I $R/tools/build.py <임시 #208> <임시 #208>/found.jsonl <임시 #208>/name_only.jsonl
python3 -I $R/tools/build.py <임시 #209> <임시 #209>/found.jsonl <임시 #209>/name_only.jsonl
python3 -I $D/tools/category_en_fill.py $D $R <임시 #208> <임시 #209>
python3 -I $D/tools/make_migrations.py $D migrations/202612190009_fill_artist_nationalities_from_legacy.sql \
  migrations/202612190010_fill_artist_award_category_en.sql migrations/202612190011_add_second_artist_nationalities.sql \
  migrations/202612190012_set_primary_nationality_for_international_artists.sql
QP=<qp.sh> bash scripts/test_award_nation.sh
```
