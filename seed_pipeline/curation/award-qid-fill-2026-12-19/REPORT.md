# QID 없는 보이는 연주자 24명: 위키데이터 잇기와 수상 다시 모으기 (2026-12-19)

#208(수상 기록 다시 세우기)은 위키데이터 QID 로만 연주자를 이었기 때문에, QID 가 없는 보이는 연주자 24명의 수상은 넣지 못했습니다.
이 폴더는 그 24명의 위키데이터 항목을 찾아 확인하고, 확정한 사람만 엔티티에 이은 뒤 #208 도구로 수상을 다시 모은 기록입니다.

## 요약

- 24명 가운데 9명을 확정했고 15명은 보류했습니다.
  - 확정한 9명은 모두 두 가지 넘는 독립 근거가 맞았습니다. 이름만으로 확정한 사람은 없습니다.
  - 보류는 위키데이터 항목이 없음 11명, 다른 사람으로 보이는 약한 후보 3명, 중복 행 1명입니다.
- `migrations/202612190002_link_artist_wikidata_qids.sql`: 9명을 엔티티에 잇습니다.
  - 엔티티 9개, 이름 18줄(ko·en), 외부 식별자 34줄(wikidata 9, viaf·isni·lccn·gnd·musicbrainz 25)을 넣습니다.
  - `artists.authority_entity_id` 는 9줄만 채웁니다.
- `migrations/202612190003_add_awards_for_linked_artists.sql`: 그 가운데 4명에게 수상 6줄을 넣습니다.
  - 운영 2,368줄 가운데 지우거나 고치는 줄은 없습니다. 적용하면 2,374줄이 됩니다.
- 두 migration 모두 다시 넣으면 모든 문장이 0줄입니다.

## 24명 판정

판정과 근거(인용·고정 판 주소)는 `decisions/qid.jsonl` 에 있습니다.

### 확정 9명

| id | 이름 | QID | 맞은 근거 | 우리 값과 다른 점 |
|---:|---|---|---|---|
| 192 | 양인모 | Q23829586 | 근거 있는 기존 줄(파가니니 2015·시벨리우스 2022)이 en 문서와 같음, 생년 1995, bio 의 학력 | 없음 |
| 193 | 김대진 | Q9298953 | 기존 줄(클리블랜드 1985)이 en 문서의 카사드쉬 콩쿠르 1985 우승과 같음, bio 의 한예종·줄리어드 | 생년 1954 → 문서 1962 |
| 195 | 대니구 | Q113490321 | DB 음반 3장이 ko 문서 음반 목록과 같음, bio 의 뉴잉글랜드 음악원·생년 1991 | birth_year 칸 1997(같은 행 bio 는 1991), 국적(문서는 미국) |
| 221 | 일리야 라쉬코프스키 | Q1659273 | 기존 줄(하마마쓰 2012·퀸 엘리자베스 2007)이 en 문서와 같음 | 생년 1985 → 문서 1984 |
| 229 | 소리타 교헤이 | Q17160446 | 기존 줄(쇼팽 2021 2위)이 en 문서와 같음, bio 의 재팬 내셔널 오케스트라 창단, 생년 1994 | bio 의 생년 1990, 국적 International |
| 230 | 마르틴 가르시아 | Q108915116 | 기존 줄(쇼팽 2021 3위)이 en 문서와 같음, 생년 1996, bio 의 스페인 출생 | 국적 International |
| 244 | 이지윤 | Q85984134 | DB 음반 3장이 ja 문서 디스코그래피와 같음, bio 의 생년 1992·베를린 활동 | birth_year 칸 1997(같은 행 bio 는 1992) |
| 299 | 마리아 아그레스타 | Q16977426 | bio 의 라 스칼라·베르디·푸치니 주역이 en 문서와 맞음, 소프라노·이탈리아 | 생년 1975 → 문서 1978 |
| 313 | 드미트리 마슬레예프 | Q20635115 | 기존 줄(차이콥스키 2015 우승)이 en 문서와 같음, bio 의 울란우데 출생 | 생년 1987 → 문서 1988 |

`birth_year` 칸과 `bio` 가 서로 다른 행이 있어, 생년 하나만으로는 확정하지 않았습니다.
근거 있는 기존 수상 줄, DB 음반, bio 의 구체적 사실(학교·출생지·창단한 악단)을 문서와 대조한 것을 주 근거로 썼습니다.
우리 행의 생년·국적은 이번 PR 에서 고치지 않았습니다.

### 보류 15명

- 위키데이터 항목 없음(11명): 임효선(198), 하오 라오(231), 나두리(238), 김준찬(239), 황준호(240), 송현아(242), 김태현(243), 배희철(245), 김진희(246), 김문성(248), 한경arte필하모닉(927)
  - 한국어·영어 이름과 다른 로마자 표기로 찾았지만 같은 악기·직업의 음악가 항목이 없었습니다.
- 약한 후보(3명): 이름만 같고 다른 사람으로 보여 잇지 않았습니다.
  - 권형준(194): Q18683685 는 1989년생 코미디언입니다.
  - 백민경(237): Q110951880 은 화학자입니다.
  - 이택기(247): Q139907624 는 생년·직업·문서가 없어 첼리스트인지 확인할 수 없습니다.
