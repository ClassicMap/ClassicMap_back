# 비교 영상 → 앨범 트랙 연결 첫 적재 (2026-12-15)

비교 영상 236개를 애플뮤직 앨범·트랙에 잇는 첫 적재 파일이에요. 설계와 판정 기준은 설계 문서
「비교 영상 → 앨범 트랙 잇기 설계」(Claude Doc)에 있어요. 시범·2차 검수 원본은 `renewal-mock/handoff/video-album/work/` 에 두었어요.

## 파일

| 파일 | 내용 |
|---|---|
| `links.jsonl` | 적재기 입력 137줄. 한 줄이 (영상, 애플 앨범) 하나 |
| `review-without-album.json` | 검수가 필요하지만 고른 판이 없어 줄을 만들지 않는 영상 19개와 까닭 |

`links.jsonl` 의 `proposal` 은 둘이에요.

- `PUBLISH` 114줄: 1차 자동 OK 50 + 2차 검수(규칙·Claude 판단) 64. 앨범·트랙이 DB 에 들어오면 바로 PUBLISHED, 그 전에는 APPROVED.
- `REVIEW` 23줄: 가장 약한 근거 단계(레이블·길이 1초 안·연주자 앨범)와 다른 판으로 고른 모음집·박스. 판을 골라 둔 채 REVIEW_REQUIRED 로 들어가고 검수 화면에서 승인해야 공개돼요.

236개 중 나머지 80개는 공연·방송 영상이라 줄을 만들지 않아요.

## 운영 DB 와 맞대 본 것 (읽기 전용, 2026-12-15)

- 137줄 모두 `performanceSourceId` 의 YouTube 영상 id 가 `videoId` 와 같아요.
- `recordingId` 가 있는 76줄은 모두 그 애플 앨범의 DB 줄이에요. 같은 애플 앨범이 DB 에 2~3줄인 앨범은 우리 연주자가 참여자로 든 줄을 골랐어요.
- `PUBLISH` 중 41줄(앨범 39장)은 DB 에 없는 앨범이라 스냅숏으로 새로 넣어요. `REVIEW` 중 20줄은 앨범이 DB 에 없어 승인 뒤 넣어요.
- 137줄 모두 영상에 주 연주자 크레딧이 있어요.

## 운영 DB 사본에 넣어 본 결과 (2026-12-15, 이 맥의 시험 DB)

운영 덤프(읽기 전용)로 만든 시험 DB 에 스냅숏 없이 넣어 봤어요.

- 137줄 모두 들어갔고 영상·앨범 줄 어긋남은 0이에요. 두 번째 dry-run 의 계획 변경은 0이에요.
- 바로 공개된 것은 4줄뿐이에요. 운영 `recording_tracks` 가 비어 있어 트랙을 고른 줄은 스냅숏(트랙 목록)이 와야 공개돼요.
  나머지 PUBLISH 110줄은 APPROVED 로 기다리고, 스냅숏을 받아 다시 넣으면 공개돼요.

## 돌리는 순서

운영 반영은 사용자가 정해요. 머지·배포하면 서버가 뜰 때 migration `202612151001` 이 표를 만들어요.
그다음 `deploy/album-links-load-job.yaml` 을 써요. 한 Job 안에서 애플뮤직 스냅숏을 받고(백엔드와 같은 시크릿의 키)
manifest 를 로그에 남긴 뒤 dry-run → (apply 모드) 적재 → 두 번째 dry-run 을 돌려요.

```bash
RUN=album-links-2026-12-15
sed "s|__RUN__|$RUN|g; s|__MODE__|dry|g" deploy/album-links-load-job.yaml | kubectl apply -f -
sed "s|__RUN__|$RUN|g; s|__MODE__|apply|g" deploy/album-links-load-job.yaml | kubectl apply -f -
```

검수에서 DB 에 없는 판을 승인한 줄은 APPROVED 로 기다려요. 같은 Job 을 다시 돌리면(`--include-approved`) 그 앨범까지 받아 공개해요.
Job 이름이 같아서 다시 돌리기 전에 지난 Job 을 지워야 해요(하루 뒤 스스로 지워지기도 해요).

```bash
kubectl -n homeserver delete job album-links-load-$RUN-apply --ignore-not-found
sed "s|__RUN__|$RUN|g; s|__MODE__|apply|g" deploy/album-links-load-job.yaml | kubectl apply -f -
```

손으로 돌릴 때는 `fetch_album_link_catalog --input links.jsonl --out catalog.jsonl` 로 스냅숏과
`catalog.jsonl.manifest.json` 을 만든 뒤 `load_album_links --input links.jsonl --catalog catalog.jsonl` 를
`--dry-run` → 적재 → `--dry-run` 순서로 돌려요.
