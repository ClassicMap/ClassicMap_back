# 단악장 곡 전곡 모드 첫 묶음 (2026-12-12-a)

악장이 없는 단악장 곡(`piece_parts` 0개) 20곡, 연주 60개에 원본 파일과 WORK 줄을 붙여요. 이 둘만 넣으면 지금 계약 그대로 「전곡 듣기」가 켜져요.
전곡 정렬 지도는 지금 형식(`media_alignments`, 악장 단위)에 들어가지 않아요. 그래서 이번 PR 에서는 별도 초안 파일로만 계산해 뒀어요.

> 사용자 결정(2026-12-12): A 로 가요. 계약을 넓히기 전에 원본 파일과 WORK 줄만 먼저 공개해요. 전곡 지도는 `work-alignments.draft.jsonl` 로 계산만 해 두고 적재하지 않아요. 계약을 넓힌 뒤 새 표 `media_work_alignments` 로 넣어요.

## 왜 지도가 따로인가

- `media_alignments.piece_part_id` 는 NOT NULL 이고 PK 와 `piece_parts` FK 에 묶여 있어요(`202612100801`). 적재기와 API 도 악장 단위예요.
- 프런트(`origin/main`)도 악장이 없으면 몇 가지 기능이 꺼져요.
  - `focus-compare.tsx` `focusWindowOf`: `media.part` 가 없으면 null 이라서 1:1 은 띠 클립으로만 틀어요.
  - `use-listening-guide.ts` `useMovementClock`: `media.parts.length > 0` 일 때만 켜져요.
  - `play-window.ts` `sameSourceMoment`: 띠 안은 클립 지도로 맞추고, 띠 밖은 WORK 안 비율로 어림해요.
- `media.work` 는 악장 없이도 나가요(`src/comparison/model.rs`: 「악장 줄이 없으면(단악장 등) `part` null」).

## 파일

| 파일 | 내용 | 적재 |
|---|---|---|
| `media-files.jsonl` | 원본 파일 60개(`v2-fs720`, 644MB). 클립과의 시간축 어긋남은 모두 0ms 예요. `warmedAt` 은 없어요 | `media-files-load-job.yaml --publish`(데운 뒤) |
| `segments.jsonl` | WORK 줄 60개(high 49 · medium 11) | `source-segments-load-job.yaml --publish` |
| `work-alignments.draft.jsonl` | WORK 단위 정렬 지도 초안 40줄. `media_alignments` 줄 모양에 `piecePartId: null`·`scope: "work"` 를 넣었어요 | 적재하지 않음(계약을 넓힌 뒤 `media_work_alignments` 로) |
| `work-alignments.jsonl` | 위 초안을 `load_media_work_alignments` 입력으로 바꾼 것(`seed_pipeline/tools/finalize_work_alignments.py`, `scope`·`piecePartId` 만 뺌). 지도 값은 같아요 | `deploy/media-work-alignments-load-job.yaml` 로 적재(원본 파일·WORK 줄 공개 뒤) |
| `work-alignment-manifest.json` | 위 지도의 입력. 운명 manifest 에서 악장을 WORK 하나로 바꾸고 `partId` 는 null 로 뒀어요. 클립 지도와 2초 넘게 어긋난 곳은 `clip-map` overrides 예요 | - |
| `work-alignment-report.json` | `scripts/build_media_alignments.py` 의 곡별 보고(기준 원본, cost, 이정표 점검) | - |
| `work_bounds.py` | 원본 소리에서 음악 시작·끝 후보를 잼(세기 + 스펙트럼 평탄도) | - |
| `make_segments.py` | 띠와 소리 감지로 WORK 줄을 만듦 | - |
| `xcheck.py` | 지도와 클립 지도 대조(`flags`), 지도 없이 비율로 맞출 때의 오차(`ratio`) | - |

## WORK 줄 규칙

- 기준은 띠예요. 손으로 음악 시작·끝에 맞춰 자른 것이에요.
- 소리 감지가 띠 바로 앞(3초 안)에서 시작을 찾거나 띠 뒤(30초 안)에서 끝을 찾으면 그만큼 넓혀요. WORK 는 늘 띠를 덮어요(적재기 규칙).
- 다음 둘은 `medium` 으로 두고 근거(`evidence`)에 적었어요. 모두 11줄이에요.
  - 띠보다 3초 넘게 앞에서 소리가 나는 원본(말이나 조율일 수 있어 넓히지 않았어요)
  - 띠 끝 뒤로 10초 넘게 음악이 이어지는 원본
