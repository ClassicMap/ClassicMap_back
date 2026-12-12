# 드보르자크 교향곡 9번 「신세계로부터」(#197) 전체 연주 시범 2026-12-12

다악장 인기곡 전곡 시범의 첫 곡이에요. 쇼팽 1번(`fullperf-2026-12-12-132`)과 같은 꼴·같은 방법이에요. 교향곡이라 지휘자·악단 연주를 고르고, 제시부 반복이 연주마다 달라 전곡 지도에 반복 조각이 생겨요(운명 #75 선례).

사용자 결정(12/11): 전곡 모드를 넓힐 때 시범을 청취 없이 먼저 넣어요. 그래서 소리는 듣지 않았고, 들어야 할 곳은 `listening-links.md` 와 노트 `evidence` 에 남겼어요.

- 연주 5개가 모두 새 원본이에요. 운영의 옛 원본 6개(512·513·515·826·833·840)는 모두 한 악장만 담은 11~14분 영상이라 전곡으로 쓸 수 없어요.
- 구간은 넷이에요.
  - 204 `mv2-largo`, 308 `mv4-opening` 은 이미 악장에 이어져 있어요. 띠만 새 원본으로 바꿔요.
  - 1악장 `mv1-allegro-opening`「1악장 알레그로 몰토 첫 주제」, 3악장 `mv3-scherzo-opening`「3악장 스케르초 첫머리」를 새로 만들어요. 지금까지 1·3악장 구간이 없었어요.
- 옛 띠 6개는 퇴역시켜요(`retire.jsonl`).
  - 600(아바도, 204)·914(아바도, 308)·603(카라얀, 204): `source_replaced`. 같은 지휘자의 전곡 원본으로 바꿔요.
  - 601·928(솔티)·921(두다멜): `performer_swap`. 두 지휘자의 공식·쓸 만한 전곡 영상이 없었어요.
- 마이그레이션은 없어요. 지휘자 5명과 악단 3곳(빈 필, 바이에른 방송 교향악단, 베를린 필)이 모두 DB 에 있어요. hr 교향악단·톤할레 오케스트라는 DB 에 없어 크레딧에 넣지 않았어요.
- 노트 영어는 짝 PR(`202612121501`)이에요. 이 PR 의 노트 적재 직후에 머지해요.

> 권리 경고: `licensed_self_hosted` 는 내부 검증 표기일 뿐이에요. 실제 이용 허락을 받은 것이 아니에요.

## 파일

| 파일 | 내용 | 적재 |
|---|---|---|
| `target.json` | 운영 DB 덤프에서 읽은 대상(악장 4, 구간 2, 옛 원본 6, 옛 연주 6) | - |
| `candidates.jsonl` | 새 원본 5개 × 구간 4개 = 20줄 | `seed-publish-job.yaml` |
| `retire.jsonl` | 옛 띠 6개 퇴역 | `retire-performances-job.yaml` |
| `notes.jsonl` | 구간 안내 4, 연주 노트 20, 추천 비교 4 = 28줄 | `listening-notes-load-job.yaml` |
| `pairs-extra.jsonl` | 추천 비교로 쓰지 않은 나머지 쌍 8개 | 적재 안 함 |
| `score-facts.md` | 노트에 쓴 악보 사실과 출처, 잰 자리 표 | - |
| `media-files.pending.jsonl` | 새 원본 5개의 원본 파일 | `fill_ids.py sources` 뒤 |
| `segments.pending.jsonl` | 새 원본 5개 × (WORK 1 + 악장 4) = 25줄 | `fill_ids.py sources` 뒤 |
| `loudness-profiles.pending.jsonl` | 새 클립 20개의 음량 곡선 | `fill_ids.py clips` 뒤 |
| `alignment-maps.pending.jsonl` | 구간 4개의 클립 정렬 지도 20줄 | `fill_ids.py clips` 뒤 |
| `media-alignment-manifest.json` 외 2 | 전곡 악장 정렬 지도 16줄과 보고서 | `fill_ids.py sources` 뒤 |
| `points.jsonl`·`picks.jsonl`·`points-checks.tsv` | 구간 공통 들을 곳과 모양 점검 | 노트에 들어 있음 |
| `lint-clips.tsv`·`lint-alignment-maps.jsonl` | lint 입력(임시 clipAssetId 990000~) | - |
| `notes-en.json`·`make_english_migration.py` | 영어 원문과 영어 SQL 만드는 스크립트 | 짝 PR |
| `fill_ids.py` | 발행 뒤 운영 id 로 pending 줄을 채움(#132 판 그대로) | - |
| `listening-links.md` | 사람이 들어 볼 곳 8곳 | - |

## 연주자와 크레딧

| 연주 | 영상 | 채널 | 고른 이유 | 크레딧 |
|---|---|---|---|---|
| 카라얀 · 빈 필 | `Mktup3NgjPk` | 팬 채널, 1985 | 이 곡의 상징 녹음 지휘자(필수). 옛 204 띠의 지휘자 | 카라얀 Q154895, 빈 필 Q154685 |
| 오로스코에스트라다 · hr 교향악단 | `jOofzffyDSA` | hr-Sinfonieorchester(공식) | 악단 공식 전곡 영상, 1080p | 오로스코에스트라다 Q946712 |
| 얀손스 · 바이에른 방송 교향악단 | `L3qnOrOfcAw` | Het Concertgebouw(공식) | 공연장 공식 전곡 영상 | 얀손스 Q158340, 바이에른 방송 교향악단 Q636159 |
| 예르비 · 톤할레 | `uOmaQSqnPfw` | DW Classical Music(공식), 2023 본 | 방송사 공식 전곡 영상 | 예르비 Q700791 |
| 아바도 · 베를린 필 | `nJ4i-bPIzNY` | 팬 채널, 2001 잘츠부르크 | 옛 204·308 띠의 지휘자. 480p 12fps | 아바도 Q151608, 베를린 필 Q152222 |

- 여섯째는 넣지 않았어요. 쿠벨리크(`3HgyBT6gbJM`)는 DB 에 없고, 넬손스·바이에른(팬, 360p)은 악단이 얀손스와 겹치며, 솔티·번스타인 영상은 정지 화면으로 보였어요.
- 원본은 클리퍼 `originals/` 에 보관해 영상이 내려가도 클립·원본 파일 재생은 계속돼요.

## 악장 경계(원본 초)

방법은 #132 와 같아요. 시작은 첫 소리보다 앞인 정수 초, 1악장 끝은 마지막 소리 +1.5초, WORK 끝은 마지막 화음 끝 +1.25초를 버린 정수 초예요. 2·3악장 끝은 다음 악장 시작과 같아요(`detect`).

| 원본 | 1악장 | 2악장 | 3악장 | 4악장 | 제시부 반복 |
|---|---|---|---|---|---|
| 카라얀 | 0~595.9 | 602~1347 | 1347~1862 | 1862~2545 | 안 함 |
| 오로스코에스트라다 | 22~767.2 | 781~1584 | 1584~2046 | 2046~2774 | 함 |
| 얀손스 | 36~620.4 | 645~1434 | 1434~1947 | 1947~2687 | 안 함 |
| 예르비 | 20~773.6 | 776~1519 | 1519~1963 | 1963~2606 | 함 |
| 아바도 | 0~730.9 | 745~1532 | 1532~1991 | 1991~2679 | 함 |

- 4악장 시작은 3악장 마지막 ff 화음 뒤 쉼 다음 첫 소리예요. 처음 잡은 자리(마지막 화음)를 0.5초 음량으로 고쳤어요.
- 아바도 3악장은 쉼(25분 9~20초) 뒤 객석 소리가 이어져, 첫 소리 25분 32.8초로 잡았어요(`listening-links.md` 5번).

## 띠(원본 초)

| 구간 | 카라얀 | 오로스코에스트라다 | 얀손스 | 예르비 | 아바도 |
|---|---|---|---|---|---|
| 새 `mv1-allegro-opening` | 86~151 | 97~152 | 122~185 | 100~157 | 73~132 |
| 204 `mv2-largo` | 602~716 | 781~909 | 645~764 | 776~903 | 745~870 |
| 새 `mv3-scherzo-opening` | 1347~1398 | 1584~1629 | 1434~1480 | 1519~1566 | 1532~1580 |
| 308 `mv4-opening` | 1862~1969 | 2046~2152 | 1947~2063 | 1963~2073 | 1991~2100 |

- 띠는 모두 악장 안이에요(스크립트에서 assert).
- 띠 끝은 다섯 연주 공통 음량 골이에요(`score-facts.md`).
- `mv2-largo` 는 114~128초라 권장 상한 120초를 넘는 연주가 셋이에요. 오로스코에스트라다(128초)는 구간 204 의 운영 목표 상한 126초도 넘어요. 적재기는 있는 구간의 목표값을 바꾸지 않아요.
- 구간 204·308 의 운영 목표(97~126초, 84~101초)는 옛 단일 악장 영상 기준이에요. 308 새 띠는 106~116초예요.

### 띠 안 길이(초): 노트에 쓴 잰 값

자리는 구간 공통 들을 곳 둘이에요. 「처음→첫 자리」, 「첫 자리→둘째 자리」, 「둘째 자리→끝」, 띠 길이 차례예요.

| 연주 | mv1 | mv2 | mv3 | mv4 |
|---|---|---|---|---|
| 카라얀 | 12.2 · 25.8 · 27.1 · 65 | 14.0 · 85.6 · 14.6 · 114 | 9.4 · 13.1 · 28.7 · 51 | 12.8 · 43.5 · 50.9 · 107 |
| 오로스코에스트라다 | 10.6 · 21.8 · 22.7 · 55 | 16.7 · 97.2 · 14.2 · 128 | 7.7 · 11.9 · 25.5 · 45 | 12.2 · 43.7 · 50.2 · 106 |
| 얀손스 | 12.1 · 24.5 · 26.4 · 63 | 13.1 · 93.1 · 12.9 · 119 | 8.6 · 11.8 · 25.7 · 46 | 13.7 · 48.4 · 54.0 · 116 |
| 예르비 | 11.1 · 22.9 · 23.1 · 57 | 18.3 · 93.7 · 15.1 · 127 | 8.5 · 11.5 · 27.0 · 47 | 13.2 · 44.8 · 52.0 · 110 |
| 아바도 | 12.0 · 22.0 · 25.1 · 59 | 15.0 · 95.0 · 15.1 · 125 | 10.0 · 11.9 · 26.2 · 48 | 13.0 · 44.0 · 52.1 · 109 |

## 노트

구간 안내 4, 연주 노트 20, 추천 비교 4, 나머지 쌍 8이에요. 포크 세션이 직접 썼어요.

- 규칙은 `references/08-listening-notes.md` 와 12/10 문체 결정(비교로 짧게, 곡선을 비유·권유로 옮기지 않기)을 따랐어요.
- 노트는 길이 비교만 써요. 세기(dB) 문장은 쓰지 않았어요. 2초 안쪽 차이는 「비슷해요」「거의 같아요」「~안쪽 차이」로만 썼어요.
- 구간 204·308 의 운영 구간 안내는 옛 영상의 길이를 말해서 새로 썼어요(`sectorsUpdated` 4 중 2).
- 운영의 옛 추천 비교 둘(204·308)은 퇴역할 연주를 가리켜 새 쌍으로 바꿔요(`pairsUpdated` 2).
- 연주 노트 `evidence` 는 잰 값과 공통 지점 run 이고, 추천 비교는 `listening` `needed` 예요(#132 와 같은 꼴).

## 구간 공통 들을 곳

| 구간 | 기준 클립 | 지점(기준 클립 초) |
|---|---|---|
| `mv1-allegro-opening` | 아바도 | 커지기 시작 12, 여려지기 시작 34 |
| `mv2-largo` | 아바도 | 커지기 시작 15, 다시 커지기 시작 110 |
| `mv3-scherzo-opening` | 예르비 | 여려지기 시작 8.5, 다시 커지기 시작 20 |
| `mv4-opening` | 아바도 | 커지기 시작 13, 다시 커지기 시작 57 |

- 모든 지점이 음량 모양 이름이라 `measured` 예요. 악보 이름(「주제가 들어오는 곳」 등)은 듣지 않고 붙일 수 없어 쓰지 않았어요.
- 지점마다 모든 연주의 클립 곡선 모양을 점검했어요(`points-checks.tsv`). 40개(지점 8 × 연주 5) 모두 맞아요.
- 칩 이름 3가지(커지기 시작·다시 커지기 시작·여려지기 시작)는 front 영어 사전에 이미 있어요.

```bash
python3 .claude/skills/comparison-seed/scripts/lint_listening_notes.py seed_pipeline/curation/fullperf-2026-12-12-197/notes.jsonl \
  --points seed_pipeline/curation/fullperf-2026-12-12-197/points.jsonl --clips seed_pipeline/curation/fullperf-2026-12-12-197/lint-clips.tsv \
  --alignment seed_pipeline/curation/fullperf-2026-12-12-197/lint-alignment-maps.jsonl
# 28줄(연주 노트 20), 문제 0개. pairs-extra 를 한 줄씩 추천 비교 자리에 넣어 돌려도 모두 0개
```

## 클립 정렬 지도·음량 곡선

맥미니 `build_clip_bundle` 로 20개를 잘랐어요(built 20, failed 0). 곡선은 `scripts/measure_loudness.py`, 지도는 `scripts/build_alignment_maps.py` 로 쟀어요. 20개 모두 서버 기준(0.11) 안이에요.

| 구간 | 기준 | 지도 비용 |
|---|---|---|
| `mv1-allegro-opening` | 아바도 | 0.067~0.076 |
| `mv2-largo` | 아바도 | 0.063~0.076 |
| `mv3-scherzo-opening` | 예르비 | 0.052~0.069 |
| `mv4-opening` | 아바도 | 0.031~0.042 |

## 원본 파일

맥미니 `build-media.mjs`(프로필 v2-fs720, 480MB 상한)로 만들었어요. 5개 모두 remux, 실패 0, 클립 대조 어긋남 0 이에요.

| 원본 | 크기 | 화면 |
|---|---|---|
| 카라얀 | 93.2MB | 720p 29.97fps |
| 오로스코에스트라다 | 281.7MB | 720p 25fps |
| 얀손스 | 376.2MB | 720p 25fps |
| 예르비 | 318.8MB | 720p 25fps |
| 아바도 | 56.1MB | 480p 12fps |

- 파일은 맥미니 `clipper-cache/media/` 에 두었어요. **아직 데우지 않았어요**(`warmedAt` 없음). 공개 전에 `warm-media.mjs` 로 데우고 `warmedAt` 을 넣어야 해요. 시험 DB 에서는 `--allow-unwarmed` 로 돌렸어요.

## 전곡 악장 정렬 지도(`media_alignments`)

- `scripts/build_media_alignments.py` 를 `media-alignment-manifest.json` 으로 돌렸어요(맥에서 2분 40초).
- 소리는 공개할 원본 파일에서 ADTS 로 뽑았어요. 5개 모두 원본 영상의 소리와 바이트가 같았어요.
- 새 원본은 임시 id(900001~)로 돌렸어요. `fill_ids.py sources` 가 `media-alignments.jsonl` 을 써요.

| 악장 | 기준 | 지도 비용 | 무효 | 무효 길이 |
|---|---|---|---|---|
| 49354 I | 아바도 | 0.044~0.053 | landmark 3, chroma 2 | 50초 |
| 49355 II | 아바도 | 0.062~0.075 | chroma 9 | 90초 |
| 49356 III | 오로스코에스트라다 | 0.032~0.047 | landmark 5, chroma 5 | 100초 |
| 49357 IV | 아바도 | 0.043~0.053 | landmark 5, chroma 3 | 78초 |

- 1악장에서 제시부를 반복하지 않는 카라얀·얀손스는 조각이 둘이에요. 기준(아바도, 반복함) 4분 29.5초부터 둘째 조각이 카라얀 1분 57초·얀손스 2분 32초로 돌아가요. 운명 #75 와 같은 꼴이라 따로 manifest 를 나누지 않았어요.
- 반복하는 오로스코에스트라다·예르비는 조각 하나예요.

클립 정렬 지도와 대조(띠 안, 1초 간격, 무효 밖)예요. 2초 넘게 어긋난 점은 0개라 `clip-map` 무효는 없어요.

```
mv1-allegro-opening ref Abbado | Karajan med 0.05 p90 0.49 max 1.48; Orozco-Estrada med 0.07 p90 0.20 max 1.26; Jansons med 0.05 p90 0.35 max 1.39; Jarvi med 0.06 p90 0.48 max 1.88
mv2-largo ref Abbado | Karajan med 0.00 p90 0.00 max 0.26; Orozco-Estrada med 0.00 p90 0.00 max 0.42; Jansons med 0.00 p90 0.05 max 0.46; Jarvi med 0.00 p90 0.05 max 0.60
mv3-scherzo-opening ref Jarvi | Karajan med 0.23 p90 0.57 max 1.78; Orozco-Estrada med 0.13 p90 0.20 max 0.99; Jansons med 0.14 p90 0.59 max 1.95; Abbado med 0.16 p90 0.42 max 1.38
mv4-opening ref Abbado | Karajan med 0.00 p90 0.05 max 0.74; Orozco-Estrada med 0.00 p90 0.04 max 0.65; Jansons med 0.00 p90 0.05 max 0.42; Jarvi med 0.00 p90 0.02 max 0.79
```

## 운영 적재 차례

1. `seed-publish-job.yaml`(`BATCH=fullperf-2026-12-12-197`): 새 원본 5, 새 구간 2, 연주 20. 클립은 맥미니 캐시에 있어 다시 써요.
2. `retire-performances-job.yaml`: 옛 띠 6개. 1 바로 뒤에 돌려요.
3. `listening-notes-load-job.yaml`: 28줄. 바로 뒤에 영어 짝 PR 을 머지·배포해요.
4. 운영 DB 에서 id 를 읽어 `fill_ids.py sources`·`fill_ids.py clips` 를 돌리고 후속 PR 로 커밋해요.
5. 원본 파일 5개를 데워 `warmedAt` 을 넣은 직후, 원본 파일·원본 구간 Job(`--publish`)·곡선·클립 지도·전곡 지도 Job 을 돌려요.
6. 원본 파일 음량 곡선(`media.loudness`)은 공개 뒤 `media-loudness-measure-job.yaml` 로 재서 후속 PR 로 넣어요.

## 시험 MySQL 결과(운영 덤프 12/12 13:38 KST + master 5749b0d, 운영 차례 그대로)

`cm-p197-mysql` 에 넣었어요. 모든 단계를 dry-run → 적재 → dry-run 으로 돌렸고, 두 번째 dry-run 은 전부 계획 0 이었어요.

| 단계 | 계획 |
|---|---|
| 후보 | 원본 5, 구간 2, 후보 20, 크레딧 8, 연주 20, clip_jobs 20 |
| 승인·클립 | assets +20, 발행 전이 40 |
| 퇴역 | 연주 6, 노트 6 |
| 노트 | 구간 안내 고침 4, 추천 비교 +2·고침 2, 연주 노트 +20 |
| 원본 파일 | +5, 모두 공개(`--allow-unwarmed`) |
| 원본 구간 | +25, 모두 공개 |
| 곡선·클립 지도·전곡 지도 | 20·20·16 |

- 브랜치 서버 API
  - `/pieces/197/comparison-sectors`: 구간 4개가 악장 순서(I·II·III·IV)로 나오고 모두 `part` 가 채워졌어요.
  - `/pieces/197/media-alignments`: 악장 4개, 악장마다 원본 4개(기준 빼고). 1악장 카라얀·얀손스는 조각 둘이에요.
  - 구간마다 연주 5개 모두 `media.work`·곡선·클립 지도·노트가 있어요.

## 확인할 것

`listening-links.md` 의 8곳이에요. 특히 1번(1악장 띠 시작이 알레그로 몰토 첫머리인지)이 틀리면 새 구간 `mv1-allegro-opening` 의 띠 다섯과 안내를 다시 만들어요.

## 검사

- 영어 짝 PR 의 SQL 을 노트 적재 뒤 돌리니 구간 4·연주 노트 20·추천 비교 4 의 영어가 모두 찼어요. 두 번 돌려도 같아요.
- `cargo fmt --check`·`clippy -D warnings`·`cargo test --all-features`·`cargo build --release`, `ruff`·`ruff format --check`·`mypy`(curation 폴더 포함)·`pytest` 모두 통과했어요.
- front 파서로 응답을 읽는 시험은 하지 않았어요. 응답 꼴은 #132 와 같아요.
