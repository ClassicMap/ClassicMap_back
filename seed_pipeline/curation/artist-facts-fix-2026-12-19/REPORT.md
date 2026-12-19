# 산타 체칠리아 두 행 합치기와 8명 생년·국적 바로잡기 (2026-12-19)

#209 「다음 일」 1·2번과, 리드가 더한 수상 notes 정리·347 수상 후보 재검토입니다. migration 세 개를 만들었고, 운영에는 넣지 않았습니다.

- `migrations/202612190004_merge_santa_cecilia_orchestra.sql`: artists 347 을 680 으로 합칩니다.
- `migrations/202612190005_fix_linked_artist_birth_nationality.sql`: 생년 5명·국적 2명을 고칩니다.
- `migrations/202612190006_clear_symbol_only_award_notes.sql`: 기호뿐인 수상 notes 3줄을 비웁니다.

## 1. 산타 체칠리아 347 → 680

### 같은 악단인 근거

이름이 아니라 아래 근거로 판단했습니다(`decisions/merge.json`).

- 347 은 category orchestra·창단 1908·이탈리아입니다. 소개 글도 「…오케스트라는 1908년 이탈리아 로마에서 창단」이라 악단을 가리킵니다.
- 680 이 이어진 위키데이터 Q1328398 은 관현악단(P31 Q239582)이고 창단(P571)이 1908입니다.
  - en 문서: 「The orchestra was founded in 1908」, it 문서: 「fondata nel 1908」
- ko 문서 「산타 체칠리아 국립음악원 관현악단」 첫 줄이 「산타 체칠리아 국립 아카데미 관현악단」입니다. 347 의 이름과 같은 꼴입니다.
- 347 의 영어 이름은 1585년 음악원(Q181410)의 이름입니다. 하지만 연주자 행이고, 소개 글과 창단 연도가 악단의 것입니다.
- #209 에서 347 로 이름만 맞은 수상 후보 4건(그라모폰 2009·2016, 클래식 브릿 2010, 오푸스 2021)이 모두 「Orchestra (e Coro) dell'Accademia…」와 파파노의 음반입니다.

### 남긴 행: 680

- 680 에는 위키데이터 엔티티·Apple Music 아티스트(2583528)·S 티어가 있습니다.
- 근거 있는 수상 3줄, 연주 크레딧 1줄, 음반 참여 25줄도 모두 680 에 있습니다.
- 347 쪽은 음반 2줄뿐입니다.
- 즐겨찾기는 두 행 모두 0명입니다(12/19 운영 읽기).

### 참조와 처리

artists 를 가리키는 FK 는 8개이고, 모두 `ON DELETE CASCADE` 입니다(information_schema 로 확인).

FK 없이 id 를 드는 칸도 찾아봤습니다. 아래 칸에서 347·680 을 가리키는 줄은 0개였습니다.

- field_provenance·seed_mutations·seed_natural_keys(target_table artists)
- review_queue
- screen_music_cues·performance_listening_notes·sector_featured_pairs 의 JSON

| 표 | 347 | 680 | 처리 |
|---|---:|---:|---|
| recording_contributors | 1 | 25 | 8555 를 지움(아래) |
| recordings | 1 | 10 | 8086 의 artist_id 를 파파노(286)로, 그 밖의 347 음반은 680 으로 |
| artist_awards | 0 | 3 | 겹치면 347 쪽 지움, 아니면 옮김 |
| performance_credits | 0 | 1 | 같음 |
| concert_artists | 0 | 0 | 같음 |
| artist_specialties | 0 | 0 | 같음 |
| user_favorite_artists | 0 | 0 | 같은 사용자가 680 도 담았으면 347 쪽 지움, 아니면 옮김 |
| performances | 0 | 0 | 옮김(유일 키 없음) |

- 지금은 0줄인 표도 적용할 때 줄이 생길 수 있어, 8개 표를 모두 처리합니다.
- 마지막 `DELETE artists 347` 은 8개 표에 347 참조가 0개일 때만 돕니다. 그래서 CASCADE 로 지워지는 줄이 없습니다.

#### recording_contributors 8555 (지움)

- 대상은 6178 「Berlioz: Requiem, Op. 5」(2021, ℗ Koninklijk Concertgebouworkest)의 347 크레딧입니다.
- Apple 앨범 1577799458 표기는 「Chorus of the Accademia Nazionale di Santa Cecilia, Royal Concertgebouw Orchestra, Antonio Pappano & Javier Camarena」입니다.
  - 악단은 콘세르트헤바우이고, 산타 체칠리아는 합창단으로 참여했습니다.