- 원본 파일 길이를 넘는 WORK 는 없어요.

## 넣은 곡 20곡

| 작품 | 작곡가·제목 | 연주 | WORK 길이 | medium | 지도 cost | 무효 | 클립 지도 대조 |
|---|---|---|---|---|---|---|---|
| 103 | C.P.E. 바흐 솔페지에토 C단조 | 3 | 0:50~0:58 | 0 | 0.0382 | 0%·0% | 0.02/0.33 |
| 47 | 라모 클라브생 모음곡 중 "탕부랭" | 3 | 1:11~1:36 | 0 | 0.0579 | 12%·23% | 없음 |
| 26048 | 쇼팽 연습곡 Op. 10, No. 1 C장조 | 3 | 1:53~1:57 | 0 | 0.0422 | 0%·0% | 없음 |
| 444 | 슈베르트 악흥의 순간 3번 F단조 | 3 | 1:46~2:06 | 1 | 0.0781 | 15%·18% | 0.17/1.51 |
| 133 | 쇼팽 왈츠 6번 D♭장조 "강아지 왈츠" | 3 | 1:49~1:53 | 2 | 0.0595 | 18%·18% | 0.11/1.00 |
| 127 | 쇼팽 연습곡 Op. 10, No. 12 "혁명" | 3 | 2:34~2:54 | 2 | 0.0462 | 25%·25% | 0.13/0.54 |
| 381 | 하차투리안 <가야네> 중 "칼춤" | 3 | 2:15~2:36 | 0 | 0.0363 | 0%·0% | 0.00/0.36 |
| 350 | 오르프 <카르미나 부라나> 중 "오 포르투나" | 3 | 2:21~2:39 | 0 | 0.053 | 6%·0% | 0.00/0.26 |
| 432 | 바흐 칸타타 BWV 147 "예수, 인류의 소망의 기쁨" | 3 | 2:28~2:47 | 1 | 0.0559 | 0%·0% | 없음 |
| 201 | 드보르자크 유모레스크 7번 G♭장조 | 3 | 2:39~3:01 | 0 | 0.0475 | 6%·0% | 0.01/1.15 |
| 187 | 요한 슈트라우스 2세 폴카 <천둥과 번개> | 3 | 3:04~3:16 | 2 | 0.0439 | 19%·30% | 0.13/0.84 |
| 82 | 베토벤 엘리제를 위하여 | 3 | 3:11~3:20 | 0 | 0.0608 | 5%·10% | 0.12/1.42 |
| 209 | 포레 가곡 <꿈을 꾼 후에> | 3 | 2:40~3:20 | 0 | 0.0776 | 0%·0% | 0.02/1.07 |
| 184 | 브루크너 모테트 "이 장소는 하느님이 만드셨다" | 3 | 2:53~3:18 | 0 | 0.049 | 5%·5% | 0.02/1.49 |
| 175 | 글린카 가곡 <종달새> | 3 | 3:15~3:27 | 0 | 0.0695 | 5%·5% | 0.02/1.77 |
| 155 | 브람스 헝가리 무곡 5번 G단조 | 3 | 2:30~3:38 | 1 | 0.052 | 14%·0% | 0.05/1.90 |
| 208 | 포레 시칠리엔 | 3 | 3:30~3:49 | 0 | 0.0546 | 4%·4% | 0.11/1.13 |
| 378 | 사티 짐노페디 1번 | 3 | 3:06~3:24 | 2 | 0.078 | 16%·25% | 0.02/0.83 |
| 319 | 쇼스타코비치 왈츠 2번 (재즈 모음곡 2번) | 3 | 3:39~3:47 | 0 | 0.0329 | 0%·0% | 0.02/1.14 |
| 455 | 라흐마니노프 전주곡 G단조 | 3 | 4:03~4:13 | 0 | 0.0338 | 12%·8% | 0.02/1.46 |

- 무효: 기준이 아닌 두 연주의 지도 무효 비율이에요. 무효 구간에서는 화면이 비율로 맞춰요.
- 클립 지도 대조: 띠 안에서 이번 지도와 기존 클립 지도의 차이예요(중앙/최대, 초). 2초 넘는 곳은 앞뒤 5초를 무효로 두고 다시 맞췄어요. 「없음」은 그 구간에 클립 지도가 없는 곡이에요.

