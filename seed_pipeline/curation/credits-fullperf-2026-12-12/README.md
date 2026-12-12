# 전곡 시범 묶음 빠진 지휘자·악단 크레딧 (2026-12-12)

12/12·12/13 전곡 시범 묶음의 보고서에 「DB 에 없어 크레딧에 안 넣음」으로 남은 지휘자와 악단을 모아 채워요.
인물·악단을 먼저 추가하고 크레딧을 넣어요. 대상 묶음은 모두 운영에 적재됐어요(77 「영웅」은 12/12 밤 적재, 연주 1400~1419).
새 18곳 가운데 Wikimedia Commons 자유 라이선스 사진이 있는 다섯 곳은 얼굴 그림도 채워요.

## 파일

| 파일 | 내용 | 적재 |
|---|---|---|
| `migrations/202612139801_add_fullperf_missing_conductors_orchestras.sql` | 새 인물·악단 17곳(엔티티·이름·식별자·artists), 신포니아 바르소비아 artists 행 | 배포 때 |
| `migrations/202612139802_fill_loaded_fullperf_credits.sql` | 132·197·198 크레딧 17줄, 1135 이스라엘 필 순서 1→2 | 배포 때 |
| `migrations/202612139803_fill_emperor_fullperf_credits.sql` | 80 크레딧 5줄, 김선욱 KBS교향악단 순서 1→2 | 배포 때 |
| `migrations/202612139804_fill_beethoven_violin_concerto_fullperf_credits.sql` | 81 크레딧 2줄 | 배포 때 |
| `migrations/202612139805_fill_beethoven7_fullperf_credits.sql` | 438 크레딧 1줄 | 배포 때 |
| `migrations/202612139811_fill_eroica_fullperf_credits.sql` | 77 크레딧 1줄 | 배포 때 |
| `migrations/202612139812_fill_fullperf_artist_faces.sql` | 새 연주자 다섯 곳 얼굴 그림과 출처(`entity_images` profile) | 배포 때 |
| `artist-faces.jsonl` | 고른 사진·지은이·라이선스·확인 메모 | - |
| `make_sql.py` | 위 SQL 을 만드는 스크립트(Python 3.12, `uv run python`) | - |
| `wikidata-snapshot.json` | 12/12 에 Wikidata 에서 읽은 라벨·식별자·생년·창단 연도 | - |

크레딧 SQL 은 영상 id 와 작품 id 로 원본을 찾아요. 원본이 없으면 0줄로 끝나고, 마이그레이션은 다시 돌지 않아요.
그래서 아직 적재되지 않은 묶음을 더할 때는 `make_sql.py` 의 `NOT_LOADED` 에 작품을 넣어 `pending/` 으로 빼 둬요.

```bash
cd seed_pipeline && uv run python curation/credits-fullperf-2026-12-12/make_sql.py <출력 폴더>
```

## 넣은 것

| 묶음 | 영상 | 연주 | 넣은 크레딧 | 근거 |
|---|---|---|---|---|
| 132 쇼팽 피협 1 | `614oSsDS734` | 조성진 | 카스프시크(지휘 1), 바르샤바 필(악단 2) | Chopin Institute 공식 설명 |
| 132 | `GI4kddnwrSY` | 에릭 루 | 카스프시크, 바르샤바 필 | Chopin Institute 공식 설명 |
| 132 | `UcOjKXIR8Iw` | 브루스 리우 | 보레이코, 바르샤바 필 | Chopin Institute 공식 설명 |
| 132 | `qmhg5v9nk-k` | 아르헤리치 | 카스프시크, 신포니아 바르소비아 | 팬 채널 설명 + 쇼팽 연구소 음반 NIFCCD 038 |
| 197 드보르자크 9 | `jOofzffyDSA` | 오로스코에스트라다 | 프랑크푸르트 방송 교향악단(악단 1) | hr 공식 설명 |
| 197 | `uOmaQSqnPfw` | 예르비 | 톤할레 오케스트라 취리히(악단 1) | DW 공식 제목·설명 |
| 198 드보르자크 첼로 협주곡 | `RPYCKewOv_s` | 문태국 | 한경arte필하모닉(악단 1) | 예울마루 공식 제목 |
| 198 | `m1Ry8orGX78` | 마이스키 | 장한나(지휘 1) | crediatv 공식 설명 |
| 198 | `190faUQ7xJg` | 요요 마 | 베르그만(지휘 1), 캘거리 필(악단 2) | 캘거리 필 공식 설명 |
| 198 | `1-YiERbdGsQ` | 페란데스 | 페트렌코(지휘 1), 이스라엘 필은 1→2 | 본인 공식 채널 설명 |
| 198 | `-cZhbxnkxaU` | 모저 | 흐루샤(지휘 1), 프라하 필하모니아(악단 2) | 본인 공식 채널 설명 |
| 80 「황제」 | `yTLOQGF-c1E` | 마우리치오 폴리니 | 다니엘레 폴리니(지휘 1), 갈리시아 교향악단(악단 2) | 갈리시아 교향악단 공식 설명 |
| 80 | `Uo3DDA6k_X0` | 김선욱 | 펠츠(지휘 1), KBS교향악단은 1→2 | KBS클래식 공식 설명 |
| 80 | `oYLyfaRxh9o` | 피에몬테시 | 알티노글루(지휘 1), 프랑크푸르트 방송 교향악단(악단 2) | hr 공식 설명 |
| 81 베토벤 바협 | `hb0BaqptoLo` | 힐러리 한 | 알티노글루, 프랑크푸르트 방송 교향악단 | hr 공식 설명 |
| 438 베토벤 7 | `fWGCB81TFPQ` | 오로스코에스트라다 | 프랑크푸르트 방송 교향악단(악단 1) | hr 공식 설명 |
| 77 「영웅」 | `kwRVR-TmKYw` | 헤레베허 | 네덜란드 방송 체임버 필하모닉(악단 1) | AVROTROS 공식 설명 「Radio Kamer Filharmonie」, 2011 녹화 |

