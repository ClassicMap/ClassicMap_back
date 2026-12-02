# 영화 음악 큐를 사운드트랙 음반으로 묶기 (2026-12-03)

12/3 「영화·분류 설계안」 F6 의 사용자 답 「사운드트랙으로 묶죠」를 데이터로 옮긴 기록이에요.
글래스·나이먼·킬라르·멀리 작곡가 화면의 '기타' 갈래에 흩어져 있던 영화 음악 큐를 사운드트랙 음반 한 줄
아래로 모으고, 갈래를 사운드트랙(`screen`/`soundtrack`)으로 채웠어요.
마이그레이션은 `migrations/202612037001_group_film_cues_into_soundtrack_albums.sql` 하나예요.

## 구조

새 구조를 만들지 않았어요. 6차 음반 묶음(`../catalog-wave6-2026-11-10`, 202611100210~0220)과 #86 「McQueen」과 같은 꼴이에요.

- 음반이 한 줄 묶음 작품이 돼요: `type='album'`, `origin='manual'`, `editor_locked=1`, 갈래 `screen`, 형식 `soundtrack`, 연도는 영화 공개 연도(`composition_year`).
- 큐는 그 안 곡(`piece_parts.linked_piece_id`, `EDITOR_REVIEWED`)이 돼요. 이어진 작품은 작곡가 목록 맨 위에서 빠지고 묶음을 펼치면 보여요(`top_level_piece_condition`).
- 곡 순서는 대표 판(공식·가장 이른 판)의 트랙 순서예요. 이 작곡가 곡인데 '기타' 큐가 아닌 트랙은 이름만 넣어요.
- 이미 영화 작품이 있으면(「영화 <디 아워스> 사운드트랙」, 「영화음악 <Dracula>」 등 9곳) 새로 만들지 않아요. part_key 나 이름이 같은 빈 part 가 있으면 그 part 의 `linked_piece_id` 만 채우고(이름·순서 그대로), 없으면 맨 뒤에 part 를 더해요. 이름만 있는 트랙은 더하지 않아요.

## 잠긴 줄

큐 작품은 모두 4·5차 자동 카탈로그가 잠갔어요(`editor_locked=1`). 그래서 빈 칸만 채워요.

- 갈래·형식은 둘 다 NULL 일 때, 연도는 NULL 일 때만 넣어요.
- part 의 `linked_piece_id` 는 NULL 일 때만 채워요.
- **곡 제목은 바꾸지 않았어요.** 6차·#86 은 잠기지 않은 seed 라 「McQueen 중 "Time Lapse"」처럼 바꿨지만, 이번 곡들은 잠겨 있어 「Abandonment」 그대로예요.

다시 넣어도 같아요(시험 DB 에 두 번 넣어 pieces·piece_parts·식별자 해시가 같음을 확인).

## 곡마다 음반 고르기 (`plan.py`)

1. **음반 모음**: 작곡가가 음반 아티스트인 음반(F6 수집), Michael Nyman Band·Michael Nyman Orchestra·Philip Glass Ensemble 이 낸 음반, '음반 못 찾음' 곡의 녹음이 실린 음반(작품 → 녹음 6개까지 → 음반). 이 중 MB 유형에 Soundtrack 이 있거나, 제목이 위키데이터에서 이 작곡가가 음악을 맡은(P86) 영화·TV 이름과 같은 음반만 봐요(킬라르 「König der letzten Tage」는 유형이 Album 뿐이라 이 규칙으로 들어왔어요).
2. **곡 ↔ 음반**: 녹음의 작품 연결(MBID), 그리고 트랙 제목. 트랙 제목은 정규화해서 같고, 그 제목이 이 작곡가의 (모음집·실황이 아닌) 음반들에서 영화 하나에만 나올 때만 써요. 「Main Title」처럼 여러 영화에 나오는 이름은 쓰지 않아요.
3. **고르기**: 모음집·실황·리믹스가 아닌 음반 → 먼저 나온 음반 → 곡이 많이 실린 음반. 모음집·실황에만 있는 곡은 묶지 않아요. 나이먼 「Drowning by Numbers」·「The Draughtsman's Contract」 곡은 모음집 「The Nyman/Greenaway Soundtracks」가 아니라 1988·1982 원래 음반으로 갔어요.
4. **옛 곡을 다시 실은 음반은 그릇으로 쓰지 않아요**: 「Man on Wire」(2008)·「McQueen」(2018). 「History of the Insipid」는 「리버틴」, 「Drowning by Number 2」는 「차례로 익사시키기」로 갔어요.
5. **같은 영화 합치기**: 위키데이터 항목이 같거나 사운드트랙 꼬리를 뗀 제목이 같으면 한 묶음이에요. 「캔디맨」은 2014 음반 + 2001 「The Music of Candyman」이 같은 그릇(32803)으로 갔어요.
6. **part 를 가진 작품은 안 곡으로 넣지 않아요**: 「Anima Mundi」(7곡)처럼 그 자체가 묶음이에요.