## A/B 차이 (실측)

| | A: 지금 계약 | B: 계약 넓힌 뒤 |
|---|---|---|
| 「전곡 듣기」·띠에서 작품 끝까지 이어 틀기 | 됨 | 됨 |
| 1:1 전곡 비교 | 안 됨(띠 클립만) | 됨 |
| 연주자를 바꿀 때 같은 지점, 띠 안 | 클립 지도 | WORK 지도 |
| 연주자를 바꿀 때 같은 지점, 띠 밖 | WORK 안 비율 어림 | WORK 지도 |
| 들을 곳 칩 시간 | 띠 기준 | 작품 기준으로 바꿀 수 있음 |

지도 없이 비율로 어림할 때의 오차를 이 묶음 지도(무효 구간 뺌)로 쟀어요.

- 이 묶음은 띠가 WORK 의 90~100% 를 덮어요. 그래서 띠 밖에서 생기는 오차는 작아요. 0.5초 간격 점 260개 기준으로 중앙 0.4초, p90 7.8초, 최대 14.1초예요. 최대는 「천둥과 번개」 끝부분이에요.
- WORK 전체를 비율로 맞추면 오차가 커져요. 1:1 전곡이나, 띠가 작품의 일부만 덮는 다음 묶음이 이 경우예요. 점 12,076개 기준으로 중앙 1.4초, p90 7.3초, 최대 26.4초예요. 최대는 「헝가리 무곡 5번」으로, 연주마다 길이가 2:30~3:38 로 달라요.
- 단악장 116곡 중 25곡은 띠가 원본의 60% 미만이에요. A 로 가면 그 곡들은 띠 밖이 대부분 비율 어림이에요.

## 시험 MySQL 결과

운영 덤프(12/12, 사용자 표·시드 기록 표 데이터 뺌)에 master 마이그레이션까지 올린 `cm-sa-mysql` 에서 돌렸어요.

- 원본 파일: dry(inserted 60·published 60) → apply 같음 → dry2 unchanged 60. 데우기 전이라 `--allow-unwarmed` 로 돌렸어요.
- WORK 줄: dry(inserted 60·published 60) → apply 같음 → dry2 unchanged 60, 경고 0.
  - 문구를 고친 뒤 다시 넣은 차례는 updated 11 → dry2 0 이었어요.
- 브랜치 서버(`/api/sectors/{id}/comparison-performances`): 20곡 60연주 모두 `media.work` 가 나와요.
  - 모두 `part` null, `parts` 빈 목록이에요. 띠는 WORK 안에 있고, WORK 는 파일 안에 있어요.
- `/api/pieces/{id}/media-alignments` 는 `parts: []` 예요. 지도를 넣지 않았기 때문이에요.

## 머지 뒤 할 것

1. 원본 파일 60개를 `warm-media.mjs` 로 데우고 `warmedAt` 을 넣어요.
2. `media-files-load-job.yaml --publish` → `source-segments-load-job.yaml --publish` 를 dry → apply → dry(0) 로 돌려요.
3. 원본 음량 곡선을 `media-loudness-measure-job.yaml` 로 재서 후속 PR 로 넣어요.

전곡 지도(`work-alignments.draft.jsonl`)는 적재하지 않아요. WORK 단위 지도 계약(새 표 `media_work_alignments`·적재기·API·프런트)이 들어간 뒤 새 형식으로 옮겨 넣어요.

## 분류(단악장 116곡 전체)

정규식 분류(whole 75 · excerpt? 37 · mismatch 4)를 영상 제목(yt-dlp 메타데이터만, 받기 없음)과 길이·정렬로 손으로 고쳤어요. 결과: 이번 묶음 20곡, 다음 묶음 63곡, 뺌 33곡.

### 분류를 고친 곡