- 중복 행(1명): 산타 체칠리아 국립 아카데미(347)
  - 맞는 항목은 Q1328398(산타 체칠리아 국립 아카데미 관현악단)입니다. 이 QID 는 이미 artists 680(산타 체칠리아 국립음악원 관현악단)의 엔티티에 있습니다.
  - `external_identifiers` 는 (namespace, external_id) 가 유일하고 `artists.authority_entity_id` 도 유일하므로, 같은 악단의 두 행을 합칠지 정해야 합니다.
  - Q181410 은 1585년에 세운 음악원(기관)이라 악단이 아닙니다.

## 엔티티 잇기 방식

`202610110001`(WDR 교향악단, artists 341)과 같은 방식입니다.

- `authority_entities.id` 는 그 위키데이터 항목에 실린 강한 식별자(wikidata·viaf·isni·lccn·gnd·musicbrainz_artist)를 `ns:value` 로 정렬해 이은 문자열의 uuid5 입니다.
  - 기존 엔티티(예: 반 클라이번 `9d90a8fc-…`)로 같은 규칙인지 확인했습니다.
- `entity_kind` 'person', `editorial_status` 'IDENTIFIERS_MATCHED', `origin` 'manual', `editor_locked` 1 입니다.
- `entity_names` 에는 우리 `artists` 행의 이름(ko)과 `english_name`(en)을 그대로 넣었습니다. API·화면은 이 표를 읽지 않으므로 보이는 이름은 바뀌지 않습니다.
- `external_identifiers` 는 한 줄씩 넣고, 같은 (namespace, external_id) 가 있으면 넣지 않습니다.
- `artists` 는 id·`authority_entity_id IS NULL`·`english_name`·`origin` 이 내보낸 때와 같고, 그 엔티티에 이어진 다른 행이 없을 때만 채웁니다.
- 넣기 전에 새 엔티티 id 9개·식별자 34개·대상 행 9개를 운영에 읽기 전용으로 물어, 이미 있는 값이 0개인 것을 확인했습니다(`decisions/prod_check.json`).

## 수상 다시 모으기

#208 도구(`../award-rebuild-2026-12-19/tools`)를 고치지 않고 그대로 돌렸습니다. 범위(54가지 상)·원칙(문서 링크→QID→연주자, 순위 있는 줄만)도 같습니다.

- 입력은 #208 의 받은 파일에 아래 셋을 더한 것입니다(`tools/prepare.py`).
  - `artists.jsonl`: 확정 9명에게 QID 를 채웠습니다(migration 을 넣은 뒤의 상태).
  - `raw/wd/artists.json`: 확정 9명의 위키데이터 항목(`raw/wd/qidfill_entities.json`)을 더했습니다.
  - `raw/wd/redirects_{en,ko,de,fr}.json`: 그 사람 문서로 오는 넘겨주기(`raw/wd/qidfill_redirects_*.json`, 예: Ilya Rashkovsky → Ilya Rashkovskiy)를 더했습니다.
- 기존 운영 2,368줄과 견주면 넣기 6줄, 지우기 0줄, 고치기 0줄입니다.
- 확정한 사람의 근거 있는 기존 줄 8개(24·25·26·73·74·197·244·245)가 모두 목록에서 다시 잡혀 겹침으로 처리됐습니다.

### 사람별 늘어난 수상

| id | 이름 | 넣는 줄 | 근거 |
|---:|---|---|---|
| 192 | 양인모 | 예후디 메뉴인 콩쿠르 2014 시니어 2위, 대원음악상 2019 신인상 | en·ko 목록 문서 |
| 193 | 김대진 | 대원음악상 2017 대상 | ko 목록 문서 |
| 221 | 일리야 라쉬코프스키 | 에네스쿠 콩쿠르 2014 피아노 2위, 루빈스타인 콩쿠르 2011 3위 | en 목록 문서 |
| 230 | 마르틴 가르시아 | 클리블랜드 콩쿠르 2021 우승 | en 목록 문서 |

- 양인모의 파가니니 2015·시벨리우스 2022 우승은 이미 운영에 근거와 함께 있어(줄 25·24) 새로 넣지 않았습니다.
- 대니구·소리타·이지윤·아그레스타·마슬레예프는 범위 안 상 가운데 새로 넣을 것이 없었습니다.

### 연주자 문서 대조

확정 9명의 문서를 읽어 목록에 빠진 범위 안 수상이 있는지 봤습니다. 넣을 줄은 없었습니다.

- 라쉬코프스키: 롱티보 2001·하마마쓰 2012 등이 문서에 있습니다. 롱티보·자엔·홍콩·비아나 다 모타·캄피요스는 범위 밖입니다.
  - 차이콥스키 2015 「Jury Discretionary Award」는 순위 없는 특별상이라 #208 원칙(순위 있는 줄만)대로 넣지 않았습니다.