## 묶음마다 정한 것 (`albums.tsv`)

- `new`: 곡이 둘 이상인 음반. 제목은 한국어 위키백과 문서가 있는 영화면 「영화 <한국 개봉 제목> 사운드트랙」(문서 제목에서 「(1994년 영화)」 꼬리를 뗌), 없으면 「영화 <원제> 사운드트랙」. 영어 제목은 음반 제목에 Soundtrack 이 있으면 그대로, 없으면 「<원제> (Original Soundtrack)」.
  - TV: 「파친코」는 한국어 위키백과 「파친코 (드라마)」가 있어 「드라마 <파친코> 시즌 1 사운드트랙」, 「Howards End」(2017 미니시리즈)는 문서가 없어 6차 규칙대로 음반 원제예요.
  - 영화로 확인 못 한 음반(나이먼 「The Commissar Vanishes / The Fall of Icarus」)은 음반 원제, 연도 비움.
- `existing`: 이미 있는 영화 작품에 잇기.
- `single`: 곡이 하나뿐인 음반은 6차 규칙대로 묶지 않고 곡의 갈래만 사운드트랙으로(「The Exchange」·「Neverwas Restored」).
- `skip`: 영화 음악이 아닌 음반. 글래스 「A Descent Into the Maelström」(음악극)·「Recording Archive Vol. I: Theater Music」(연극 음악) 36곡은 '기타'로 두었어요. 연주회 곡이 사운드트랙에 실린 경우(나이먼 「1-100」·「Fly Drive」, 글래스 「Mad Rush」)와 올림픽 음악도 그대로예요.

`extra.tsv`: 묶음과 따로 빈 갈래만 채운 영화 음악 작품이에요. 「McQueen」(33888, 2018 다큐멘터리)·「A Brief History of Time」(33863, 1991 다큐멘터리)·「Anima Mundi」(8645, 1992)는 안 곡까지, 「Truman Sleeps」·「Father Kolbe's Preaching」은 MB 상위 작품이 「The Truman Show」라 낱곡으로.
「Prospero's Books」(17627)는 F6 가 part 때문에 '연주회 작품'으로 본 줄이지만 1991 그리너웨이 영화 음악이라 그릇으로 쓰고 갈래를 채웠어요.

## 결과

시험 DB(운영 카탈로그 덤프, 202612036004 까지) + 브랜치 백엔드 `GET /api/composers/<id>/catalog`.

| 작곡가 | 묶은 음반(새로·기존) | 음반 안 곡으로 이은 큐 | 낱곡 갈래만 | 따로 채운 작품 | '기타' 전 → 후 | 사운드트랙 전 → 후 |
|---|---:|---:|---:|---|---:|---:|
| 필립 글래스 (93) | 15 (11·4) | 171 | 1 | Anima Mundi·A Brief History of Time·Truman Sleeps | 266 → 91 | 13 → 28 |
| 마이클 나이먼 (280) | 12 (9·3) | 98 | 1 | McQueen | 231 → 130 | 13 → 25 |
| 보이치에흐 킬라르 (290) | 8 (6·2) | 91 | 2 | - | 129 → 36 | 3 → 11 |
| 니코 멀리 (293) | 6 (6·0) | 116 | 0 | - | 169 → 53 | 0 → 6 |
| 합계 | 41 (32·9) | 476 | 4 | | 795 → 310 | |