## 못 넣은 것

| 묶음 | 영상 | 빠진 이름 | 이유 |
|---|---|---|---|
| 198 | `RPYCKewOv_s` | 지휘 최수열 | Wikidata·MusicBrainz 항목이 없어요 |
| 198 | `m1Ry8orGX78` | 디토 오케스트라 | Wikidata·MusicBrainz 항목이 없어요 |
| 158 「비창」 | `65nvqmVhZ3g` | 원코리아오케스트라 | Wikidata·MusicBrainz 항목이 없어요 |
| 80 | `qP9gE8Enxfo` | 원코리아오케스트라 | 같은 이유예요 |
| 81 | `opQYmwJu6rw` | KBS교향악단(정경화) | KBS교향악단은 DB 에 있어요(artist 329). 다만 설명에 악단 이름이 없어요(출연: 정명훈·정경화, 장소도 세종문화회관/KBS Hall 로 엇갈림). 채널 이름은 악단 근거로 치지 않아요 |
| 77 | `RkP33esCi5g` | 번스타인 영상의 악단 | 설명에 악단이 없어요(팬 채널) |
| 132 | `gSoK988NAiM` | 랑랑 2004 실황의 지휘자·악단 | 설명에 지휘자·악단이 없어요(팬 채널 piano345) |

## 전수 범위

- 살펴본 묶음: 12/12·12/13 의 77·79·80·81·121·132·158·197·198·356·373-asm·438·458-asm 보고서와 README.
- 79·121·356·373-asm·458-asm 에는 빠진 크레딧이 없었어요.
- 76 은 아직 작업 중이라(보고서 없음) 보지 못했어요. 이 PR 이 배포된 뒤에는 hr 교향악단(Q265481) 같은
  새 악단을 후보 `credits` 에 바로 적을 수 있어요.

## 식별자

- 인물·악단은 Wikidata 항목에 실린 식별자(wikidata·musicbrainz_artist·viaf·gnd·isni)만 써요. 이름만 보고 다른 곳의 id 를 이어 붙이지 않았어요.
- 보레이코의 MBID 둘 가운데 `3dd06aa7…` 은 `ee363c51…` 로 리다이렉트돼서 뺐어요.
- 베르그만(Q139009246)은 Wikidata 에 라벨이 없지만, 실린 GND 1187167185 가 「Bergmann, Rune · 1976 · Dirigent · Norwegen」이에요. 같은 이름의 MusicBrainz 항목은 Wikidata 와 이어져 있지 않아 넣지 않았어요.
- 한경arte필하모닉은 Wikidata 항목이 없어요. MusicBrainz `d80af41d…`(2015 창단, 한국, 공식 사이트 hkphil.com 링크)만으로 만들었고, 크레딧도 이 MBID 로 찾아요.
- 신포니아 바르소비아는 엔티티 `9dde88a3…`(seed, 식별자 5개)가 이미 있어요. artists 행과 한국어 이름만 붙였어요.
- 넣기 전에 모든 식별자를 운영 `external_identifiers` 에서 찾아봤어요. 걸린 것은 신포니아 바르소비아와 KBS교향악단뿐이에요.

## 얼굴 그림

