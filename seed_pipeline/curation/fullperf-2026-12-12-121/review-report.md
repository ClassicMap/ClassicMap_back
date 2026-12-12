# 슈베르트 4개의 즉흥곡 Op. 90(#121) 이어 붙인 원본 시범 2026-12-12

악장 이어 붙이기 설계안(B, 정할 것 1~7 승인 12/12)의 첫 시범이에요. 같은 앨범의 악장 트랙 4개를 파일 하나로 이어 새 원본(`classicmap_assembled`)으로 두고, 옛 연주를 그 원본으로 옮겨요. 섞인 곡(결정 5)이에요. 세 연주자 가운데 둘만 전곡이 돼요.

- 짐머만(`dMi9AHqKWWs`): 같은 Topic 채널·같은 앨범 「Schubert: Impromptus D. 899 & D. 935」(1991)의 1~4번 트랙을 이었어요 → `__afef7fe26`.
- 루(`u-BoPjodVRM`, Warner Classics 영상): 같은 녹음이 Topic 앨범 「Schubert: Impromptus, Op. 90 & 142」(2025)에 있어 1~4번 트랙을 이었어요 → `__a598c4ffe`. 같은 루의 다른 앨범 두 개(EP, 2018 「Late Works」)는 쓰지 않았어요.
- 부니아티슈빌리(`LUp2u9wI1fY`): 4곡 전부 든 같은 녹음을 못 찾아 하이라이트로 남겨요.
- 옛 연주 330·331 은 `source_replaced` 로 퇴역해요. 구간 113 은 계속 3명이에요.
- 구간 113 을 악장 38287(3번)에 잇는 마이그레이션 `202612121702` 를 넣었어요.
- 노트는 새로 쓰지 않았어요. 연주 노트 2개와 추천 비교의 들을 곳 시각만 옮겼어요. 영어는 짝 PR 이에요.
- 소리는 듣지 않았어요. 들어 볼 곳은 `listening-links.md` 예요.

## 파일

| 파일 | 내용 | 적재 |
|---|---|---|
| `assembled-sources.jsonl` | 이은 원본 2개와 「무엇을 이었나」 8줄 | `assembled-sources-load-job.yaml`(맨 먼저) |
| `candidates.jsonl` | 새 연주 2줄 | `seed-publish-job.yaml` |
| `retire.jsonl` | 옛 연주 330·331 | `retire-performances-job.yaml` |
| `notes.jsonl` | 연주 노트 2, 추천 비교 1 | `listening-notes-load-job.yaml` |
| `media-files.pending.jsonl` | 원본 파일 2개(v2-fs720, remux) | `fill_ids.py sources` 뒤 |
| `segments.pending.jsonl` | 원본 2 × (WORK 1 + 악장 4) | `fill_ids.py sources` 뒤 |
| `loudness-profiles.pending.jsonl` | 새 하이라이트 2개 곡선 | `fill_ids.py clips` 뒤 |
| `alignment-maps.pending.jsonl` | 구간 113 의 3개(부니아티슈빌리 줄은 기준만 바뀜) | `fill_ids.py clips` 뒤 |
| `media-alignment-manifest.json` 외 2 | 전곡 악장 정렬 지도 4줄과 보고서 | `fill_ids.py sources` 뒤 |
| `fill_ids.py` | #132 판에서 원본 조회만 `classicmap_assembled` 로 바꿈 | - |

## 같은 연주 판정과 소리 점검

`seed_pipeline/tools/assemble_album_tracks.py`(맥미니)로 했어요.

| 원본 | 판정 | 소리 점검 |
|---|---|---|
| 짐머만 | HIGH(같은 Topic 채널·같은 앨범·모음 아님·연주자 표기 같음) | 44.1kHz 2ch AAC, H.264 726×720, 센 쪽 음량 차 6.8 LU |
| 루 | HIGH(같음) | 44.1kHz 2ch AAC, H.264 720×720, 센 쪽 음량 차 4.0 LU |

- 거르는지 시험: 루 묶음에 2018 앨범 트랙을 넣으면 「앨범 다름」, 짐머만 트랙을 넣으면 「채널 다름」으로 LOW 가 나와 잇지 않았어요.
- 설계안과 다른 점
  - 조율 높이(±3센트)는 쓰지 않았어요. librosa 로 재 보니 같은 앨범 안에서도 트랙마다 19~41센트(루), -4~37센트(짐머만) 흔들렸어요.
  - 바닥 잡음 스펙트럼은 아직 없어요.
  - 통합 음량 대신 센 쪽 음량(LRA high)을 보고, 문턱은 10 LU 예요. 같은 앨범의 여린 3번이 다른 곡보다 6.8 LU 낮았어요.
  - 그래서 지금 실제로 거르는 것은 메타데이터(채널·앨범)예요. 소리 점검은 거친 문지기예요.
- 클립 원본은 H.264 여야 해요. 맥미니 yt-dlp 가 같은 형식 문자열에서 AV1 을 골라, 도구가 운영 클리퍼 형식(`4efd52176fa3`)을 그대로 쓰고 코덱을 막아요.

## 이은 파일