- 680 으로 옮기면 악단 페이지에 사실과 다른 음반이 새로 뜹니다. 합창단 행은 따로 없어 지우기로 했습니다(12/19 리드 결정, B안).
- 합창단 행이 생기면 그때 6178 에 다시 붙입니다.

#### recordings 8086 (옮김)

- 6178 과 UPC·Apple id 가 같은 중복 행입니다(review_queue 302 APPROVED).
- 링크·트랙·참여가 0개라 연주자 상세 음반 목록(recording_contributors 로 읽음)에는 나오지 않습니다.
- 다만 앱의 전체 앨범 목록(`/recordings/browse`)과 `/recordings/8086` 은 `recordings.artist_id` 로 연주자 이름을 붙입니다.
  - 지금은 「산타 체칠리아 국립 아카데미」로 보입니다. 680 으로 옮기면 RCO 앨범이 악단 이름으로 보입니다.
  - 그래서 같은 앨범 6178 의 주 연주자 파파노(286)로 옮깁니다(12/19 리드 결정).
  - 6178 이 286·같은 UPC·같은 Apple id 이고 286 이 파파노일 때만 옮깁니다. 아니면 다음 문장이 680 으로 옮깁니다.
  - 중복(loser) 행이 앨범 목록에 함께 나오는 것은 542줄 전체의 문제라 따로 봐야 합니다.
- 202608050011 이 「loser 행은 지우지 않는다」고 정했으므로, 행은 두고 artist_id 만 옮깁니다.
- Apple 조회 결과는 `raw/apple/lookup_1577799458.json` 에 받아 두고 SHA-256 을 `raw/manifest.tsv` 에 적었습니다.

#### 소개 글

- 680 은 bio·style·bio_en·style_en 이 모두 NULL 입니다. 이럴 때만 347 의 값을 옮깁니다.
  - 옮기지 않으면 지금 공개된 소개 글이 사라집니다.
- 사진·커버(duckduckgo 프록시 썸네일), concert_count 5000·album_count 100, 티어 A 는 옮기지 않습니다.
- 소개 글을 옮기는 것은 12/19 리드가 승인했습니다. 소개 글 작업(bios-artists)은 347·680 을 다루지 않아 겹치지 않습니다.

### 옛 주소

- 합친 뒤 `/artists/347` 은 404 가 아니라 200 과 `null` 을 줍니다(`src/artist/api.rs` 의 `Json<Option<…>>`).
- 앱 1.4.2 `app/artist/[id].tsx` 는 이때 「아티스트 정보를 불러오지 못했어요 / 다시 시도」 빈 화면을 띄웁니다.
- `/artists/347/recordings`·`performances`·`concerts` 는 빈 목록입니다.
- 즐겨찾기·공연·연주에 347 이 없어, 앱 안 링크로 347 에 들어갈 길은 검색 캐시·최근 본 목록·공유 링크 정도입니다.
- 리다이렉트 같은 코드는 바꾸지 않았습니다.

## 2. 8명 생년·국적

### 규칙

- 위키데이터(P569·P27)와 위키백과 문서(en·ko) 하나 이상, 이렇게 근거 둘 이상이 같은 값일 때만 고칩니다.
- 근거가 하나뿐이거나 갈리면 보류합니다.
- 판정은 `tools/judge.py` 가 `raw/` 의 받은 파일로 내고, 결과는 `decisions/facts.jsonl` 에 있습니다.
- 국적은 이 8명이 이미 쓰는 영어 국가명 표기(South Korea·Russia)에 맞췄습니다.
  - 운영에는 Japan 7·일본 17, Spain 6·스페인 3 처럼 영어와 한국어 값이 섞여 있습니다(`nationality_values.json`).

### 고친 값

| id | 이름 | 칸 | 옛 값 | 새 값 | 근거 |
|---:|---|---|---|---|---|
| 193 | 김대진 | 생년 | 1954 | 1962 | 위키데이터 1962-06-04, ko 문서 1962년 6월 4일 |
| 195 | 대니구 | 생년 | 1997 | 1991 | 위키데이터 1991-08-23, ko 문서 1991년 8월 23일 |
| 221 | 라쉬코프스키 | 생년 | 1985 | 1984 | 위키데이터 1984-11-17, en 문서 17 November 1984 |
| 244 | 이지윤 | 생년 | 1997 | 1992 | 위키데이터 1992-08-13, ko 문서 1992년 8월 13일 |
| 313 | 마슬레예프 | 생년 | 1987 | 1988 | 위키데이터 1988-05-04, en 문서 May 4, 1988 |
| 229 | 소리타 | 국적 | International | Japan | 위키데이터 일본, en 문서 「a Japanese classical pianist」 |
| 230 | 가르시아 가르시아 | 국적 | International | Spain | 위키데이터 스페인, en 문서 「a Spanish classical pianist」 |