- 이지윤: 오이스트라흐 2013 우승·칼 닐센 2016 1위는 범위 밖입니다. 퀸 엘리자베스 2015 바이올린은 순위 없는 입상이라 넣지 않았습니다.
- 양인모: 요아힘 2012 4위·무네츠구 2013·CAG 2014 는 범위 밖입니다.
- 아그레스타: 이탈리아 음악비평가상 2014 는 범위 밖입니다.
- 김대진: 음악협회 「올해의 음악가」 2002 는 범위 밖입니다.

### 보류한 사람의 후보

- 임효선(198): 비오티 콩쿠르 2003 우승이 목록에 이름(Hyo-Sun Lim)으로만 있어 `candidates.jsonl` 에 남겼습니다.
- 산타 체칠리아(347): 그라모폰 2009·2016, 클래식 브릿 2010, 오푸스 2021 이 이름으로만 맞아 후보로 남겼습니다.

## 시험

- `scripts/test_artist_qid_fill.sh` 를 돌렸습니다.
  - 운영에서 내보낸 연주자 741명·연주자에 이어진 엔티티 717개와 그 위키데이터 식별자·수상 2,368줄을 임시 MySQL 8.0 에 올렸습니다.
  - 표는 운영 `SHOW CREATE TABLE` 과 같은 칸·유일 키·외래 키·CHECK 를 썼습니다(`artists` 는 쓰는 칸만).
  - 두 migration 의 문장 76개가 모두 영향 행 수 1 이었고, 다시 넣었을 때 바뀐 문장은 0개, 표 체크섬이 같았습니다.
  - 적용 뒤 수상 2,374줄, 겹친 줄 0, 같은 QID 를 쓰는 연주자 0 이었습니다.
  - 이어진 연주자와 QID 가 `decisions/qid.jsonl` 의 확정 9명과 같았습니다.
  - 두 파일을 통째로 넣는 데 처음 약 0.15초, 두 번째 약 0.1초였습니다(이 맥의 docker MySQL).

## 파일

- `targets.jsonl`: 대상 24명(운영에서 읽은 이름·분류·생년·국적·bio, 다른 로마자 표기)
- `decisions/qid.jsonl`: 24명 판정(확정·보류 종류, 맞은 근거와 다른 점, 출처)
- `decisions/entities.jsonl`: 확정 9명의 엔티티 id 와 식별자
- `decisions/prod_check.json`: 넣을 값이 운영에 있는지 물은 결과
- `decisions/insert.jsonl`·`update.jsonl`·`delete.jsonl`·`exclude.jsonl`: #208 도구 산출(`exclude.jsonl` 은 #208 에서 그대로 가져옴)
- `artists.jsonl`·`awards.jsonl`·`entities.jsonl`: 12/19 운영에서 읽기 전용으로 내보낸 값(`artists.jsonl` 은 `prepare.py` 가 확정 QID 를 채운 뒤)
- `found.jsonl`·`name_only.jsonl`·`candidates.jsonl`: #208 도구 산출
- `raw/manifest.tsv`: 받은 파일 SHA-256. #208 의 받은 파일은 #208 manifest 와 SHA 를 대조해 350개가 모두 같은 것을 확인하고 복사했습니다.
  - `raw/wd/artists.json`·`redirects_*.json` 은 `prepare.py` 가 더한 뒤라 #208 의 SHA 와 다릅니다. 더한 파일(`qidfill_*`)의 SHA 는 manifest 에 있습니다.
  - `raw/wiki`·`raw/wd`·`raw/article/wiki` 는 커밋하지 않습니다.
- `tools/`: 후보 찾기(`find_qid.py`), 내보내기(`export.py`), 입력 합치기(`prepare.py`), 운영 대조(`check_prod.py`), migration 만들기(`make_migrations.py`)

## 다시 만들기

```bash
D=seed_pipeline/curation/award-qid-fill-2026-12-19
T=seed_pipeline/curation/award-rebuild-2026-12-19/tools
cd <받은 파일이 없는 빈 폴더>
python3 -I $D/tools/export.py <qp.sh> $D
python3 -I $D/tools/prepare.py $D
python3 -I $T/extract.py $D $D/found.jsonl $D/name_only.jsonl
python3 -I $T/build.py $D $D/found.jsonl $D/name_only.jsonl
python3 -I $D/tools/make_migrations.py $D migrations/202612190002_link_artist_wikidata_qids.sql \
  migrations/202612190003_add_awards_for_linked_artists.sql
python3 -I $D/tools/check_prod.py <qp.sh> $D
bash scripts/test_artist_qid_fill.sh
```

## 정할 것

1. 산타 체칠리아 두 행(347·680)을 합칠지. 합치면 347 의 수상 후보 4건도 링크로 이을 수 있습니다.
2. 확정 9명 가운데 7명의 `birth_year`·`bio` 생년과 3명의 국적이 문서와 다릅니다. 고칠지와 어느 값을 따를지.
3. 하오 라오(231)의 근거 있는 기존 줄 「쇼팽 2021 Finalist」(줄 251)는 순위 없는 줄이지만 #208 에서 남긴 줄입니다. 그대로 둘지.
