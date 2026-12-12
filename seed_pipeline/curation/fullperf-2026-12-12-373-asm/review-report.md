# 아이브스 「뉴잉글랜드의 세 장소」(#373) 이어 붙인 원본 2026-12-12

악장 이어 붙이기(B안) 두 번째 곡이에요. 슈베르트 즉흥곡(`fullperf-2026-12-12-121`)과 같은 꼴·같은 방법이에요. 같은 앨범의 악장 트랙 3개를 파일 하나로 이어 새 원본(`classicmap_assembled`)으로 두고, 옛 연주를 그 원본으로 옮겨요. 세 연주자 가운데 둘만 전곡이 되는 섞인 곡이에요.

- 틸슨 토머스(`AhbutHpwEh8`): Topic 앨범 「Ives / Ruggles / Piston: Orchestral Music」(보스턴 심포니, 1970)의 1~3곡 트랙을 이었어요 → `__a3f4d514b`.
- 슬래트킨(`MeeJoeN3y9c`): Topic 앨범 「Ives: Symphony 3 & The Unanswered Question & Three Places in New England」(세인트루이스 교향악단, 1992)의 1~3곡 트랙을 이었어요 → `__a06ecf99c`.
- 마주어(`ri8weqSllms`): 같은 앨범 「Ives: Three Places in New England (Recorded 1994)」에서 세 트랙을 찾아 이었지만, 소리 점검이 MEDIUM(센 쪽 음량 차 10.8 LU, 문턱 10)이라 싣지 않았어요. 적재기는 사람 확인 없는 MEDIUM 을 받지 않아요. 하이라이트로 남겨요(`listening-links.md` 1번).
- 옛 연주 736·739 는 `source_replaced` 로 퇴역해요. 구간 250 은 계속 3명이에요.
- 마이그레이션 둘이에요.
  - `202612122201`: 구간 250 을 악장 38568(1곡)에 이어요.
  - `202612122202`: 악장 세 줄(FACTS_VERIFIED, MusicBrainz 원제만 있음)에 한국어 이름을 달아 EDITOR_REVIEWED 로 올려요. 이 단계가 없으면 API `media.parts` 가 비어 악장 목록·전곡 지도가 화면에 안 나와요(시험 DB 에서 확인).
- 노트는 새로 쓰지 않았어요. 연주 노트 2개와 추천 비교의 들을 곳 시각을 그대로 옮겼어요(1곡 트랙이 이은 파일 맨 앞이라 옮기는 값 0). 영어는 짝 PR 이에요.
- 소리는 듣지 않았어요. 들어 볼 곳은 `listening-links.md` 예요.

## 파일

| 파일 | 내용 | 적재 |
|---|---|---|
| `assembled-sources.jsonl` | 이은 원본 2개와 「무엇을 이었나」 6줄 | `assembled-sources-load-job.yaml`(맨 먼저) |
| `candidates.jsonl` | 새 연주 2줄 | `seed-publish-job.yaml` |
| `retire.jsonl` | 옛 연주 736·739 | `retire-performances-job.yaml` |
| `notes.jsonl` | 연주 노트 2, 추천 비교 1 | `listening-notes-load-job.yaml` |
| `media-files.pending.jsonl` | 원본 파일 2개(v2-fs720, remux) | `fill_ids.py sources` 뒤 |
| `segments.pending.jsonl` | 원본 2 × (WORK 1 + 악장 3) | `fill_ids.py sources` 뒤 |
| `loudness-profiles.pending.jsonl` | 새 하이라이트 2개 곡선 | `fill_ids.py clips` 뒤 |
| `alignment-maps.pending.jsonl` | 구간 250 의 3개(마주어 줄은 기준만 바뀜) | `fill_ids.py clips` 뒤 |
| `media-alignment-manifest.json` 외 2 | 전곡 악장 정렬 지도 3줄과 보고서 | `fill_ids.py sources` 뒤 |
| `fill_ids.py` | #121 판에서 원본 id 목록만 바꿈 | - |

