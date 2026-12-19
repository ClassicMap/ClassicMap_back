# 작곡가 국적 여러 개와 연주자 대표 국적 바로잡기 (2026-12-19)

리드 지시 두 가지입니다. migration 네 개를 만들었고, 운영에는 넣지 않았습니다.

- `202612190013_add_composer_nationalities.sql`: `composer_nationalities` 표(DDL)
- `202612190014_fill_composer_nationalities_from_legacy.sql`: 작곡가 국적 1단계, 483명
- `202612190015_add_second_composer_nationalities.sql`: 작곡가 두 번째 국적, 12명 13줄
- `202612190016_fix_artist_primary_nationalities.sql`: 연주자 대표 국적 바로잡기, 11명

연주자 migration 은 맨 뒤 번호의 따로 된 파일이라, 빼도 다른 번호는 그대로입니다. 뺄 때는 함께 고칠 곳이 있습니다.

- `scripts/test_composer_nation.sh` 의 「연주자 대표 국적」 검사 묶음(34문장 등)과 sqlx 기대 목록의 202612190016
- `tests/composer_nationalities_integration.rs` 의 `artist_primary_fix_shows_in_artist_responses`
- 이 보고서 1절, `decisions/artist_primary.jsonl`·`artists.jsonl`·`p27_artists.jsonl`·`evidence_artists.jsonl`

## 1. 연주자 대표 국적(14명)

### 규칙(리드 지시)

- 위키데이터 P27(현대 국가)과 위키백과 문서(en 또는 ko) 첫 문장·정보 상자가 같은 나라를 가리킬 때만 그 나라를 대표(display_order 0)로 합니다.
- 출생지(「Chinese-born」「~ 태생」「~ 출신」)는 나라로 치지 않습니다.
- 지금 대표 나라가 두 근거 어디에도 없으면 그 줄을 뺍니다. 한쪽에라도 있으면(첫 문장 꾸밈말·귀화 분류 등) 뒤로 보냅니다.
- 근거가 갈리면(P27 과 문서가 다른 나라) 그대로 두고 보고합니다.
- `artists.nationality` 칸도 #210·202612190012 와 같은 영어 국가명으로 맞춥니다(id 와 옛 값이 같을 때만).

### 결과