Wikidata 항목의 P18(대표 사진)만 후보로 봤어요. 이름으로 Commons 를 검색하지 않았어요. 한 장씩 눈으로 확인했고, 1280px 이 넘는 사진은 Commons 1280px 썸네일 주소(upload.wikimedia.org, 이미지 프록시 허용 호스트)를 써요.

| 연주자 | 사진 | 라이선스 · 지은이 |
|---|---|---|
| 바실리 페트렌코 | 분장실에서 악보 앞에 앉은 반신 | CC BY-SA 3.0 · Brenda Dalle |
| 야쿠프 흐루샤 | 체코 필을 지휘하는 모습 | CC BY-SA 4.0 · Ceskafilharmonie |
| 프랑크푸르트 방송 교향악단 | 단원 전체가 걸어 나오는 단체 사진(2013) | CC BY-SA 4.0 · Benjamin Knabe |
| 신포니아 바르소비아 | 2009 라 폴 주르네 낭트 공연 | CC BY-SA 3.0 · Pymouss |
| 갈리시아 교향악단 | 코루냐 오페라 궁전 리허설 전경 | CC BY-SA 3.0 · Elisardojm |

못 넣은 13곳:

| 연주자 | 이유 |
|---|---|
| 장한나 | P18 이 협연 피아니스트(빨간 드레스)가 주인공인 사진이라, 네모로 자르면 다른 사람이 보여요 |
| 알랭 알티노글루 | P18 이 위에서 내려다본 어두운 리허설 사진이라 얼굴이 안 보여요 |
| 바르샤바 필·톤할레 | P18 이 1900년대 흑백 단체 사진이라 지금 악단 모습이 아니에요(퍼블릭 도메인이라 쓰려면 쓸 수는 있어요) |
| 베르그만·카스프시크·보레이코·다니엘레 폴리니·펠츠 | Wikidata 에 P18 이 없어요 |
| 캘거리 필·프라하 필하모니아·네덜란드 방송 체임버 필·한경arte필 | P18 이 없어요(프라하 필하모니아는 로고만 있어요) |

신포니아 바르소비아 엔티티에는 같은 사진의 seed 행(REVIEW_REQUIRED, 주 사진 아님)이 이미 있어요. 새 PUBLISHED 행은 그 옆에 하나 더 생겨요. 운영의 다른 278곳도 이런 꼴이에요.

## 시험 (cm-shared-mysql 의 cm_credit, 12/12 21:22 운영 덤프, origin/master 합친 뒤)

- `migrate` 로 마이그레이션 7개(9801~9805·9811·9812) 적용 성공. artists +18, authority_entities +17, entity_names +35, performance_credits +26, entity_images +5, image_url 채운 연주자 5.
- 기존 `editor_locked` artists 541행의 이름·분류·등급·생년·국적·image_url 체크섬이 적용 전과 같아요.
- 모든 SQL 본문을 한 번 더 돌리면 바뀐 줄이 0이에요.
- 로컬 서버 `/api/sectors/{id}/comparison-performances` 에서 페란데스는 독주자 0 → 페트렌코 1 → 이스라엘 필 2, 김선욱은 김선욱 0 → 펠츠 1 → KBS교향악단 2 로 나와요.

## 알아 둘 것

- 머지 직전에 새 식별자가 운영 `external_identifiers` 에 생기지 않았는지 다시 봐야 해요. 다른 묶음이 같은 악단을 먼저 만들면 uuid5 가 달라 유니크 제약에 걸려요. 12/12 21:2x 운영 대조에서 새 식별자 84개 가운데 겹친 것은 0개였고, 다른 브랜치·워크트리의 마이그레이션에도 없었어요.
- 새 18곳 가운데 13곳은 얼굴 그림이 여전히 비어 있어요(위 표).
- 80 묶음 노트의 `facts` 에는 「크레딧에 없는 지휘자·악단」이 적혀 있어요. 이 PR 뒤에는 폴리니·김선욱·피에몬테시 연주의 이름이 크레딧과 `facts` 에 두 번 나와요. 노트를 고치는 일은 80 담당이 정해요. 132·197·198·81·438 노트의 `facts` 에는 새로 넣은 이름이 없어요.
- 순서를 1→2 로 옮긴 두 줄(1135 이스라엘 필, 1140 김선욱의 KBS교향악단)이 있어요. 이 원본의 후보를 다시 적재하거나 새 구간을 붙이면 `CREDIT_STATE_CONFLICT` 로 멈춰요. 그때는 후보의 악단 순서를 2로, 지휘자를 1로 고쳐 적어야 해요.
