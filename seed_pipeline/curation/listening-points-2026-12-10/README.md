# 들을 곳 공통 지점: 정렬 지도 있는 194구간 (2026-12-10)

비교 화면의 「들을 곳」 칩을 **구간마다 같은 음악 지점·같은 이름**으로 바꿔요. 연주를 바꿔도 같은 이름의 칩이 같은 마디를 가리켜요.
규칙은 `.claude/skills/comparison-seed/references/08-listening-notes.md` 의 "구간 공통 지점"이에요(#145).

- 대상: 클립 정렬 지도(`clip_alignment_maps`)가 있는 194구간 전부. 지도 없는 66구간은 다음 묶음이에요.
- 노트 글은 칩 시각·이름에 기대는 문장만 고쳤어요(83줄). 나머지 글·facts·evidence 는 운영 값 그대로예요.
- 적재 순서(B5): front #124 → front 칩 대비 PR(#126) 운영 반영 → 이 데이터 적재.

## 파일

| 파일 | 쓰임 |
| --- | --- |
| `notes.jsonl` | 적재기 입력. 연주 노트 586줄 + 추천 비교 194줄. 들을 곳은 원본 좌표 `atMs` 예요 |
| `points.jsonl` | 구간 지점 정의(기준 클립 `refMs`·이름·악보 신호·근거). lint 입력이고 적재하지 않아요 |
| `picks.jsonl` | 구간마다 고른 결과 원본(지점 모양 `shape`, 근거 설명, 고친 글, `doubt`) |
| `checks.tsv` | 지점 × 연주마다 곡선 모양 점검 결과 |
| `en-edits.tsv` | 한국어를 고친 줄의 옛·새 한국어와 영어. 마이그레이션 `202612100901` 을 여기서 만들었어요 |
| `lint-clips.tsv`, `lint-alignment-maps.jsonl` | lint `--clips`·`--alignment` 입력(운영 값 사본). 이미지에 안 들어가게 이름을 바꿨어요 |
| `BRIEF.md` | 지점을 고른 서브에이전트에게 준 지시 그대로 |

## 만든 법

1. 운영에서 읽기만 해서 구간·연주·클립 정렬 지도·음량 곡선·지금 노트를 받고, 구간마다 카드를 만들었어요.
   카드에는 기준 연주 축으로 옮긴 각 연주 음량(1·2·5·10초 간격), 크게 오름·골짜기, 모든 연주 공통 사건, 가장 센 곳 벌어짐, 지금 노트가 있어요.
2. Opus 서브에이전트가 3구간씩 카드와 악보 지식으로 지점을 골랐어요(소리는 못 들음). 63묶음, 동시 5개.
3. 조립하면서 지점마다 모든 연주의 곡선 모양을 점검했어요. 한 연주라도 이름과 모양이 안 맞으면 `measured` 를 `listening-needed` 로 내렸어요.
   - 오름(`rise`): 3초 안에 +3dB / 여려짐(`drop`): 앞 3초보다 3dB 넘게 낮음 / 골짜기(`dip`): ±3초 최저와 1.5dB 안
   - 「절정」: 그 연주의 가장 센 곳과 3초 안 / 다른 봉우리: ±8초 안 가장 센 곳과 3초 안
4. 지점 시각은 기준 클립 `refMs` 를 각 연주 정렬 지도 `positionsMs[refMs/500]` 로 옮긴 뒤 `atMs = startMs + 클립 ms` 로 적었어요.
5. 지점이 하나라도 `listening-needed` 면 그 구간 노트 줄 evidence 에 `{"kind":"listening","status":"needed"}` 를 붙였어요.
   모든 줄에 `{"kind":"commonPoints","run":"listening-points-2026-12-10","points":[...]}` 가 있어요.

## 숫자

- 지점 524개(구간당 3개 142·2개 46·1개 6). 고른 이가 `measured` 라 한 387개 중 107개를 곡선 점검으로 내려서 `measured` 280(53%)·`listening-needed` 244(47%)
- 구간 194개 중 158개(81%), 노트 줄 780개 중 498개(64%)에 `listening needed` 가 붙었어요
- 고친 글 83줄(연주 노트 66·추천 비교 17), 50구간. 대부분 공통 「절정」 칩이 없는데 「절정」이라 쓴 문장이에요
- 서브에이전트 토큰 4,767,311(묶음당 평균 75,672), 멈춘 묶음 0

## 검사

```bash
python3 .claude/skills/comparison-seed/scripts/lint_listening_notes.py \
  seed_pipeline/curation/listening-points-2026-12-10/notes.jsonl \
  --points seed_pipeline/curation/listening-points-2026-12-10/points.jsonl \
  --clips seed_pipeline/curation/listening-points-2026-12-10/lint-clips.tsv \
  --alignment seed_pipeline/curation/listening-points-2026-12-10/lint-alignment-maps.jsonl
# 780줄(연주 노트 586), 문제 0개
```

- 모든 들을 곳 1,973개가 운영 연주 `start_ms..end_ms` 안이에요.
- `en-edits.tsv` 의 옛 한국어 83줄은 운영 `SHA2(headline·title, note)` 와 모두 같아요(12/10 읽기 대조).

## 적재

```bash
# 마이그레이션 202612100901 은 백엔드 배포 때 들어가요(영어만, 한국어가 옛 값이든 새 값이든 맞을 때)
/app/load_listening_notes --input /app/seed/listening-points-2026-12-10/notes.jsonl --run-id listening-points-2026-12-10 --dry-run
/app/load_listening_notes --input /app/seed/listening-points-2026-12-10/notes.jsonl --run-id listening-points-2026-12-10
/app/load_listening_notes --input /app/seed/listening-points-2026-12-10/notes.jsonl --run-id listening-points-2026-12-10 --dry-run  # 바뀜 0
```

`deploy/listening-notes-load-job.yaml` 에서 `__RUN__` 을 `listening-points-2026-12-10` 로 바꿔 돌려요.

## 들어 볼 곳

`listening-needed` 지점은 `points.jsonl` 에서 찾고, 왜 흐린지는 `picks.jsonl` 의 `doubt`, 어느 연주가 모양이 안 맞는지는 `checks.tsv` 에 있어요.
고른 이가 따로 짚은 것:

- 처음 3초 금지 때문에 구간 안내가 짚은 첫머리 차이를 칩으로 못 보여 주는 구간이 여럿이에요(75·126·134·148·159·169·173·179·216·255 등)
- 반복을 건너뛴 연주는 지도가 평평해요(26 굴드). lint 는 평평한 구간 안 어느 기준 시각이든 지점 근처면 같은 자리로 봐요
- 「가장 여린 곳」은 그 자리 ±3초 최저라는 뜻이에요. 클립 끝 잔향이 더 낮은 연주가 있어요(171·232)