| id | 이름 | 옛 값 | 옛 국적 | 새 값 | 새 국적 | 근거 |
|---:|---|---|---|---|---|---|
| 191 | 강주미 | South Korea | KR | Germany | DE, KR | P27 독일, ko 첫 문장 「한국계 독일의 바이올린 연주자」. KR 은 en 첫 문장 「South Korean and German」에만 있어 뒤로 |
| 201 | 유자 왕 | 중국/미국 | CN, US | United States | US | P27 미국, en 정보 상자 「citizenship = United States」, ko 「국적 = 미국」. CN 은 「Chinese-born」뿐이라 뺌 |
| 213 | 레이 첸 | 대만/호주 | TW | Australia | AU, TW | P27 오스트레일리아, en 첫 문장 「Taiwanese-Australian」(ko 문서 없음). TW 는 뒤로 |
| 249 | 이고르 레비트 | Russia | RU, DE | Germany | DE, RU | P27 독일, ko 「국적 = 독일」. RU 는 en 첫 문장 「Russian-German」에만 있어 뒤로 |
| 270 | 다니엘 호프 | UK | GB, DE, IE | Germany | DE, IE | P27 독일·아일랜드, en 본문 「He holds Irish and German nationality」. GB 는 P27·문서 어디에도 없어 뺌 |
| 284 | 카미유 토마 | France | FR | Belgium | BE, FR | P27 벨기에, en 첫 문장 「Franco-Belgian」(ko 문서 없음). FR 은 뒤로 |
| 291 | 키릴 페트렌코 | Russia | RU, AT | Austria | AT, RU | P27 오스트리아(러시아는 소련뿐), en 「Russian-Austrian」, ko 「러시아-오스트리아 국적」. RU 는 뒤로 |
| 306 | 샤론 베잘리 | Israel | IL | 그대로 | IL | 근거가 갈림: P27 스웨덴, en 첫 문장 「Israeli flautist」(ko 문서 없음) |
| 367 | 블라디미르 호로비츠 | 우크라이나 | UA, US | United States | US | P27 미국(우크라이나는 deprecated), ko 「국적 = 미국」, en 「became an American citizen in 1944」. UA 는 「우크라이나 출신」뿐이라 뺌 |
| 561 | 카를로스 클라이버 | Austria | AT | 그대로 | AT | 근거가 갈림: P27 독일, en·ko 「German-born Austrian」「독일 태생 오스트리아의」(독일은 출생지) |
| 567 | 발렌티나 리시차 | Ukraine | UA, US | United States | US, UA | P27 미국·러시아, ko 「국적 = 미국」. UA 는 en 첫 문장 「Ukrainian」에만 있어 뒤로 |
| 585 | 마린 올솝 | United States | US | 그대로 | US | 이미 맞음: 위키데이터 P27 이 12/19 낮 스냅샷(#211)의 영국(Q145)에서 저녁 스냅샷의 미국(Q30)으로 바뀜. en 첫 문장 「American conductor」 |
| 739 | 루돌프 피르쿠슈니 | Czechia | CZ | United States | US, CZ | P27 미국(체코슬로바키아는 옛 국가), en 「Czech and American」·「eventually became a U.S. citizen」(ko 문서 없음). CZ 는 뒤로 |
| 862 | 레오폴드 스토코프스키 | United States | US, GB | United Kingdom | GB, US | P27 영국, en 「British conductor」, ko 「국적 = 영국」. US 는 en 「Naturalized citizens of the United States」 분류에 있어 뒤로 |

- 바꾼 11명, 그대로 3명(갈림 2·이미 맞음 1). 국적 줄은 넣기 4(191 DE·213 AU·284 BE·739 US), 빼기 3(201 CN·270 GB·367 UA), 순서 바꾸기 나머지입니다.
- 넣은 대표 줄은 `source='wikidata+wikipedia'`, `evidence_url` 은 근거 문서 고정 판입니다. 뒤로 보낸 옛 줄은 `legacy_nationality` 그대로입니다.

### 특히 볼 것

- editor_locked: 14명 모두 `editor_locked=1` 입니다. 운영 `origin=manual` 연주자 549명이 전부 1(칸 기본값)이고, 202612190012 로 고친 228·232 도 1이었습니다. 0012 선례대로 근거 판정 migration 으로 고쳤습니다(리드 확인 필요).
- 강주미(191): `nationality` 가 「South Korea」에서 「Germany」가 되면, 목록 기본 순서의 한국 연주자 섞기(`src/artist/repository.rs` 의 `KOREAN`, nationality LIKE '%Korea%' / '%한국%')에서 빠져 세계 연주자 쪽 순서로 갑니다. en 첫 문장은 한국·독일 둘 다 적습니다.
- 첫 문장이 두 나라를 함께 적는 사람(191·213·249·284·291·739): P27 에 있는 쪽을 대표로, 다른 쪽을 뒤로 보냈습니다.
- 리시차(567): en 첫 문장은 「Ukrainian」뿐이고 ko 만 「미국」입니다. 규칙(en 또는 ko)에 맞아 바꿨지만 문서끼리는 갈립니다.
- 호프(270): 근거가 첫 문장·정보 상자가 아니라 en 본문 국적 문장(「He holds Irish and German nationality」)입니다. 독일·아일랜드의 앞뒤는 문서가 정하지 않아 지금 순서(DE 1, IE 2)와 P27 순서대로 독일을 대표로 했습니다.

## 2. 작곡가 국적 여러 개

### 표

`composer_nationalities(composer_id FK CASCADE, country_code CHAR(2) ascii_bin, display_order, source, evidence_url)`, 기본 키 (composer_id, country_code). `artist_nationalities` 와 같은 꼴입니다.

- `country_code` 는 대문자 두 글자만 받습니다(CHECK).
- `source` 는 `legacy_nationality`·`wikidata+wikipedia`·`admin` 셋입니다(CHECK).
- `composers.nationality` 는 호환용으로 그대로 둡니다.

### 1단계: 지금 값 옮기기(483명)

운영 작곡가 498명, 국적 값 65가지를 `nationality_map.json` 에 하나하나 적었습니다.

- 옮긴 값 63가지 가운데 연주자 대응표와 같은 값(33가지)은 같은 코드입니다. 새로 더한 값은 30가지입니다(`new_values`).
- 빗금 값 7가지 9명(러시아/미국·오스트리아/미국 각 2명, 한국/미국·한국/독일·벨기에/프랑스·독일/프랑스·헝가리/오스트리아)은 앞 나라만 옮겼습니다. 뒤 나라는 2단계 규칙을 따랐고, 9명 모두 2단계에서 들어갔습니다.
- 괄호 값은 괄호 앞 현대 국가로 옮겼습니다. 도시·지역 괄호(독일 (본)·오스트리아 (잘츠부르크)·영국 (잉글랜드)·이탈리아 (베네치아)·독일 (아우크스부르크)·독일 (바이에른))와, 옛 나라 이름이 든 괄호 아래 4가지입니다.

| 값 | 코드 | 작곡가 |
|---|---|---|
| 체코 (보헤미아) | CZ | 요한 슈타미츠(24)·드보르자크(45)·스메타나(58) |
| 오스트리아 (보헤미아) | AT | 말러(49) |
| 러시아 (소련) | RU | 쇼스타코비치(83)·프로코피예프(84) |
| 아르메니아 (소련) | AM | 하차투리안(101) |

  리드가 「보헤미아 왕국·소련은 옛 국가」라고 했으므로 이 4가지를 빈 배열로 바꾸려면 대응표 `map` 에서 빼고 `skip` 으로 옮긴 뒤 다시 만들면 됩니다(리드 확인 필요).

옮기지 않은 값(15명, 국적 줄 없음 → `nationalities: []`):

| 값 | 작곡가 |
|---|---|
| 소련(11) | Vsevolod Zaderatsky(143), Konstantin Listov(156, 숨김), Eduard Khagagortyan(189), 빅토르 코센코(221), Klimenty Korchmaryov(240), Vano Muradeli(244), 펠릭스 블루멘펠트(245), Nikolai Golovanov(315), Fikret Amirov(350), Pavel Chesnokov(389), Elena Gnesina(402) |
| 체코슬로바키아(4) | Bedřich Nikodem(152, 숨김), 요제프 수크(207), Jaroslav Krombholc(317, 숨김), Jaroslav Doubrava(356) |

나라별 대표 국적 수: FR 68, US 65, DE 53, IT 32, GB 25, ES 25, AT 20, PL 19, JP 19, RU 15, BE 13, KR 13, CZ 9, HU 9, NO 8, CA 8, NL 8, AU 7, FI 6, CH 6, BR 5, SE 5, DK 4, AR 4, VE 4, GR 4, IL 4, TR 3, MX 3, AM 2, CU 2, PT 2, RO 2, BG 1, IE 1, IS 1, ZA 1, CN 1, GT 1, EC 1, IR 1, CO 1, PE 1, HR 1(44가지).

### 2단계: 두 번째 국적(12명 13줄)

연주자(202612190011)와 같은 규칙입니다.

- 위키데이터와 이어진 작곡가 497명(전원 P31 Q5)만 봅니다. 대표 국적이 없는(옛 국가) 15명은 뺍니다.
- P27 진술 가운데 deprecated 순위와 끝난 때(P582)가 붙은 것은 뺍니다.
  - 규칙 변경 하나: 작곡가는 끝난 해가 죽은 해와 같으면(죽어서 끝난 것) 끝난 것으로 보지 않습니다. 영향은 프랑크(40) 프랑스 하나입니다(P27 프랑스 P582 1890 = 죽은 해).
- 나라 항목이 현행 ISO 코드(P297)를 갖고 폐지(P576)가 없을 때만 코드로 바꿉니다. 그레이트브리튼 왕국·러시아 제국·오스트리아 제국·프로이센 등은 여기서 빠집니다.
- 그 나라를 위키백과 문서(en 또는 ko)가 국적·시민권·귀화로 적을 때만 넣습니다. 첫 문장 꾸밈말·출생지만으로는 넣지 않습니다.
- `display_order` 는 대표(0) 다음 빗금 뒤 나라 1, 나머지는 나라 코드 순입니다.

후보는 14명 20쌍이었고, 넣기 13쌍, 넣지 않음 7쌍입니다.

| id | 이름 | 지금 값 | 국적 | 근거 | 인용 |
|---:|---|---|---|---|---|
| 28 | 쇼팽 | 폴란드 | PL, FR | en·ko 본문 시민권(1835) | 「after receiving French citizenship in 1835」 |
| 40 | 프랑크 | 벨기에/프랑스 | BE, FR | en 본문 국적(1872)·귀화 분류 | 「he took French nationality」 |
| 51 | 라흐마니노프 | 러시아/미국 | RU, US | en 본문 귀화(1943) | 「became naturalised American citizens」 |
| 57 | 오펜바흐 | 독일/프랑스 | DE, FR | en 본문 시민권·ko 정보 상자 | 「granted him French citizenship」 |
| 81 | 스트라빈스키 | 러시아/미국 | RU, US, FR | en 본문 시민권(1945)·귀화(1934), ko 귀화 분류 둘 | 「In 1945, Stravinsky received American citizenship」「Stravinsky became a naturalized French citizen」 |
| 82 | 쇤베르크 | 오스트리아/미국 | AT, US | en·ko 본문 시민권(1941) | 「In 1941, he became a U.S. citizen.」 |
| 85 | 버르토크 | 헝가리 | HU, US | en 본문 시민권(1945) | 「he became a US citizen in 1945 shortly before his death」 |
| 90 | 윤이상 | 한국/독일 | KR, DE | en 본문 시민권(1971) | 「In 1971, he obtained German citizenship」 |
| 102 | 백남준 | 한국/미국 | KR, US | en 본문 귀화 | 「Paik became a naturalized American citizen」 |
| 106 | 힌데미트 | 독일 | DE, US | en 본문 시민권(1946)·ko 귀화 분류 | 「Hindemith became a U.S. citizen in 1946」 |
| 499 | 리게티 | 헝가리/오스트리아 | HU, AT | en 본문 시민권(1968)·ko 정보 상자 | 「He became an Austrian citizen in 1968」 |
| 503 | 크라이슬러 | 오스트리아/미국 | AT, US | en 본문 귀화(1943) | 「becoming a naturalized citizen in 1943」 |

넣지 않은 7쌍: 바그너(31) 오스트리아·스위스·이탈리아(문서에 국적 없음, 거주뿐), 부르크뮐러(72) 프랑스(활동만, ko 「프랑스에 거주한 독일인」 분류), 스트라빈스키(81) 스위스(거주뿐), 쇤베르크(82) 독일(en 「never sought German citizenship」), 백남준(102) 독일(활동만).

리드가 물은 사람:

- 스트라빈스키: 프랑스·미국 둘 다 근거가 맞아 들어갑니다(`["RU","US","FR"]`).
- 라흐마니노프: 미국이 들어갑니다(`["RU","US"]`).
- 헨델(6): P27 이 브란덴부르크-프로이센·그레이트브리튼 왕국·신성 로마 제국뿐이라 현대 국가가 없어 영국이 들어가지 않습니다(`["DE"]`).
- J.C. 바흐(23): P27 영국(United Kingdom)은 deprecated 라 빠집니다.

### 대표 국적(지금 값)이 P27 현대 국가와 어긋나는 작곡가

이번에는 고치지 않았습니다. 숨기지 않은 작곡가 60명이고, 대부분 옛 국가 시대 사람이라 P27 에 현대 국가가 없어서입니다(바흐·비발디·베토벤·차이콥스키 등). 프랑크(40)는 P27 벨기에가 1870년에 끝났고 en·ko 첫 문장이 「French composer」「프랑스 작곡가」라, 대표를 프랑스로 바꿀지는 따로 정할 일입니다.

## 3. API

- 작곡가를 내보내는 응답에 `nationalities: string[]`(ISO 3166-1 alpha-2, `display_order` 순, 없으면 `[]`)를 더했습니다.
  - `nationality` 가 나가는 곳은 `Composer`(목록 `GET /composers`·검색 `GET /composers/search`)와 `ComposerWithMajorPieces`(상세 `GET /composers/{id}`) 둘입니다. `GET /composers/with-performances` 는 국적을 내지 않습니다.
  - 목록·검색은 `composer_id IN (…)` 한 번으로 채웁니다.
  - 기존 `nationality` 는 그대로 나갑니다.
- 관리자 `POST /composers`·`PUT /composers/{id}` 가 `nationality` 를 넣거나 바꾸면 연주자와 같게 대표 국적 줄(display_order 0, `source='admin'`)을 맞춥니다. 대응 못 하는 값(소련·체코슬로바키아 등)이면 표는 그대로 두고 경고 로그만 남깁니다.
- 대응표·국적 읽기·대표 줄 맞추기는 `src/nationality.rs`(라이브러리) 한 곳으로 옮겼습니다. 연주자·작곡가 저장소가 함께 씁니다.
  - 표는 202612190009(연주자, 98값)와 202612190014(작곡가, 63값)의 합집합(128값)입니다. 같은 값은 같은 코드인지, 표가 두 migration 의 합과 같은지, 두 curation 대응표와 같은지 단위 테스트가 봅니다.
  - 연주자 관리자 경로도 새 값(「한국」「덴마크 왕국」 등)을 받게 됐습니다.

응답 예(운영 사본에 migration 을 넣은 뒤):

```
81 스트라빈스키 러시아/미국 ["RU","US","FR"]   51 라흐마니노프 ["RU","US"]   40 프랑크 ["BE","FR"]
6 헨델 ["DE"]   15 베토벤 「독일 (본)」 ["DE"]   83 쇼스타코비치 「러시아 (소련)」 ["RU"]   143 Zaderatsky 「소련」 []
```

## 4. 데이터에 나오는 나라 코드(프런트 나라 이름 표와 맞출 것)

- 작곡가: AM AR AT AU BE BG BR CA CH CN CO CU CZ DE DK EC ES FI FR GB GR GT HR HU IE IL IR IS IT JP KR MX NL NO PE PL PT RO RU SE TR US VE ZA(44가지)
- 연주자 대표 국적 바로잡기로 새로 들어가는 코드: DE·AU·BE·US(모두 이미 있던 코드)
- 프런트 `lib/data/nationalities.ts`(front-cnation 2b4d3a7)와 맞대 보면 **EC(에콰도르)·GT(과테말라)** 가 없습니다. 둘 다 작곡가 한 명씩입니다(Ecuador·Guatemala 값).

## 시험

`QP=<qp.sh> PYTHON=python3.12 bash scripts/test_composer_nation.sh`

운영에서 artists·artist_awards·artist_nationalities·composers·pieces·piece_parts·composer_major_pieces 를 읽기 전용으로 내보내 임시 MySQL 8.0 에 올립니다. entity_images 는 정의만, v_artists_full·v_composers_full 은 운영 뷰 정의로 만듭니다.

- 작곡가 1단계: 483줄, 다시 넣으면 0. 줄 없는 작곡가 소련 11·체코슬로바키아 4, 값이 대응표와 같음
- 작곡가 2단계: 13문장이 모두 1줄, 다시 넣으면 0. 두 나라 이상 12명, 순서 겹침 0, 값이 판정 파일과 같음
- composers 는 그대로
- 연주자 대표 국적: 34문장이 모두 1줄, 다시 넣으면 0(artists 칸 포함). 11명의 nationality·국적 순서가 판정 파일과 같고 display_order 가 0부터 이어짐. 306·561·585 그대로, 다른 연주자·다른 국적 줄 그대로
- 저장소 통합 테스트(`tests/composer_nationalities_integration.rs`): 작곡가 상세 8명·소련 143 의 `[]`, 목록 100명, find_all, 검색 「스트라빈스키」, 연주자 상세 6명
- 연주자 통합 테스트(`tests/artist_nationalities_integration.rs`)도 다시 돌립니다. 연주자 관리자 경로가 공용 함수로 바뀌었기 때문입니다.
  - 관리자 경로: 시험 작곡가를 「덴마크 왕국」으로 만들고 「러시아/미국」「독일 (본)」「미국」(두 번째 국적이던 US)「United States」「체코슬로바키아」로 바꿔 대표 줄·경고를 보고 지웁니다.
- sqlx MIGRATOR(서버가 넣는 길)로 0013~0016 을 두 번 넣어 mysql 길과 같은 결과인지 봅니다.
- HTTP 서버를 띄워 부르지는 않았습니다. 처리기는 저장소 값을 그대로 `Json` 으로 냅니다.
- 기대값이 12/19 운영 상태로 박혀 있어, 운영에 넣은 뒤에는 그대로 다시 돌릴 수 없습니다.

## 파일

- `composers.jsonl`·`artists.jsonl`: 12/19 운영 읽기(`tools/export.py`, 연주자는 14명과 지금 국적 줄)
- `nationality_map.json`: 작곡가 국적 값 대응표(`map`·`skip`·`slash_rest`·`new_values`)
- `p27_composers.jsonl`·`p27_artists.jsonl`: P27 전부와 후보(`tools/p27.py`)
- `evidence_composers.jsonl`·`evidence_artists.jsonl`: 후보 문서 글(`tools/evidence.py`)
- `decisions/composer_second_nationality.jsonl`·`decisions/artist_primary.jsonl`: 판정(`tools/judge.py` 의 판정표, 인용이 원문에 있는지 검사)
- `raw/manifest.tsv`: 받은 파일 SHA-256(`raw/wd`·`raw/wiki` 는 커밋하지 않음)
- `tools/make_migrations.py`: migration 0014~0016 생성
- ISO 코드 목록은 `award-nation-2026-12-19/iso3166_alpha2.json` 을 그대로 씁니다.

## 다시 만들기

도구는 python 3.10 이상이 필요합니다(이 맥의 `/usr/bin/python3` 3.9 는 안 됨).

```bash
P=python3.12
D=seed_pipeline/curation/composer-nation-2026-12-19
A=seed_pipeline/curation/award-nation-2026-12-19
$P -I $D/tools/export.py <qp.sh> $D
$P -I $A/tools/fetch.py entities $D <작곡가 QID 목록> composers
$P -I $A/tools/fetch.py entities $D <연주자 14명 QID 목록> artists
$P -I $A/tools/fetch.py entities $D <P27 나라 QID 목록> countries
$P -I $D/tools/p27.py $D $A
$P -I $A/tools/fetch.py pages $D en <후보 en 제목>; $P -I $A/tools/fetch.py pages $D ko <후보 ko 제목>
$P -I $D/tools/evidence.py $D && $P -I $D/tools/judge.py $D
$P -I $D/tools/make_migrations.py $D $A migrations/202612190014_fill_composer_nationalities_from_legacy.sql \
  migrations/202612190015_add_second_composer_nationalities.sql migrations/202612190016_fix_artist_primary_nationalities.sql
QP=<qp.sh> PYTHON=$P bash scripts/test_composer_nation.sh
```