## 같은 연주 판정과 소리 점검

`seed_pipeline/tools/assemble_album_tracks.py`(맥미니)로 했어요. yt-dlp 는 공용 잠금을 잡고 한 번에 하나, 60초씩 쉬며 불렀어요. 1곡 트랙 3개는 클리퍼 보관 원본을 복사해 받지 않았어요.

| 원본 | 판정 | 소리 점검 | 센 쪽 음량(1·2·3곡, LUFS) |
|---|---|---|---|
| 틸슨 토머스 | HIGH(같은 Topic 채널·같은 앨범·모음 아님·연주자 표기 같음) | 44.1kHz 2ch AAC, H.264, 차 5.1 LU | −18.4 · −13.5 · −13.3 |
| 슬래트킨 | HIGH | 44.1kHz 2ch AAC, H.264, 차 8.0 LU | −21.9 · −13.9 · −15.4 |
| 마주어 | HIGH → MEDIUM | 44.1kHz 2ch AAC, H.264 720×720, 차 10.8 LU | −26.0 · −15.2 · −15.8 |

- 세 연주 모두 1곡(아주 여린 곡)이 2·3곡보다 낮은 같은 모양이에요. 마주어만 문턱을 0.8 LU 넘었어요. 문턱은 바꾸지 않았어요.

## 이은 파일

