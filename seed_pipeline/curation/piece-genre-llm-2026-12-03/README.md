# '기타' 갈래 LLM 확인 (2026-12-03)

12/3 설계안 F10·F11(사용자 답: 추천대로)을 따라 S·A 작곡가의 '기타'(갈래 없음) 652곡을 LLM 으로 분류했어요.
LLM 은 API 키 없이 **세션 서브에이전트**로 돌렸어요(묶음 55곡, 동시 4개). 이 폴더의 `genre_llm.py` 는 그 앞뒤만 해요.

- 대상: S·A 작곡가의 '기타' 1,066곡에서 글래스 266(F6)·피아졸라 142(F7)·멜로드라마 6(F8)을 뺀 **652곡**.
  피아졸라 성악 84곡 다시 보기는 F7 이 머지된 뒤 따로 해요(이미 있는 값을 바꾸는 일이라 전부 확인표로).
- 자신감 '높음'만 바로 채우고(`202612035001`), '중간'·'낮음'은 사용자 확인표로 보내요. '모름'은 '기타'에 그대로 둬요.
- **빈 칸만 채워요.** 갈래·형식이 둘 다 비어 있고 제목이 덤프 때와 같을 때만 바꿔요(11/17 #98 과 같은 방식).
  652곡 중 642곡이 `editor_locked=1`(작품 행 기본값)이라 잠금으로 거르면 한 곡도 못 채워서, 잠금 대신 '빈 칸만' 가드를 써요.

## 파일

| 파일 | 내용 |
|---|---|
| `prompt.md` | 서브에이전트가 읽는 분류 지침(갈래 8종·형식 59개, 경계 규칙, 자신감 기준) |
| `genre_llm.py` | `inputs`(덤프 → 입력) · `split`(묶음) · `score`(시험 채점) · `collect`(검증·처리 길) · `migration` |
| `piece_forms.tsv` | 운영 `piece_forms`(형식 → 갈래). `collect` 가 갈래·형식 쌍을 검사할 때 써요 |
| `inputs/` | `target.jsonl`(652) · `test.jsonl`(정답 200) · `control.jsonl`(대조군 26) · 정답지 · `reject_1117.json` |
| `runs/test_v1/` · `runs/target_v1/` | 서브에이전트 출력 원문, 시험 채점표 |
| `results/target.jsonl` | 652곡 결과 + 처리 길(`apply`·`review`·`keep`)과 표시(`canon`·`rejected1117`) |

LLM 에게 주는 것: 제목, 영문 제목, 작곡가와 생몰년, 연도, 작품번호, 길이, 설명, Apple Music 음반 이름(URL 에서 뽑음),
악장 이름, 11/17 에 받아 둔 MusicBrainz work(`../piece-genre-fill-2026-11-17/mb_works.jsonl.gz`: 설명·유형·가사 언어·작사가 등 관계·부모 작품·태그).
서브에이전트는 지침과 입력 파일만 읽고 파일·DB·웹은 보지 못하게 했어요(정답 유출 방지, 시험과 본 실행 같은 조건).

## 시험: 정답을 아는 200곡

11/17 에 손 카탈로그 표시로 채운 455곡(`fills.jsonl` 의 catalog 규칙)에서 갈래별로 고르게 200곡을 뽑아 갈래를 가리고 맞히게 했어요.
대상 652곡은 MB 편성 설명이 거의 없어서(652곡 중 29곡) 시험 입력에서는 MB 설명·유형·태그를 뺐어요(`split --hard`).
비워야 하는 곡을 채우는지 보려고 대조군 26곡(전자·멜로드라마 17, 작사가만 보면 성악으로 틀리는 무대 작품 7 등)을 섞었어요.

| 자신감 | 갈래 맞음 |
|---|---:|
| 높음 | **133/135 (98.5%)** — 남은 칸에 편성 낱말이 없는 줄만 보면 79/80 |
| 중간 | 41/43 (95.3%) |
| 낮음 | 13/13 |
| 모름 | 9곡 비움 |

- 높음에서 틀린 2곡은 베토벤 징슈필 삽입 아리아·「Die Ehrenpforten」 피날레(답안지 성악, LLM 무대 발췌)라 답안지 쪽도 애매해요.
- 형식은 갈래가 맞은 187곡 중 140곡 같음, 41곡은 답안지가 거친 값(`piano_other` 등)인데 LLM 이 더 구체적인 형식을 냄, 6곡 다름.
- 대조군 26곡: 23곡 맞음. 틀린 3곡(마데르나 「Venetian Journal」·베리오 「Altra voce」 → 성악, 풀랑크 「Le Gendarme incompris」 → 부수음악)은 모두 '중간'이라 확인표로 가요. '높음'으로 잘못 채운 대조군은 0곡이에요.

## 본 실행: 652곡

| 처리 | 곡 | 내용 |
|---|---:|---|
| 바로 채움(`apply`) | 292 | 자신감 높음 312곡 중 카논·음악적 농담 15곡과 11/17 REJECT 5곡을 뺀 것 → `202612035001` |
| 확인표(`review`) | 280 | 중간 208 + 낮음 52 + 위에서 뺀 높음 20 |
| 그대로 '기타'(`keep`) | 80 | 모름 36 · 편성 자유 22 · 전자 음악 11 · 퍼포먼스 등 11 (케이지가 43곡) |

**다시 확인**: 시험 200곡은 작곡가가 대상과 거의 겹치지 않고(대상 652곡 중 시험에 나온 작곡가의 곡은 99곡), 채운 292곡 중 116곡은 근거가 'LLM 이 이 작품을 알고 있음'뿐이에요.
그래서 292곡을 새 서브에이전트에게 앞 답을 보여 주지 않고 한 번 더 맡겼어요(`runs/recheck_v1/`). 갈래는 292곡 모두 같았고(두 번째 자신감 높음 236·중간 56),
형식은 272곡 같고 20곡 달랐어요(첫 답 형식을 씀). 그래서 292곡을 그대로 채워요.

시험 DB(운영 `pieces`·`piece_forms`·`composers` 덤프, 운영 마이그레이션 202612031002 까지)에서 `202612035001` 을 두 번 넣어 확인했어요:
빈 갈래 8,373 → 8,081(292곡), 두 번째에도 해시 같음, 갈래와 형식이 어긋나거나 한쪽만 찬 줄 0.

## 다시 만들기

`seed_pipeline` 에서(덤프 SELECT 는 운영 MySQL 읽기만)

```bash
F=curation/piece-genre-llm-2026-12-03
uv run python $F/genre_llm.py inputs --dump <pieces.tsv> --unclassified <12/3 API '기타' 목록 unclassified.json>
uv run python $F/genre_llm.py split $F/inputs/testmix.jsonl <작업>/test_v1 --size 57 --hard
uv run python $F/genre_llm.py split $F/inputs/target.jsonl <작업>/target_v1 --size 55
# 묶음마다 서브에이전트: prompt.md 와 in_NN.jsonl 만 읽고 out_NN.jsonl 을 씀
uv run python $F/genre_llm.py score <작업>/test_v1
uv run python $F/genre_llm.py collect <작업>/target_v1 $F/results/target.jsonl
uv run python $F/genre_llm.py migration $F/results/target.jsonl ../migrations/<번호>.sql --dump <pieces.tsv> --header "…"
```

`pieces.tsv` 는 숨기지 않은 작곡가의 숨기지 않은 작품마다 id·작곡가(이름·영문·등급·생몰년)·제목·영문 제목·work_type·작품번호·카탈로그·연도·길이·갈래·형식·잠금·출처·설명·Apple/Spotify 링크·MBID·최상위 악장 이름(` | ` 로 이음)을 담은 TSV 예요.
확인표 결정은 `migration --decisions <결정.json>` 으로 새 번호(`2026120350xx`)에 넣어요. 이미 적용된 마이그레이션은 고치지 않아요.