- 영상은 복사, 소리는 풀어서 이어 192kbps AAC 로 다시 인코딩했어요. 소리까지 복사하면 트랙마다 AAC 앞 여분이 남아 3번 경계가 36ms(분리기로 소리만 인코딩해도 23ms) 밀렸어요.
- 트랙 사이 무음은 앨범 그대로예요. 전체 디코드 오류 0이에요.
- 짐머만 `__afef7fe26` 1,697,023ms(트랙 합 1,697,000), 54.8MB. 루 `__a598c4ffe` 1,958,210ms(트랙 합 1,958,186), 61.4MB.
- 원본 길이(`source_duration_ms`)는 트랙 합을 정수 초로 반올림했어요(후보 적재기가 정수 초로 대조).

## 구간과 경계

| 원본 | 3번 트랙(이은 파일 ms) | 새 구간(초) | 옛 구간 |
|---|---|---|---|
| 짐머만 | 836,000~1,215,507 | 837~1205 | `dMi9AHqKWWs` 1~369 |
| 루 | 1,001,933~1,430,373 | 1002~1414 | `u-BoPjodVRM` 1~413 |

- 자리는 옛 하이라이트 파일과 이은 파일의 소리를 맞대어 쟀어요. 짐머만은 836.000초 차이로 어디서나 같았어요(상관 0.996 이상).
- 루는 150초 뒤로는 1001.230초 차이로 같지만, 처음 2분은 앨범 쪽이 0.8초까지 차츰 늦어졌다 돌아와요. `listening-links.md` 3번이에요.
- 옛 호환 칸(`performances.video_id`·`start_time`)은 3번 트랙과 그 안 초예요(짐머만 `dMi9AHqKWWs` 1~369, 루 `cRP_erhk9FI` 0~412).
- 원본 구간: 악장 경계 = 트랙 경계, 방법 `chapters`, 근거 `track`. 설계안의 `track` 방법은 `source_segments` CHECK 에 없어 스키마를 바꾸지 않았어요. WORK 는 1번 첫 소리부터 4번 트랙 끝이에요.

## 전곡 악장 정렬 지도

기준은 4악장 모두 루예요.

| 악장 | 비용 | 무효 |
|---|---|---|
| 38285(1번) | 0.040 | 7곳(크로마 5, 이정표 1, 크로마+기울기 1, 합 약 80초) |
| 38286(2번) | 0.040 | 0 |
| 38287(3번) | 0.040 | 0 |
| 38288(4번) | 0.032 | 0 |

## 시험 MySQL 결과(운영 덤프 12/12 + 이 브랜치)

`cm-b2-mysql` 에 운영 차례대로 넣었어요. 모든 단계를 dry-run → 적재 → dry-run 으로 돌렸고 두 번째 dry-run 은 전부 0이었어요.

| 단계 | 계획 |
|---|---|
| 이은 원본 | 원본 2, 조각 8 |
| 후보 | 후보 2, 크레딧 2, 연주 2, clip_jobs 2 |
| 클립(로컬 클리퍼가 이은 원본에서 자름) | assets +2, 발행 전이 4 |
| 퇴역 | 연주 2, 노트 2 |
| 노트 | 연주 노트 +2, 추천 비교 고침 1 |
| 원본 파일 | +2, 공개(`--allow-unwarmed`) |
| 원본 구간 | +10, 공개. 경고 `PARTS_WITHOUT_SECTOR` 2(1·2·4번엔 비교 구간이 없음) |
| 곡선·클립 지도·전곡 지도 | 2·3(부니아티슈빌리 1 고침)·4 |

- 브랜치 서버 `/sectors/113/comparison-performances`: 327·1264·1265. 새 연주는 `media.work`·`part`(38287)·`parts` 4·곡선·노트·클립 지도가 있어요. `videoId` 는 3번 트랙 id 라 썸네일이 그대로예요.
- 옛 330 → 새 1265 는 `startMs`·`clipUrl`·`media` 만 달라졌어요. 노트 본문·들을 곳 상대 시각(97,000·162,500·231,500)은 같아요. 영어는 짝 PR 전이라 비어요.
- 추천 비교는 327 ↔ 1265 로 바뀌고 영어 제목은 남아요.
- front 파서 1.4.1·main 사본·지금 파서 모두 세 연주를 버리지 않았어요(front origin/main 의 node 시험 틀로 돌림).

## 운영 적재 차례

1. 맥미니에서 이은 원본 2개를 클리퍼 캐시 `originals/` 에 복사해요. 없으면 클리퍼가 `__a…` 를 yt-dlp 로 받으려다 실패해요.
   `cp /Volumes/kang1028/classicmap-fullmedia/assembled-121/originals/__a*-4efd52176fa3.mp4 /Volumes/kang1028/gonghunt-garage/clipper-cache/originals/`
2. 원본 파일도 `clipper-cache/media/` 에 복사해요(`assembled-121/out/` 의 mp4·metadata 4개).
3. `assembled-sources-load-job.yaml`(dry → apply)
4. `seed-publish-job.yaml`(`BATCH=fullperf-2026-12-12-121`): 연주 2, 클립 2.
5. `retire-performances-job.yaml`, 이어 `listening-notes-load-job.yaml`, 바로 영어 짝 PR 머지·배포.
6. 운영 DB 에서 id 를 읽어 `fill_ids.py sources`·`clips` 를 돌리고 후속 PR 로 커밋해요.
7. 원본 파일 2개를 데워 `warmedAt` 을 넣고, 원본 파일·원본 구간(`--publish`)·곡선·클립 지도·전곡 지도 Job 을 돌려요.
8. 원본 파일 음량 곡선은 공개 뒤 `media-loudness-measure-job.yaml` 로 재요.