- 작곡가 작품 수(`pieceCount`)는 이은 큐만큼 줄어요(글래스 364 → 204, 나이먼 268 → 179, 킬라르 155 → 70, 멀리 199 → 89). 숨긴 작품은 없어요.
- '기타' 감소 = 이은 큐 + 낱곡 + 따로 채운 맨 위 작품(글래스 3·나이먼 2(McQueen·Prospero's Books)·킬라르 1)이에요.
- F6 '음반 못 찾음' 252곡 중 19곡을 더 찾았어요: 킬라르 「König der letzten Tage」 14곡(유형 Album 인 영화 음반)·「피아니스트」·「트루먼 쇼」 각 1곡, 나이먼 「Practical Magic」 2곡·「Prospero's Books」 1곡. 나머지는 녹음이 MB 작품에 이어지지 않았거나 영화 음반이 아닌 음반에만 실려 그대로 두었어요(연주회 작품으로 단정하지 않음). 앙상블 이름(Michael Nyman Band 등)으로 낸 음반은 대부분 작곡가 이름도 같이 달려 있어 새로 나온 사운드트랙 음반이 없었어요.
- 묶지 않은 '사운드트랙 음반 곡' 후보: 무대 음악 음반 36곡(위 `skip`), 연주회 곡 3곡, 이름이 두 영화에 걸친 곡 2곡(글래스 「The Chase」: Illusionist·Undertow, 나이먼 「Car Crash」), 옛 곡 모음에만 실린 곡 2곡(「Trysting Fields / Sheep 'n' Tides」·「Passage De L'Égalité」: Man on Wire), part 를 가진 「Anima Mundi」(그릇으로 갈래만).
- **제목 근거뿐인 연결 24곡**(나이먼 21·글래스 3): 곡 자신의 MB 작품에 녹음이 없고, 음반 트랙과 이름만 같아요(`groups.json` 의 `seed_rgs` 가 `title`). MB 에 같은 이름 작품이 둘 있는 경우(「History of the Insipid」 a6c00913·da8c0e34)가 대부분이고, 글래스 셋은 MB 설명이 「from Cassandra's Dream」·「from Dracula Solo Piano」·「from Neverwas Soundtrack」이에요. 두 작품을 합치지는 않았어요(안 곡으로 잇기만).
- '음반 못 찾음' 수집은 작품마다 녹음 6개까지만 봤어요. 녹음이 7개 넘는 6곡(글래스 5·킬라르 1)은 뒤 녹음을 안 봤어요.
- 새 음반에 이름만 넣은 트랙 중 이미 다른 갈래로 목록 맨 위에 있는 곡 15곡은 음반 안과 목록에 두 번 보여요(예: 나이먼 「가곡 <Fish Beach>」, 킬라르 「Oboe Solo」·「Theme for Oboe and Orchestra」, 글래스 「Deel's Song」). '기타'가 아니라서 잇지 않았어요.
- 따로 본 것(고치지 않음): 나이먼 「영화 <사랑한다면 이들처럼> 사운드트랙: Michael Nyman 1~6」은 이미 사운드트랙 갈래인 낱곡 6줄이라 범위 밖이에요.

## 다시 만들기

`seed_pipeline` 에서(MusicBrainz 는 1.1초 간격·연락처 User-Agent, 응답은 `CM_FETCH_CACHE` 캐시):

1. 입력 `src/`: `candidates.tsv`(F6 목록), `pieces.tsv`·`parts.tsv`(네 작곡가, 운영 읽기 덤프), `composer_rgs.json`(F6 `f6_fetch.py`).
2. `tools/fetch_works.py src/composer_works.json`, `tools/fetch_ensembles.py src/ensemble_rgs.json`, `tools/fetch_unmatched.py src/candidates.tsv <F6 pieces.tsv> src/unmatched_rgs.json`, `tools/wd.py src/screen_works.json`(위키데이터 P86), 연도는 그 영화들의 P577 최소 연도(`src/wd_years.json`).
3. `uv run python curation/soundtrack-albums-2026-12-03/plan.py` → `groups.json`·`groups_draft.tsv`.
4. `albums.tsv`·`extra.tsv` 를 손으로 정하고 `uv run python curation/soundtrack-albums-2026-12-03/build_sql.py ../migrations/202612037001_group_film_cues_into_soundtrack_albums.sql` → `result.tsv`.
5. 시험: `../catalog-wave6-2026-11-10/tools/devdb.sh`·`test_apply.sh`.
