# 원본 파일 음량 곡선 측정 2026-12-12 d

12/12 에 공개한 원본 파일 가운데 음량 곡선이 없던 114개의 곡선이에요.

- 단악장 셋째 묶음 109개 (`fullmedia-single-2026-12-12-c`)
- 브리튼 3개 (`fullperf-2026-12-12-356`), 아이브스 이은 원본 2개 (`fullperf-2026-12-12-373-asm`)

재는 방식과 차례는 `media-loudness-2026-12-10/README.md` 와 같아요. 측정할 목록은 운영 DB 를 읽기만 해서 만들었어요. 조건은 `media_files` 가운데 PUBLISHED 이면서 `is_current` 이고 `media_loudness_profiles` 줄이 없는 것이에요. Job 은 114/114 성공, 실패 0이에요.

적재: 이미지를 구운 뒤 `deploy/loudness-load-job.yaml`(`__RUN__`=media-loudness-2026-12-12d)을 dry → apply → dry(0) 차례로 돌려요.