- 영상은 복사, 소리는 풀어서 이어 192kbps AAC 로 다시 인코딩했어요(#121 과 같음).
- 틸슨 토머스 `__a3f4d514b` 1,100,036ms(트랙 합 1,100,000), 53.6MB. 슬래트킨 `__a06ecf99c` 1,144,290ms(트랙 합 1,144,266), 44.7MB.
- 옛 1곡 클립과 이은 파일을 소리로 맞대어 봤어요. 클립 0초가 이은 파일 3.000초(틸슨 토머스)·2.000초(슬래트킨)로, 옛 원본 시각과 같아요(상관 1.000).
- 첫 소리(−60dB)는 0.93초·0.99초라 WORK 시작은 0이에요.

## 구간과 경계

| 원본 | 1곡 | 2곡 | 3곡 | 띠(초) |
|---|---|---|---|---|
| 틸슨 토머스 | 0~516,000 | 516,000~875,000 | 875,000~1,100,000 | 3~516(옛 구간과 같음) |
| 슬래트킨 | 0~524,000 | 524,000~868,973 | 868,973~1,144,266 | 2~523(옛 구간과 같음) |

- 원본 구간: 악장 경계 = 트랙 경계, 방법 `chapters`, 근거 `track`(#121 과 같음).
- 옛 호환 칸(`performances.video_id`·`start_time`)은 1곡 트랙과 그 안 초예요(옛 연주와 같은 값).

## 클립 지도·곡선

- 새 클립 2개를 시험 클리퍼(이은 원본만 둠, 받기 꺼 둠)로 잘랐어요. 곡선은 옛 클립 값과 같아요(첫 세기 −32.0·−23.9, 가장 센 곳 354.0초·376.5초).
- 클립 지도 기준은 틸슨 토머스예요. 비용 마주어 0.047, 슬래트킨 0.047.
- 노트 lint: `listening-points-2026-12-10` 의 373 지점(기준 클립만 새 id 로)으로 돌려 문제 0개.

## 전곡 악장 정렬 지도

| 악장 | 기준 | 비용 | 무효 |
|---|---|---|---|
| 38568(1곡) | 슬래트킨 | 0.065 | 1곳(이정표, 5분 31초~5분 41초) |
| 38567(2곡) | 틸슨 토머스 | 0.075 | 0 |
| 38566(3곡) | 슬래트킨 | 0.072 | 0(점검 크로마가 0.5~1.5초 고르게 어긋남) |

## 시험 MySQL 결과(운영 덤프 12/12 + 이 브랜치)

`cm-b3-mysql` 에 운영 차례대로 넣었어요. 모든 단계를 dry-run → 적재 → dry-run 으로 돌렸고 두 번째 dry-run 은 전부 0이었어요.

| 단계 | 계획 |
|---|---|
| 마이그레이션 | 구간 250 → 38568, 악장 3줄 이름·상태 |
| 이은 원본 | 원본 2, 조각 6 |
| 후보 | 후보 2, 크레딧 4, 연주 2, clip_jobs 2 |
| 클립 | assets +2, 발행 전이 4 |
| 퇴역 | 연주 2, 노트 2 |
| 노트 | 연주 노트 +2, 추천 비교 고침 1 |
| 원본 파일 | +2, 공개(`--allow-unwarmed`) |
| 원본 구간 | +8, 공개. 경고 `PARTS_WITHOUT_SECTOR` 2(2·3곡엔 비교 구간이 없음) |
| 곡선·클립 지도·전곡 지도 | 2·3(마주어 1 고침)·3 |

- 브랜치 서버 `/api/sectors/250/comparison-performances`: 742(마주어)·1264(슬래트킨)·1265(틸슨 토머스). 새 연주는 `media.work`·`part`(38568)·`parts` 3·곡선·노트·클립 지도가 있어요. `videoId` 는 1곡 트랙 id 라 썸네일이 그대로예요.
- 첫 자리는 하이라이트만 있는 마주어예요(정렬이 연주 id 순). 「전곡 듣기」를 전곡 있는 연주 기준으로 보이게 하는 front 수정이 따로 진행 중이에요.
- 영어 짝 PR 마이그레이션을 시험 DB 에 넣어 두 노트에 영어가 들어가는 것도 봤어요.

## 운영 적재 차례

1. 맥미니 클리퍼 캐시에 이은 원본·원본 파일을 이미 두었어요(sha256 대조 같음).
   - `clipper-cache/originals/__a3f4d514b-4efd52176fa3.mp4`, `__a06ecf99c-4efd52176fa3.mp4`
   - `clipper-cache/media/__a3f4d514b.99225eb6ee5f.v2-fs720.{mp4,metadata.json}`, `__a06ecf99c.a5d71e3fc514.v2-fs720.{mp4,metadata.json}`
   - 적재 전에 운영 클리퍼 `YTDLP_FORMAT` 의 해시(SHA-256 앞 12자)가 아직 `4efd52176fa3` 인지 봐요. 형식이 바뀌었으면 `originals/` 의 두 파일을 새 해시 이름으로도 복사해요(없으면 클리퍼가 `__a…` 를 yt-dlp 로 받으려다 실패해요).
2. 이 PR 머지·배포(마이그레이션 `202612122201`·`202612122202`).
3. `assembled-sources-load-job.yaml`(dry → apply → dry 0)
4. `seed-publish-job.yaml`(`BATCH=fullperf-2026-12-12-373-asm`): 연주 2, 클립 2.
5. `retire-performances-job.yaml`, 이어 `listening-notes-load-job.yaml`, 바로 영어 짝 PR 머지·배포.
6. 운영 DB 에서 id 를 읽어 `fill_ids.py sources`·`clips` 를 돌리고 후속 PR 로 커밋해요.
   - **클립 sha 확인**: 운영 클리퍼가 자른 새 클립 2개의 sha256 이 이 묶음(`5063d118…`·`8bbdfea2…`)과 다를 수 있어요(#121 에서 그랬음). 다르면 `clips.tsv` 에 운영 해시가 없어 `fill_ids.py clips` 가 2 로 멈춰요. 그때는 `loudness-measure-job.yaml` 로 운영 클립 곡선을 재서 이 묶음 곡선과 같은지(차이 0.0 dB) 보고, 같으면 pending 두 파일의 옛 해시를 운영 해시로 바꾼 뒤 다시 채워요.
7. 원본 파일 2개를 데워 `warmedAt` 을 넣고, 원본 파일·원본 구간(`--publish`)·곡선·클립 지도·전곡 지도 Job 을 돌려요.
8. 원본 파일 음량 곡선은 공개 뒤 `media-loudness-measure-job.yaml` 로 재요.