| 작품 | 작곡가·제목 | 정규식 분류 | 결정 | 영상 제목(앞 둘) |
|---|---|---|---|---|
| 47 | 라모 클라브생 모음곡 중 "탕부랭" | excerpt? | excerpt? → whole: 모음곡 안의 한 곡이지만 작품 자체가 그 곡 | Rameau: Suite in E Minor, RCT 2: VIII. Tambourin (Live) / Second livre de pièces de clavecin, Suite en mi: VIII. Tambo |
| 381 | 하차투리안 <가야네> 중 "칼춤" | excerpt? | excerpt? → whole: 발레 안의 한 곡이 작품 | Gayane Ballet Suite: Sabre Dance / Khachaturian: Gayaneh: Sabre Dance |
| 350 | 오르프 <카르미나 부라나> 중 "오 포르투나" | excerpt? | excerpt? → whole: 칸타타 첫 합창이 작품 | Carmina Burana, Introduction “Fortuna Imperatrix Mundi”: O F / Carmina Burana, Introduction "Fortuna Imperatrix Mundi": O F |
| 432 | 바흐 칸타타 BWV 147 "예수, 인류의 소망의 기쁨" | excerpt? | excerpt? → whole: 칸타타의 코랄 한 곡이 작품 | Herz und Mund und Tat und Leben, BWV 147, Pt. 2: IV. Choral. / Herz und Mund und Tat und Leben, BWV 147: No. 10, Choral. "J |
| 319 | 쇼스타코비치 왈츠 2번 (재즈 모음곡 2번) | excerpt? | excerpt? → whole: 모음곡 안의 왈츠 한 곡이 작품 | Suite for Variety Orchestra: VII. Waltz No. 2 / Shostakovich: Jazz Suite No. 2: VI. Waltz II |
| 63 | 글루크 <오르페오와 에우리디체> 중 "에우리디체 없이 어찌하리" | excerpt? | excerpt? → whole: 오페라 아리아 한 곡이 작품 | Gluck: Orfeo ed Euridice, Wq. 30 / Act III: "Che farò senza  / Gluck: Orfeo ed Euridice, Wq. 30: "Che farò senza Euridice?" |
| 171 | 베를리오즈 <파우스트의 겁벌> 중 "헝가리 행진곡" | excerpt? | excerpt? → whole: 극적 전설 안 행진곡 한 곡이 작품 | Berlioz: La Damnation de Faust, Op. 24 / Part 1: Marche hong / Berlioz: Hungarian March from The Damnation of Faust // Sir  |
| 211 | 푸치니 오페라 <투란도트> 중 "공주는 잠 못 이루고" | excerpt? | excerpt? → whole: 오페라 아리아 한 곡이 작품 | "Nessun dorma" - Javier Camarena / Piotr Beczała – "Nessun dorma" / Puccini: Turandot / Opern A |
| 151 | 베르디 오페라 <나부코> 중 "히브리 노예들의 합창" | excerpt? | excerpt? → whole: 오페라 합창 한 곡이 작품 | Verdi: Nabucco, Act III: Va, pensiero "Chorus of the Hebrew  / Giuseppe Verdi, Và pensiero (Nabucco) |
| 144 | 바그너 오페라 <발퀴레> 중 "발퀴레의 기행" | excerpt? | excerpt? → whole: 오페라 안 한 대목이 작품 | Die Walküre, WWV 86B: Ride of the Valkyries / Orchestral Selections from "Der Ring des Nibelungen"  Die Wa |
| 220 | 드뷔시 달빛 (베르가마스크 모음곡 중) | excerpt? | excerpt? → whole: 모음곡 안의 한 곡이지만 작품 자체가 그 곡 | Debussy: Clair de lune / Menahem Pressler, piano / Debussy: Suite bergamasque, CD 82: III. Clair de lune |
| 146 | 바그너 오페라 <로엔그린> 중 "혼례의 합창" | excerpt? | excerpt? → whole: 오페라 합창 한 곡이 작품 | Lohengrin: Treulich geführt ziehet dahin (Brautlied) / Lohengrin: Treulich geführt |
| 62 | 글루크 <오르페오와 에우리디체> 중 "정령들의 춤" | excerpt? | excerpt? → whole: 오페라 안 춤곡 한 곡이 작품 | Gluck: Orfeo ed Euridice, Wq. 30, Act II: Dance of the Bless / Gluck: Orfeo ed Euridice Wq. 30 - Vienna Version (1762) / Ac |
| 147 | 바그너 오페라 <탄호이저> 서곡 | excerpt? | excerpt? → whole: 서곡이 작품 | Tannhäuser, WWV 70: Ouvertüre / Wagner: Tannhäuser, WWV 70: Overture |
| 354 | 필립 글래스 피아노 연습곡 6번 | mismatch | mismatch → 셋 다 곡 전체로 보이나 167초 영상(JzYI-_hLguE)은 정렬에서 다른 연주와 안 맞는 구간이 커서 뺌. 남은 둘(266·388초)로 감 | 167s Glass: Études: No. 6 / 388s Études: No. 6 |
| 374 | 피아졸라 리베르탱고 | mismatch | mismatch → 셋 다 곡 전체지만 편곡이 서로 달라 지도 무효 51~69%. 「전곡 듣기」만 의미 있음 | 188s Libertango / 274s Libertango (Orch. Milone) |
| 376 | 피아졸라 아디오스 노니노 | mismatch | mismatch → 셋 다 곡 전체지만 편곡이 달라 지도 무효 12~57%. 위와 같음 | 371s Adios Nonino (arr. O. Calo for violin and piano) / 285s Adiós Nonino |
| 150 | 베르디 오페라 <아이다> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Aida, Act 2: Marcia trionfale / Aida, Act 2: Marcia trionfale |
| 149 | 베르디 오페라 <리골레토> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Rigoletto, Atto III, Canzone: "La donna è mobile" / Verdi: Rigoletto / Act 3: "La donna è mobile" |
| 311 | 스트라빈스키 발레 <페트루슈카> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Petrouchka (1947 Version) : Scene I: Russian Dance / Stravinsky: Petrouchka - Version 1911 - Scene 1: Russian Dan |
| 70 | 모차르트 오페라 <마술피리> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Mozart: Die Zauberflöte, K. 620, Act II: No. 14, Der Hölle R / Die Zauberflöte, K. 620, Act 2: "Der Hölle Rache kocht in me |
| 162 | 차이콥스키 발레 <백조의 호수> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Tchaikovsky: Swan Lake, Op. 20, Act II: No. 10, Scene. Moder / Swan Lake Ballet Suite, Op. 20 (Excerpts): Act II, No. 10, S |
| 87 | 하이든 오라토리오 <천지창조> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Haydn: Die Schöpfung, Hob.XXI:2 / Part 1: Im Anfange schuf G / Haydn: Die Schöpfung, Hob. XXI:2, Pt. 1: No. 1, Recit. Im An |
| 212 | 푸치니 오페라 <토스카> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Tosca: Act III: E lucevan le stelle / Tosca, Act 3: "E lucevan le stelle" (Cavaradossi) |
| 309 | 스트라빈스키 발레 <봄의 제전> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Stravinsky: Le Sacre du Printemps / Part 1: L'Adoration de l / Stravinsky: Le Sacre du Printemps / Pt. 1: "L'adoration de l |
| 21 | 헨델 오라토리오 <메시아> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Handel: Messiah, HWV 56 / Pt. 2: 42. "Hallelujah" / Händel - Messiah: Hallelujah! (Simon Rattle, Berlin Philharm |
| 69 | 모차르트 오페라 <피가로의 결혼> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Le nozze di Figaro, K. 492, Act 3: Duettino. "Sull'aria. Che / Le nozze di Figaro, K. 492, Act 3: Duettino. "Sull'aria" (La |
| 310 | 스트라빈스키 발레 <불새> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Suite from The Firebird, K010 (1919 Version): IV. Infernal D / Stravinsky: The Firebird, K10: XVI. Infernal Dance of Kashch |
| 26024 | 헨델 오페라 <로델린다> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Rodelinda, HWV 19, Act II Scene 3: Aria "Spietati" (Rodelind / Handel: Rodelinda / Act 2 - Spietati, io vi giurai |
| 148 | 베르디 오페라 <라 트라비아타> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Verdi: La traviata, Act I: Libiamo ne' lieti calici "Brindis / La traviata: Act I: Libiamo ne' lieti calici (Brindisi) |
| 26055 | 바그너 오페라 <탄호이저> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Tannhäuser, Act 1: "Naht euch dem Strande!" (Sirenen) / Tannhäuser, Act I: Scene 1. "Naht euch dem Strande" (Die Sir |
| 123 | 멘델스존 <한여름 밤의 꿈> 부수음악 | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Mendelssohn: A Midsummer Night's Dream, Incidental Music, Op / Mendelssohn: A Midsummer Night's Dream, Incidental Music, Op |
| 26038 | 비발디 칸타타 <그만, 이제 그만> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Cessate, omai cessate, RV 684: II. Aria Ah ch'infelice sempr / Vivaldi: Cessate, omai cessate, RV 684: II. Ah ch'infelice s |
| 167 | 로시니 오페라 <세비야의 이발사> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Rossini: Il barbiere di Siviglia / Act 1: No. 5 Cavatina: "U / Rossini: Il barbiere di Siviglia, Act I: No. 5, Cavatina. Un |
| 161 | 차이콥스키 발레 <호두까기 인형> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Tchaikovsky: The Nutcracker, Op. 71, TH.14 / Act 2: No. 13 W / Tchaikovsky: The Nutcracker Suite, Op. 71a: III. Waltz of th |
| 26043 | 모차르트 오페라 <돈 조반니> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Mozart: Don Giovanni, K.527 / Act 2: "Don Giovanni, a cenar  / Mozart: Don Giovanni, K. 527, Act II: No. 24, Finale: c. Don |
| 26053 | 바그너 오페라 <방황하는 네덜란드인> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Der fliegende Holländer, WWV 63: Overture / Der fliegende Holländer: Overture |
| 145 | 바그너 오페라 <트리스탄과 이졸데> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Tristan und Isolde, Act 1: Prelude / Wagner: Tristan und Isolde, Act I: Prelude |
| 26054 | 바그너 오페라 <리엔치> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Wagner: Rienzi: Overture / Rienzi, WWV 49: Ouverture |
| 329 | 버르토크 발레 <이상한 만다린> | excerpt? | 큰 작품(오페라·발레·오라토리오·부수음악·칸타타 전체)의 한 대목 | Bartók: The Miraculous Mandarin, Suite, Sz. 73 / Bartók: The Miraculous Mandarin, BB 82, Sz. 73 (Op. 19) : Al |
| 190 | 무소르크스키 <전람회의 그림> (라벨 편곡 관현악 버전) | whole | whole → 뺌: 전람회의 그림(관현악) 전체인데 영상은 「프롬나드 1」 | Mussorgsky: Pictures at an Exhibition (Orch. Ravel) : Promen / Mussorgsky: Pictures at an Exhibition (Orch. Ravel): Promena |
| 10 | 바흐 평균율 클라비어곡집 (1권&2권) | whole | whole → 뺌: 평균율 1·2권 전체인데 영상은 전주곡 한 곡 | Prelude and Fugue No. 1 in C Major, BWV 846: Prelude / J.S. Bach: The Well-Tempered Clavier, Book 1: Prelude No. 1  |
| 349 | 오르프 카르미나 부라나 | whole | whole → 뺌: 카르미나 부라나 전체인데 영상은 첫 합창(작품 350 과 같은 대목) | Carmina Burana, Introduction "Fortuna Imperatrix Mundi": For / Carmina Burana, Introduction "Fortuna Imperatrix Mundi": For |
| 107 | J.C. 바흐 신포니아 B♭장조 Op. 18, No. 2 | whole | whole → 뺌: 3악장 교향곡인데 영상은 1악장 | J.C. Bach: Symphony in B-Flat Major Op. 18, No. 2: I. Allegr / J.C. Bach: Symphony in B flat, Op. 18, No. 2 - 1. Allegro as |
| 28 | 비발디 사계 | whole | whole → 뺌: 사계 전체인데 영상은 한 악장 | The Four Seasons, Violin Concerto in F Minor, Op. 8 No. 4, R / Vivaldi: The Four Seasons, Winter, Violin Concerto in F Mino |
| 109 | J.C. 바흐 비올라 협주곡 C단조 (카자드쉬 위작) | whole | whole → 뺌: 3악장 협주곡인데 영상은 1악장 | J.C. Bach, Casadesus: Viola Concerto in C Minor: I. Allegro  / Concerto for Viola and Strings in the Style of Johann Christ |
| 78 | 베토벤 피아노 소나타 14번 C#단조 "월광" | whole | whole → 뺌: 3악장 소나타인데 영상은 1악장·3악장이 섞임 | Piano Sonata No. 14 in C-Sharp Minor, Op. 27 No. 2 "Moonligh / Igor Levit - Beethoven: Piano Sonata No. 14, Op. 27 No. 2, " |
| 86 | 하이든 현악 4중주 C장조 "황제" | whole | whole → 뺌: 4악장 4중주인데 영상은 2악장 | String Quartet in C Major, Op. 76 No. 3, Hob. III:77 "Empero / Haydn: String Quartet in C Major, H. lll, Op. 76, No. 3 - "E |
| 115 | 무치오 클레멘티 피아노 소나타 G단조 "버림받은 디도" | whole | whole → 뺌: 3악장 소나타인데 영상은 1악장 | Piano Sonata in G Minor, Op. 50 No. 3 "Didone abbandonata":  / Clementi: Piano Sonata in G Minor, Op. 50 No. 3 "Didone abba |
| 170 | 베를리오즈 환상 교향곡 | mismatch | mismatch → 5악장 교향곡인데 영상 셋 다 4악장 「단두대로의 행진」 | 281s Berlioz: Symphonie fantastique, H. 48: IV. Marche au supplic / 408s Berlioz: Symphonie fantastique, Op. 14: 4. Marche au supplic |

### 다음 묶음(분류 그대로 whole)

26032 헌정 (리스트 피아노 편곡), 117 가곡 <마왕>, 447 연습곡 Op. 10, No. 3 "이별의 곡", 379 그노시엔 1번, 338 오페레타 <캔디드> 서곡, 445 녹턴 20번 C#단조 (유작), 131 녹턴 E♭장조, 456 꿈, 181 생명의 양식, 375 망각, 229 전주곡 C#단조 "모스크바의 종", 26031 사랑의 슬픔 (라흐마니노프 피아노 편곡), 140 파가니니 주제에 의한 대연습곡 3번 "라 캄파넬라", 260 <타이스>의 명상곡, 224 아라베스크 1번, 139 사랑의 꿈 3번 A♭장조, 232 물의 유희, 380 난 그대를 원해요, 128 즉흥 환상곡, 231 죽은 왕녀를 위한 파반느, 446 전주곡 15번 D♭장조 "빗방울", 207 파반느, 26057 파사칼리아 G단조 (할보르센 편곡), 228 보칼리제, 370 대답 없는 질문, 130 폴로네즈 6번 A♭장조 "영웅", 253 죽음의 무도, 143 초절기교 연습곡 4번 D단조 "마제파", 443 가곡 "아베 마리아" (엘렌의 노래 3번), 172 서곡 <로마의 사육제>, 186 오페레타 <박쥐> 서곡, 26044 현을 위한 아다지오, 26047 뱃노래 F#장조, 26030 서주와 론도 카프리치오소 A단조, 141 헝가리 광시곡 2번, 26027 룩스 에테르나, 191 교향시 <민둥산의 하룻밤>, 169 서곡 <도둑 까치>, 126 <핑갈의 동굴> 서곡, 457 치간느, 185 왈츠 <아름답고 푸른 도나우>, 129 발라드 1번 G단조, 221 목신의 오후에의 전주곡, 26051 교향적 스케르초 <마법사의 제자>, 168 서곡 <윌리엄 텔>, 188 왈츠 <빈 숲 속의 이야기>, 230 볼레로, 163 1812년 서곡, 142 교향시 <전주곡>, 332 랩소디 인 블루, 334 파리의 미국인

### 뺀 곡(큰 작품의 한 대목)

150 오페라 <아이다>, 149 오페라 <리골레토>, 311 발레 <페트루슈카>, 70 오페라 <마술피리>, 162 발레 <백조의 호수>, 87 오라토리오 <천지창조>, 212 오페라 <토스카>, 309 발레 <봄의 제전>, 21 오라토리오 <메시아>, 69 오페라 <피가로의 결혼>, 310 발레 <불새>, 26024 오페라 <로델린다>, 148 오페라 <라 트라비아타>, 26055 오페라 <탄호이저>, 123 <한여름 밤의 꿈> 부수음악, 26038 칸타타 <그만, 이제 그만>, 167 오페라 <세비야의 이발사>, 161 발레 <호두까기 인형>, 26043 오페라 <돈 조반니>, 26053 오페라 <방황하는 네덜란드인>, 145 오페라 <트리스탄과 이졸데>, 26054 오페라 <리엔치>, 329 발레 <이상한 만다린>

## 작품 단위 지도 적재(12/12 계약 넓힘)

`media_work_alignments` 표·적재기·API `work` 키가 들어간 뒤 `work-alignments.jsonl` 을 넣어요.
초안에서 다시 만들려면 `python3 seed_pipeline/tools/finalize_work_alignments.py seed_pipeline/curation/<이 폴더>` 를 돌려요.
원본 파일과 WORK 줄이 공개되지 않은 원본은 적재기가 건너뛰어요(`MEDIA_NOT_FOUND`·`SEGMENT_NOT_FOUND`).