생년 고침은 5명입니다. #209 목록의 「생년 7명」 가운데 2명은 고칠 칸 값이 없습니다.

- 229 소리타는 칸이 이미 1994(위키데이터·en 문서와 같음)이고, 소개 글만 1990 입니다.
- 192 양인모는 칸·소개 글·위키데이터·문서가 모두 1995 입니다.

### 보류·그대로

- 195 대니구 국적(South Korea 그대로): 위키데이터에 P27 이 없고 en 문서도 없습니다.
  - ko 문서 「미국의 바이올리니스트」, 출생지 시카고 하나뿐이라 보류했습니다.
  - 우리 소개 글은 「한국계 미국인」입니다.
- 244 이지윤 국적(South Korea 그대로): 위키데이터 P27 이 대한민국·일본 둘입니다.
  - ko 문서는 대한민국이고 지금 값도 그와 같아 고치지 않았습니다.
- 192·193·221·313 국적과 229·230 생년은 지금 값이 위키데이터·문서와 같습니다.

### 소개 글 속 생년이 칸과 다른 사람 (글은 고치지 않음)

migration 을 넣은 뒤 기준입니다.

| id | 이름 | 칸 | bio | bio_en |
|---:|---|---|---|---|
| 193 | 김대진 | 1962 | 1954년 출생 | born in 1954 |
| 221 | 라쉬코프스키 | 1984 | 1985년 러시아 출생 | born in Russia in 1985 |
| 229 | 소리타 | 1994 | 1990년 일본 출생 | born in Japan in 1990 |
| 313 | 마슬레예프 | 1988 | 1987년 … 출생 | born in Ulan-Ude, Russia, in 1987 |

## 3. 기호뿐인 수상 notes

- 12/19 운영에서 notes 에 글자·숫자가 하나도 없는 줄(`notes NOT REGEXP '[[:alnum:]]'`)을 모두 찾았습니다. 빈 문자열은 0줄이었습니다.
- 3줄 모두 「—」(U+2014)이고, 202612190001 이 오푸스 클래식 평생 공로상 목록 표의 빈 칸 표시를 그대로 넣은 것입니다.

| 수상 id | 연주자 | 해 | 상 |
|---:|---|---|---|
| 389 | 마르타 아르헤리치(204) | 2026 | 오푸스 클래식 어워드 평생 공로상 |
| 760 | 마리스 얀손스(288) | 2019 | 오푸스 클래식 어워드 평생 공로상 |
| 2359 | 크리스타 루트비히(860) | 2018 | 오푸스 클래식 어워드 평생 공로상 |

- id·artist_id·옛 값(`notes <=> '—'`) 조건으로 NULL 로 바꿉니다.
- #208 도구(`award-rebuild-2026-12-19/tools/build.py`)도 고쳤습니다(12/19 리드 결정).
  - 그대로 두면 다시 돌릴 때 「—」 notes 가 나오고, notes 까지 같은 줄이 없을 때만 넣는 INSERT 라 같은 수상이 한 줄 더 생깁니다.
  - 이제 `clean_note` 가 글자·숫자 없는 notes 를 새 줄·남는 줄 모두 NULL 로 둡니다.
  - 시험: `seed_pipeline/tests/test_award_rebuild_notes.py`(「—」「-」「–」 등은 NULL, 글자가 있으면 그대로).

## 4. 347 수상 후보 4건

#209 `candidates.jsonl` 에서 347 로 이름만 맞은 4건을 다시 봤습니다(`decisions/award_candidates.json`).

- 규칙: 목록 문서의 원문 링크가 Q1328398(680) 문서로 이어질 때만 680 에 넣습니다. 이름만 맞으면 후보로 남깁니다(12/19 리드 결정).
- 링크가 어느 항목인지는 en·de 위키에 물어 확인했습니다(`raw/links/`).

