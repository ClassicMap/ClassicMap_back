# 원본 파일 음량 곡선 측정 2026-12-10

운영에 공개된 원본 파일(media_files, status PUBLISHED·is_current) 전부의 음량 곡선을 잰 기록이다.
결과는 `loudness-profiles.jsonl` 이고, `load_loudness_profiles` 가 `mediaFileId` 줄을
`media_loudness_profiles` 에 넣는다. API 는 비교 연주의 `media.loudness` 로 낸다.

## 재는 방식 (`ebur128-short-v1`, 1초 간격)

- `scripts/measure_loudness.py --kind media`. 클리퍼 이미지(ffmpeg 8)로 클리퍼 캐시 `media/` 를 읽기 전용으로 붙여 잰다
- 클립 곡선과 같은 EBU R128 단기 음량(3초 창, 창 가운데 기준)을 1초 간격으로 뽑는다
- 파일 전체에서 가장 센 곳을 0dB 로 둔 상대값이다. 바닥은 -60dB. 작품 앞뒤 박수·무음도 범위 안이다
- 곡선의 i 번째 값은 원본 시각 `source_start_ms + i * 1000` 이 가운데인 창의 세기다(세 파일 모두 `source_start_ms` 0)
- 재기 전에 파일의 sha256 을 `media_files.sha256` 과 맞춘다

## 차례

1. 측정 목록을 만든다(읽기만 한다). SELECT 는 `deploy/media-loudness-measure-job.yaml` 머리에 있다
2. `deploy/media-loudness-measure-job.yaml` 로 잰다. 결과는 Job 로그의 `{` 로 시작하는 줄이다
3. 결과를 이 디렉터리의 `loudness-profiles.jsonl` 로 커밋하고 이미지를 굽는다(`/app/seed/` 로 들어간다)
4. `deploy/loudness-load-job.yaml` 로 dry-run → 적재 → dry-run(계획 변경 0) 순으로 넣는다

## 결과 (2026-12-10)

베토벤 교향곡 5번(작품 75) 원본 파일 3개를 모두 잼(실패 0). Job 27초.

| media_files | 영상 | 길이 | 점 수 | 가장 센 곳 |
|---|---|---|---|---|
| 4 | NWWbA5H5pEs | 31:38.9 | 1,899 | 4:25 |
| 5 | PPl8nIbzMj0 | 33:32.1 | 2,013 | 22:33 |
| 6 | q_kw904K2bw | 39:06.9 | 2,347 | 35:51 |

- 파일 4 는 로컬 ffmpeg 로 따로 잰 곡선과 모든 점이 같다
- 파일 4 곡선의 띠 구간을 같은 연주의 클립 곡선 4개(연주 96·97·1193·1194)와 맞대면 넷 다 어긋남 0ms 에서
  상관이 가장 높다(0.980~0.999). 클립 앞뒤 1.5초(클립은 창이 덜 찬 곳을 첫·끝 값으로 채움)를 빼면
  정규화 차이 말고 남는 차이는 최대 0.7dB 다