| 해 | 상 | 원문 링크 | 판정 |
|---|---|---|---|
| 2009 | 그라모폰 오페라 | Accademia Nazionale di Santa Cecilia(Q181410, 음악원) | 후보로 남김 |
| 2016 | 그라모폰 오페라(Aida) | Orchestra dell'Accademia…(Q1328398) | 이미 있음(운영 1906) |
| 2010 | 클래식 브릿 비평가상 | 「Orchestra e Coro dell'」+ Accademia…(Q181410) | 후보로 남김 |
| 2021 | 오푸스 클래식 오페라 음반 | de 에 없는 문서(빨간 링크) | 후보로 남김 |

- 넣을 줄이 0이라 0007 migration 은 만들지 않았습니다.

## 시험

`QP=<qp.sh> bash scripts/test_artist_facts_fix.sh`

운영에서 artists 와 참조 표 8개를 읽기 전용으로 내보내 임시 MySQL 8.0 에 올립니다.

- 표는 운영 `SHOW CREATE TABLE` 그대로 만듭니다(CASCADE FK·유일 키 포함). 올리지 않은 표를 가리키는 FK 만 뺍니다.
- 내보낸 값은 임시 폴더에만 두고 끝나면 지웁니다. 사용자 id 도 저장소에 남지 않습니다.
- 운영 질의가 가끔 빈 출력으로 끝나서, 표마다 칸 수와 줄 수를 다시 물어 맞을 때만 올립니다.
- 시험은 그때그때 운영을 내보내고, 기대값(문장별 영향 행 수, 고칠 줄 수)이 12/19 운영 상태로 박혀 있습니다. 그래서 운영에 넣은 뒤에는 그대로 다시 돌릴 수 없습니다(#209 처럼 커밋한 스냅숏이 아님).

시험은 세 가지입니다.

1. 운영 사본
   - 합치기 문장 18개의 영향 행 수: 소개 글 1, 8555 1, 8086→286 1, artists 1, 나머지 0.
   - 다시 넣으면 0.
   - 347 참조 0, 고아 참조 0.
   - 347·680 밖 줄의 체크섬이 그대로이고, recordings 총수도 그대로입니다. recording_contributors 는 1줄 줄었습니다.
   - 생년·국적 문장 7개가 모두 1, 다시 넣으면 0 이고, 값이 `facts.jsonl` 과 같습니다.
   - notes 문장 3개가 모두 1, 다시 넣으면 0 입니다. 기호뿐인 notes 는 3 → 0, NULL notes 는 3 늘었습니다.
2. 합성: 8개 표마다 347 쪽 가짜 줄을 넣었습니다(680 과 겹치는 줄, 안 겹치는 줄, 가짜 사용자·공연 id).
   - 겹치는 줄은 지워지고, 나머지는 680 으로 옮겨집니다.
   - 8086 밖의 347 음반도 하나 넣어 680 으로 가는지 봤습니다.
   - 문장 18개가 모두 1, 다시 넣으면 0, 347 참조·고아 0 입니다.
3. 680 에 소개 글이 이미 있으면 덮지 않습니다.

## 다음 일

- 후보로 남긴 3건(그라모폰 2009, 클래식 브릿 2010, 오푸스 2021)은 독립 근거가 생기면 다시 봅니다.
- 위 표의 소개 글 생년 4명과 대니구 「한국계 미국인」은 소개 글을 다시 쓸 때 맞춥니다.
- 아그레스타(299)는 보류 그대로입니다. 우리 생년 1975, 위키데이터·en 문서 1978 입니다.

## 파일

- `targets.jsonl`: 8명의 지금 생년·국적과 소개 글 속 생년(12/19 운영 읽기)
- `nationality_values.json`: 운영 국적 칸 값별 수
- `decisions/merge.json`: 347=680 판단 근거·참조 수·처리
- `decisions/facts.jsonl`: 8명 판정(위키데이터·문서 값, 문서 고정 판 주소)
- `decisions/award_candidates.json`: 347 수상 후보 4건의 원문 링크 항목과 판정
- `raw/manifest.tsv`: 받은 파일 SHA-256 (`raw/wd`·`raw/wiki`·`raw/apple`·`raw/links` 는 커밋하지 않음)
- `tools/fetch.py`·`export.py`·`judge.py`

## 다시 만들기

```bash
D=seed_pipeline/curation/artist-facts-fix-2026-12-19
cd <받은 파일이 없는 빈 폴더>
python3 -I $D/tools/fetch.py $D
python3 -I $D/tools/export.py <qp.sh> $D
python3 -I $D/tools/judge.py $D migrations/202612190005_fix_linked_artist_birth_nationality.sql
QP=<qp.sh> bash scripts/test_artist_facts_fix.sh
```
