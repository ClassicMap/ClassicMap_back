# 시간으로 정한 발췌 끝 다시 잡기 2026-12-04

「소스 체계 재설계」 1단계. 발췌 구간의 끝을 「기준 연주 머리부터 N초」(`07-excerpt.md` 의 `anchor: head`)로
정해 다른 연주에 옮긴 탓에, 끝 큐가 「발췌 끝」인 구간은 큰 소리 도중에 끊긴 것이 많다.
그 끝을 악구가 맺는 자리로 다시 잡는다.

## 대상

운영 DB 에서 끝 큐가 `발췌%끝%` 인 공개 구간은 103개(클립 309)다. 이 가운데 다악장 작품(전악장 연주와
악장 범위로 따로 다시 구함) 82구간을 빼고 단악장 곡·무대 발췌·작품집에 속한 **21구간, 클립 63개**가 대상이다.

- 단악장 곡 13 · 무대 발췌 7 · 작품집 1
- 이 중 218(포레 레퀴엠 Pie Jesu)은 세 클립이 원본 끝 1~4초 앞에서 끝나 사실상 한 곡 전체다. 실제로 잘린 것은 20구간이다
- 234(볼레로)는 되풀이 때문에 비용이 자리를 못 가리는 곡이라(`03-verification.md`) 마지막에 따로 본다

## 끝을 고르는 법

1. 원본은 맥미니 `clipper-cache/originals/{영상}-4efd52176fa3.mp4`(클리퍼가 자르는 바로 그 파일)의 오디오를 쓴다
2. 기준 연주(첫 연주)에서 0.05초 간격 RMS(0.4초 창)로 숨 자리 후보를 찾는다 — 앞 3초 최대보다 6dB 넘게 내려간 극소
3. 시작을 고정하고 끝을 열어 둔 chroma DTW(hop 2048)로 후보를 다른 두 연주에 옮긴다. 창은 후보보다 30초 넘게 길게
   잡고, B→C 로도 옮겨 세 연주가 1초 안에서 맞는지(닫힘) 본다
4. 연주마다 0.25초 음량으로 끝 둘레를 다시 보고, 소리가 꺼진 뒤·다음 어택 앞을 끝으로 둔다(1차는 정수 초, 2차부터 0.05초 단위)
5. 시작이 첫 음 뒤에 있으면(첫 음이 이미 울리는 중) 시작도 당긴다
6. 새 세 구간의 교차 정렬 비용(`align.pair_costs`)을 다시 잰다. 판정 기준은 0.11 이다

비용은 같은 음악인지 재는 자라서 끝을 고르는 근거로 쓰지 않았다. 근거는 음량과 악곡 구조다.

## 1차 5구간

| 구간 | 새 끝 | 까닭 | 교차 비용 옛 → 새 |
|---|---|---|---|
| 105 봄의 제전 서주 | 관현악 절정이 끊긴 뒤 | 원본은 서주 한 트랙(202~204초)인데 끝 트랙 경계가 「봄의 징조」로 바로 이어져 꺼지는 곳이 없다. 서주 안에서 소리가 꺼지는 곳은 절정이 뚝 끊기는 자리(세 연주 168~172초, 0.5초 만에 −20dB)뿐이라 그 1초 뒤로 잡았다. 첫 바순 음이 시작(2·3초)보다 앞(0.75~1초)에서 울리던 둘은 시작을 0 으로 당겼다 | 0.0758/0.0686/0.0796 → 0.0650/0.0725/0.0847 |
| 111 랩소디 인 블루 도입 | 소리가 처음으로 모두 멈추는 쉼 | 옛 끝 뒤 9~11초에 세 연주 모두 1~4초 동안 −35~−44dB 로 소리가 멈춘다(클립 안에서 처음). 그 쉼 안에서 끝낸다 | 0.0907/0.0672/0.0941 → 0.0974/0.0687/0.0946 |
| 166 탄호이저 서곡 도입 | 안단테 마에스토소 끝 | 옛 끝은 순례자 합창 주제가 트롬본으로 가장 크게 울리는 도중이다. 그 절정이 끝난 자리(옛 끝 +57~68초)는 현의 음형이 이어져 꺼지지 않는다. 안단테가 여리게 맺고 알레그로가 시작하기 직전(−30dB 대)에서 끝낸다. 클립이 4분 26초~5분 1초로 길어진다. 첫 화음이 시작(1·2초) 바로 앞 0.25~1초에서 오르던 셋은 앞 여백을 두려고 시작을 0 으로 당겼다 | 0.0478/0.0405/0.0499 → 0.0472/0.0423/0.0476 |
| 186 마니피카트 1곡 | 1곡 마지막 화음 | 원본이 1곡 한 트랙(173~188초)이라 곡 끝까지 담는다. 마지막 화음이 −45dB 아래로 사라진 뒤 끝낸다. 이름에서 「도입」을 뺀다. 윌런스는 첫 타격이 2.0초에 걸쳐 시작을 1 로 당겼다 | 0.0465/0.0434/0.0523 → 0.0439/0.0465/0.0503 |
| 230 목신의 오후 도입 | 첫 고조가 가라앉은 곳 | 옛 끝은 고조가 내려오는 도중(−20dB 안팎)이다. 3~4초 뒤 세 연주 모두 −34~−39dB 로 꺼진다. 아바도는 플루트 첫 음(2.25초)보다 늦게(4초) 시작해 시작도 2 로 당겼다 | 0.0668/0.0791/0.0871 → 0.0665/0.0793/0.0881 |

## 길이 — 정할 것

back CLAUDE.md 의 권장 길이는 30~120초(상한 600초)다. 위 다섯 가운데 셋이 권장을 넘는다.

| 구간 | 위 안(맺음) | 권장 안 대안 | 대안의 성격 |
|---|---|---|---|
| 105 봄의 제전 | 166~170초 | 없음 | 서주 안에서 세 연주가 함께 꺼지는 자리는 절정이 끊기는 곳뿐이다. 늘리지 않으면 지금(84~91초, 쌓아 가는 도중)대로 둔다 |
| 166 탄호이저 | 266~301초 | 109·113·119초 | 순례자 합창 두 번째 악구 뒤 숨(클립 최대보다 −10~−12dB). 꺼지는 곳은 아니고 현이 이어진다. 옛 끝보다 9~10초 앞 |
| 186 마니피카트 | 170~185초 | 113·108·118초 | 곡 가운데 종지 뒤 짧은 쉼(−21~−29dB, 1초 안팎). 옛 끝보다 12~14초 앞 |

대안 클립도 만들어 두었다(아래 표 끝 여섯 줄). 끝을 앞당기는 대안은 들을 곳이 범위 밖으로 나간다(원본 영상 시각) —
166 은 셋(얀손스 1:57, 넬손스 2:07 둘), 186 은 여섯(슈나이더 2:06, 라데만 1:51·2:01, 윌런스 2:02·2:10 과 추천 비교 2:10).
어느 쪽이든 노트는 다시 쓴다.

### 전후 비교

| 구간 | 연주자 | 옛 범위(초) | 새 범위(초) | 클립 길이 옛→새 | 옛 클립 | 새 클립 |
|---|---|---|---|---|---|---|
| 105 스트라빈스키 발레 <봄의 제전> · 제1부 서주 (바순 독주) | 야닉 네제 세갱 | 2~93 | 0~169 | 91→169 | [옛](https://kang1027.com/classicmap/clips/5ss-JBw08v4?end=93&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/5ss-JBw08v4?end=169&profile=v1-copy&start=0) |
| 105 스트라빈스키 발레 <봄의 제전> · 제1부 서주 (바순 독주) | 발레리 게르기예프 | 3~87 | 0~169 | 84→169 | [옛](https://kang1027.com/classicmap/clips/EkkFz9OlDLg?end=87&profile=v1-copy&start=3) | [새](https://kang1027.com/classicmap/clips/EkkFz9OlDLg?end=169&profile=v1-copy&start=0) |
| 105 스트라빈스키 발레 <봄의 제전> · 제1부 서주 (바순 독주) | 주빈 메타 | 2~88 | 2~172 | 86→170 | [옛](https://kang1027.com/classicmap/clips/uG6in-SrtdA?end=88&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/uG6in-SrtdA?end=172&profile=v1-copy&start=2) |
| 111 거슈윈 랩소디 인 블루 · 도입 (클라리넷 글리산도와 첫 주제) | Christopher O'Riley | 0~87 | 0~96 | 87→96 | [옛](https://kang1027.com/classicmap/clips/1wL7M4T7y-U?end=87&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/1wL7M4T7y-U?end=96&profile=v1-copy&start=0) |
| 111 거슈윈 랩소디 인 블루 · 도입 (클라리넷 글리산도와 첫 주제) | 레너드 번스타인 | 2~98 | 2~109 | 96→107 | [옛](https://kang1027.com/classicmap/clips/4jVh5cZ_ZvM?end=98&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/4jVh5cZ_ZvM?end=109&profile=v1-copy&start=2) |
| 111 거슈윈 랩소디 인 블루 · 도입 (클라리넷 글리산도와 첫 주제) | 장이브 티보데 | 6~97 | 6~106 | 91→100 | [옛](https://kang1027.com/classicmap/clips/6v-Jotfey68?end=97&profile=v1-copy&start=6) | [새](https://kang1027.com/classicmap/clips/6v-Jotfey68?end=106&profile=v1-copy&start=6) |
| 166 바그너 오페라 <탄호이저> 서곡 · 서곡 도입 (순례자의 합창 주제) | 마리스 얀손스 | 1~118 | 0~266 | 117→266 | [옛](https://kang1027.com/classicmap/clips/AXiXjpq-jzM?end=118&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/AXiXjpq-jzM?end=266&profile=v1-copy&start=0) |
| 166 바그너 오페라 <탄호이저> 서곡 · 서곡 도입 (순례자의 합창 주제) | 클라우디오 아바도 | 2~123 | 0~280 | 121→280 | [옛](https://kang1027.com/classicmap/clips/L1FJDkSG-oA?end=123&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/L1FJDkSG-oA?end=280&profile=v1-copy&start=0) |
| 166 바그너 오페라 <탄호이저> 서곡 · 서곡 도입 (순례자의 합창 주제) | 안드리스 넬손스 | 1~129 | 0~301 | 128→301 | [옛](https://kang1027.com/classicmap/clips/NItNBq_Rw0A?end=129&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/NItNBq_Rw0A?end=301&profile=v1-copy&start=0) |
| 186 C.P.E. 바흐 마니피카트 D장조 · 1곡 “Magnificat anima mea” 도입 | 미하엘 슈나이더 | 2~127 | 2~179 | 125→177 | [옛](https://kang1027.com/classicmap/clips/9gkyyZJRLhQ?end=127&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/9gkyyZJRLhQ?end=179&profile=v1-copy&start=2) |
| 186 C.P.E. 바흐 마니피카트 D장조 · 1곡 “Magnificat anima mea” 도입 | 한스크리스토프 라데만 | 1~122 | 1~171 | 121→170 | [옛](https://kang1027.com/classicmap/clips/T5DXyvE5Q1E?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/T5DXyvE5Q1E?end=171&profile=v1-copy&start=1) |
| 186 C.P.E. 바흐 마니피카트 D장조 · 1곡 “Magnificat anima mea” 도입 | 마이클 알렉산더 윌런스 | 2~132 | 1~186 | 130→185 | [옛](https://kang1027.com/classicmap/clips/UqTnFUUbO-Y?end=132&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/UqTnFUUbO-Y?end=186&profile=v1-copy&start=1) |
| 230 드뷔시 목신의 오후에의 전주곡 · 도입 (플루트 독주 주제) | 베르나르트 하이팅크 | 2~123 | 2~127 | 121→125 | [옛](https://kang1027.com/classicmap/clips/Xa_9hF3L6fQ?end=123&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/Xa_9hF3L6fQ?end=127&profile=v1-copy&start=2) |
| 230 드뷔시 목신의 오후에의 전주곡 · 도입 (플루트 독주 주제) | 클라우디오 아바도 | 4~110 | 2~113 | 106→111 | [옛](https://kang1027.com/classicmap/clips/aCphwVnD_hM?end=110&profile=v1-copy&start=4) | [새](https://kang1027.com/classicmap/clips/aCphwVnD_hM?end=113&profile=v1-copy&start=2) |
| 230 드뷔시 목신의 오후에의 전주곡 · 도입 (플루트 독주 주제) | 샤를 뒤투아 | 1~115 | 1~119 | 114→118 | [옛](https://kang1027.com/classicmap/clips/yHy64Bg_hGs?end=115&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/yHy64Bg_hGs?end=119&profile=v1-copy&start=1) |
| 166 (권장 안 대안) 바그너 오페라 <탄호이저> 서곡 · 서곡 도입 (순례자의 합창 주제) | 마리스 얀손스 | 1~118 | 0~109 | 117→109 | [옛](https://kang1027.com/classicmap/clips/AXiXjpq-jzM?end=118&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/AXiXjpq-jzM?end=109&profile=v1-copy&start=0) |
| 166 (권장 안 대안) 바그너 오페라 <탄호이저> 서곡 · 서곡 도입 (순례자의 합창 주제) | 클라우디오 아바도 | 2~123 | 0~113 | 121→113 | [옛](https://kang1027.com/classicmap/clips/L1FJDkSG-oA?end=123&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/L1FJDkSG-oA?end=113&profile=v1-copy&start=0) |
| 166 (권장 안 대안) 바그너 오페라 <탄호이저> 서곡 · 서곡 도입 (순례자의 합창 주제) | 안드리스 넬손스 | 1~129 | 0~119 | 128→119 | [옛](https://kang1027.com/classicmap/clips/NItNBq_Rw0A?end=129&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/NItNBq_Rw0A?end=119&profile=v1-copy&start=0) |
| 186 (권장 안 대안) C.P.E. 바흐 마니피카트 D장조 · 1곡 “Magnificat anima mea” 도입 | 미하엘 슈나이더 | 2~127 | 2~115 | 125→113 | [옛](https://kang1027.com/classicmap/clips/9gkyyZJRLhQ?end=127&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/9gkyyZJRLhQ?end=115&profile=v1-copy&start=2) |
| 186 (권장 안 대안) C.P.E. 바흐 마니피카트 D장조 · 1곡 “Magnificat anima mea” 도입 | 한스크리스토프 라데만 | 1~122 | 1~109 | 121→108 | [옛](https://kang1027.com/classicmap/clips/T5DXyvE5Q1E?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/T5DXyvE5Q1E?end=109&profile=v1-copy&start=1) |
| 186 (권장 안 대안) C.P.E. 바흐 마니피카트 D장조 · 1곡 “Magnificat anima mea” 도입 | 마이클 알렉산더 윌런스 | 2~132 | 1~119 | 130→118 | [옛](https://kang1027.com/classicmap/clips/UqTnFUUbO-Y?end=132&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/UqTnFUUbO-Y?end=119&profile=v1-copy&start=1) |

새 클립은 클리퍼에 원본을 `sources/` 로 복사해 두고 빌드 토큰으로 요청해 만들었다(yt-dlp 를 다시 부르지 않음).
클립 15개의 오디오 길이는 요청 길이와 0.02초 안이고, 원본 오디오와 파형으로 맞춘 시작 차이는 0.06초 안이다
(AAC 앞 지연 차이로 보인다).

## 등록

1. 이 PR 의 `migrations/202612049101_refix_excerpt_ends_batch1.sql` 이 연주·후보 범위와 구간 끝 문구를 고친다
   (운영 행에 가드가 하나씩만 맞는 것을 읽기 전용 SELECT 로 확인했다)
2. 배포 뒤 `deploy/clip-assets-load-job.yaml` 에 `RUN=excerpt-ends-2026-12-04`, 번들 `clip-assets-batch1.jsonl` 로
   dry-run(jobs·assets 삽입 15, retired 15) → 적재 → dry-run(0)
   배포와 적재 사이에는 API 가 옛 클립에 새 start/end 를 붙여 낸다. 앱은 길이가 어긋나도 버리지 않지만
   (front `lib/api/comparisons.ts` 는 `endMs > startMs` 만 본다) 들을 곳이 1~3초 밀리므로 rollout 직후 바로 적재한다
3. 새 clip_asset_id 가 생기면 음량 곡선·정렬 지도(세 클립 모두)를 다시 만들어 다음 PR 로 넣는다

## 듣기 노트

들을 곳(atMs)은 원본 영상 기준이고 새 범위가 옛 범위를 모두 품어 범위 밖으로 나가는 것은 없다.
다만 다섯 구간의 구간 안내·추천 비교·연주 노트는 옛 클립이 끊긴 모양(「세 연주 모두 끝에서 가장 크고」,
길이 비교 등)에 기대어 있어 새 클립에서는 틀린다. 새 곡선으로 다시 써서 영어 마이그레이션과 함께 넣는다.

## 2차 16구간

1차와 같은 법으로 남은 16구간(218 포레·234 볼레로 포함)을 잡았다. 이 가운데 **15구간**이
`migrations/202612049102_refix_excerpt_ends_batch2.sql` 과 번들 `clip-assets-batch2.jsonl`(42줄)에 들어 있다.
180 은 귀로 확인한 뒤로 미룬다(아래).

범위는 0.05초 단위다. ms 값은 여전히 정수라(예: 185500) API·앱(1.4.1 의 `lib/api/comparisons.ts` 는 `requireNumber`
와 600초 상한만 본다)은 그대로 받는다. 공개 주소의 `?end=185.5` 처럼 소수 초가 쿼리에 들어가는 것은 이번이 처음이다.
클리퍼(`Number()` → `Math.round(×1000)`)와 적재기(`parse_seconds_as_ms`)는 소수 초를 받는다. 운영 performances 917행은
지금 모두 정수 초다.

| 구간 | 새 끝 | 까닭 | 교차 비용 옛 → 새 |
|---|---|---|---|
| 114 리스트 전주곡 | 관현악이 처음 크게 맺고 잦아든 쉼 | 옛 끝은 첫 절정으로 쌓아 가는 도중이다. 그 절정이 끝나고 세 연주 모두 −32~−36dB 로 1초 넘게 꺼지는 곳(옛 끝 +61~73초) | 0.0944/0.0885/0.0535 → 0.0793/0.0847/0.0472 |
| 115 파리의 미국인 | 처음으로 소리가 거의 멈추는 쉼 | 옛 끝 20초 **앞**에 세 연주 모두 −40~−49dB 로 1초 넘게 멈추는 곳이 있다(「1분쯤 크게 치고 곧 확 줄이는」 그 자리). 옛 끝은 다음 악구 도중이다. 끝을 당겼다 | 0.0582/0.0514/0.0451 → 0.0577/0.0471/0.0354 |
| 163 정화된 밤 | 절정이 가라앉아 여린 대목으로 넘어가는 곳 | 옛 끝은 기준 연주에서는 다음 악구 직전이지만 메타·바렌보임에서는 이미 커지는 도중(−14~−21dB)이다. 세 연주 모두 −27~−30dB 로 내려오는 절정 뒤로 당겼다(12초 앞) | 0.0920/0.0787/0.0926 → 0.0920/0.0766/0.0917 |
| 164 웨스트 사이드 스토리 | 절정의 총주가 끊기고 울림이 사라진 곳 | 옛 끝은 총주가 뚝 끊긴 뒤 이어지는 여린 대목 8초 안이다. 끊긴 뒤 울림이 −40~−45dB 로 사라지고 다음 어택(0.1~0.2초 뒤) 앞에서 끝낸다. 끝을 당겼다 | 0.0854/0.0562/0.0785 → 0.0868/0.0566/0.0793 |
| 182 트리스탄 전주곡 | 처음 크게 일어난 화음이 잦아드는 곳 | 쉼이 없는 곡이다. 옛 끝은 셋 중 둘이 그 화음 한가운데(−6~−9dB)다. 화음이 −13~−17dB 로 잦아드는 곳까지 1~4초 늘렸다. 첼로가 곧 이어 들어와 꺼지는 곳은 아니다 | 0.0573/0.0872/0.0746 → 0.0565/0.0857/0.0741 |
| 213 대지의 노래 1악장 | 여린 대목이 끝나고 관현악이 다시 세게 들어오기 직전 | 쉼이 없다. 옛 끝은 센 대목이 시작되는 곳이다. 그 센 대목이 끝나고 5초쯤 여려졌다가(−23dB) 관현악이 다시 치고 들어오기 직전(옛 끝 +63~72초). 근거가 약한 편이다 | 0.0426/0.0527/0.0528 → 0.0419/0.0512/0.0502 |
| 214 빈 숲 속의 이야기 | 소리가 거의 멈추는 긴 쉼 | 옛 끝 뒤 21~25초에 세 연주 모두 −45~−48dB 로 멈춘다 | 0.0546/0.0375/0.0550 → 0.0563/0.0398/0.0566 |
| 215 아름답고 푸른 도나우 | 첫 왈츠의 센 마무리가 끝나고 여린 대목으로 넘어가는 곳 | 옛 끝은 첫 왈츠 도중이다. 세 연주 모두 20dB 넘게 뚝 내려가는 곳(첫 왈츠 앞부분의 맺음)으로 늘렸다. 뒤에 여린 반주가 바로 이어진다. **시작도 고쳤다** — 세 연주 모두 시작이 호른(4초)이라 그 앞 3~4초의 여린 트레몰로가 빠져 있었다. start_cue 를 「현의 여린 트레몰로 첫 소리(작품 시작)」로 바꿨다 | 0.0587/0.0641/0.0959 → 0.0552/0.0647/0.0900 |
| 218 포레 Pie Jesu | 곡 끝 화음이 잦아든 곳 | 한 곡 전체다. 데이비스 영상은 첫 화음이 이미 울리는 채로 시작해 마지막 화음 도중에 끝나, 영상 처음(0초)부터 끝(259초)까지 담는다. 뒤투아는 1.5초 늘려 화음이 −40dB 아래로 사라지게 했다. 바렌보임은 이미 꺼진 뒤라 그대로 | 0.0732/0.0766/0.0840 → 0.0738/0.0769/0.0843 |
| 234 볼레로 | 클라리넷이 첫 주제를 마치고 바순이 둘째 주제를 시작하기 직전 | 아래 「볼레로」. 끝을 당겼다 | 0.0872/0.0976/0.0879 → 0.0892/0.1003/0.0895 |
| 239 다프니스와 클로에 「동트기」 | 첫 물결이 가라앉는 곳 | 쉼이 없다. 옛 끝 6~10초 뒤 세 연주가 함께 가장 낮아지는 곳(−21~−31dB). 근거가 약하다. 무티는 첫 음이 시작(3초) 0.25초 앞에서 올라 시작을 2.5 로 당겼다 | 0.0500/0.0468/0.0416 → 0.0504/0.0481/0.0416 |
| 240 치간느 | 카덴차가 길게 쉬는 곳 | 옛 끝은 쉼 뒤 다음 악구 5초 안이다. 그 앞의 쉼(−31~−46dB, 1.5~2.5초)으로 당겼다 | 0.0682/0.0632/0.0760 → 0.0680/0.0637/0.0770 |
| 245 전쟁 레퀴엠 | 첫 절정 뒤 합창이 가장 여리게 가라앉은 곳 | 옛 끝은 절정에서 내려오는 도중(−12dB)이다. 내려온 바닥(−24~−35dB)으로 늘렸다. 그 뒤로도 여린 합창이 이어져 꺼지는 곳은 아니다 | 0.0571/0.0645/0.0589 → 0.0553/0.0629/0.0578 |
| 246 청소년을 위한 관현악 입문 | 마지막 총주가 끝나고 변주가 시작하기 전의 쉼 | 옛 끝 셋이 서로 달랐다(하나는 총주 도중, 하나는 이미 변주 6초 안). 총주가 끝난 쉼(−35~−40dB)으로 맞췄다 | 0.0664/0.0929/0.0765 → 0.0560/0.0916/0.0627 |
| 380 방황하는 네덜란드인 | 점점 여려진 뒤 멈추는 쉼 | 둘은 이미 쉼 안에서 끝난다. 한 연주(eQNp)만 다음 어택 0.1~0.25초가 들어가 있어 0.5초 당겼다 | 그대로 |

시작을 당긴 연주(첫 소리가 시작 0.05~1초 앞에서 이미 오르던 것): 163 하나(0.5초), 164 하나(0.5), 215 셋(4·4·3.75),
218 하나(1), 239 하나(0.5), 240 하나(0.5), 245 둘(0.5·1.5), 246 하나(0.5). 노트 원본(notes.jsonl)을 다시 적재할 때는 그 연주의 offsetMs 를
이만큼 늘려야 한다.

### 볼레로(234)

되풀이 때문에 전곡 단위로는 비용이 자리를 못 가리지만, 시작을 고정한 첫 2분 안에서는 세 연주가 같은 순서(플루트 A →
클라리넷 A → 바순 B)라 DTW 가 서로 0.2초 안에서 닫힌다. 바순이 둘째 주제를 시작하는 곳을 네 가지로 맞춰 봤다.

- 작은북 리듬의 자기상관으로 잰 한 마디(2.58~2.66초) × 40마디(41마디째 머리)
- DTW 로 옮긴 자리
- 둘째 주제에 많은 내림음(D♭·E♭·A♭·B♭)의 크로마 비율이 뛰는 곳
- 900~3000Hz 대 60~900Hz 에너지 비가 뛰는 곳

아바도 107.2초, 솔티 110.6초에서 넷이 0.5초 안으로 맞는다. 셋째 연주(zfwc)는 DTW·내림음이 111.9~112.3초,
에너지 비가 113.9초로 갈려 앞쪽의 0.3초 앞(111.6초)에서 끝냈다. 작은북이 쉬지 않아 꺼지는 곳은 없다.
옛 끝은 바순 주제 4마디쯤 안이었다. **끝을 당겨 들을 곳 둘이 범위 밖으로 나간다**(아바도 노트 「절정」 1:54,
추천 비교 「거의 최대」 1:52).

**늘리는 안**: 바순 주제가 끝나고 E♭ 클라리넷이 들어오기 직전(에너지 비가 뛰는 곳 154.9·156.4·162.3초의 0.3초 앞).
150~160초 길이다. 클립을 만들어 두었다(아래 표 끝 세 줄). 마이그레이션·번들은 당기는 안으로 되어 있어,
늘리는 안을 고르면 그 셋으로 바꾼다. 범위 밖으로 나가는 들을 곳은 없다.

### 180(이상한 만다린) — 귀로 확인한 뒤로 미룸

뒤투아(`j7RoUbDhIj4`, 영상 179.6초) 정렬이 옛 끝(98초) 뒤에서 어긋난다. 오자와 기준으로 옮기면 120~150초가 한 점에
뭉개지고(B→C 닫힘 6~30초), 뒤투아 기준으로 옮기면 165초 뒤에서만 닫힌다. 소음이 가라앉는 곳이 뒤투아에는 두 번
(130→150초, 166→176초) 있어 어느 쪽이 다른 둘의 158.5·152.5초와 같은 자리인지 못 가렸다. 끝을 151·179.5초 어느 쪽으로
잡아도 교차 비용이 0.089~0.098 로 옛(0.057~0.067)보다 높다. 이 영상만 다른 판(편집·축약)일 수 있다. 셋 다 클립은
만들어 두었다(아래 표). 귀로 확인해 뒤투아의 끝을 정하거나 연주를 바꾼 뒤 다음 마이그레이션으로 넣는다.

### 원본 형식 불일치 2개(215·239)

215 의 `uZM5scZkm_Y`, 239 의 `OiVOvVao2v4` 는 YouTube 가 다시 인코딩해 화면 크기가 몇 픽셀 바뀐 원본이다
(소리는 옛 클립과 같다 — 파형 상관 1.0, 차이 0ms). source-keep 이 `originals/` 에 넣어 두었고(OiVO 는 720x732 라
운영 형식 조건으로는 480p 로 떨어져 136+140 을 따로 받음) 클립은 그 보관본으로 잘랐다. 새 클립의 화면 크기만 옛 것과 몇 픽셀 다르다.

### 범위 밖 들을 곳

셋이다. 164 데이비스(PG09) 노트 「가장 여린 곳」 2:04(끊긴 뒤 여린 대목), 234 위 둘. 노트를 다시 쓸 때 고친다.

### 앱 끝 페이드와 겹치는 곳

앱은 이어 듣기(자동 재생·전체 화면·미니 플레이어)에서 클립 끝 2초를 줄인다(front `lib/player/end-fade.ts`, 남은 비율 제곱).
끊긴 직후에서 끝나는 구간(1차 105, 2차 164·246)과 쉼 없이 끝나는 구간(182·213·234)은 마지막 소리가 그 2초 안에 들어
조금 줄어 들린다. 끝이 맺는 자리로 바뀐 클립은 페이드를 짧게 하거나 빼는 것을 front 에서 따로 정할 일이다.

### 전후 비교(2차)

| 구간 | 연주자 | 옛 범위(초) | 새 범위(초) | 길이 옛→새 | 옛 클립 | 새 클립 |
|---|---|---|---|---|---|---|
| 114 리스트 교향시 <전주곡> · 도입 | 리카르도 무티 | 0~124 | 0~185.5 | 124→185.5 | [옛](https://kang1027.com/classicmap/clips/AQOWJruw81A?end=124&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/AQOWJruw81A?end=185.5&profile=v1-copy&start=0) |
| 114 리스트 교향시 <전주곡> · 도입 | 헤르베르트 폰 카라얀 | 8~129 | 8~202 | 121→194 | [옛](https://kang1027.com/classicmap/clips/BEe-lgzUv1g?end=129&profile=v1-copy&start=8) | [새](https://kang1027.com/classicmap/clips/BEe-lgzUv1g?end=202&profile=v1-copy&start=8) |
| 114 리스트 교향시 <전주곡> · 도입 | 쿠르트 마주어 | 1~114 | 1~179 | 113→178 | [옛](https://kang1027.com/classicmap/clips/SLFi3k3KGIc?end=114&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/SLFi3k3KGIc?end=179&profile=v1-copy&start=1) |
| 115 거슈윈 파리의 미국인 · 도입 (산책 주제) | 레너드 번스타인 | 0~91 | 0~69 | 91→69 | [옛](https://kang1027.com/classicmap/clips/SxX0MxGCzKQ?end=91&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/SxX0MxGCzKQ?end=69&profile=v1-copy&start=0) |
| 115 거슈윈 파리의 미국인 · 도입 (산책 주제) | 리카르도 샤이 | 8~97 | 8~76.5 | 89→68.5 | [옛](https://kang1027.com/classicmap/clips/YuS3Vwsl4fo?end=97&profile=v1-copy&start=8) | [새](https://kang1027.com/classicmap/clips/YuS3Vwsl4fo?end=76.5&profile=v1-copy&start=8) |
| 115 거슈윈 파리의 미국인 · 도입 (산책 주제) | 주빈 메타 | 1~89 | 1~69 | 88→68 | [옛](https://kang1027.com/classicmap/clips/xQ8wULjf3x0?end=89&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/xQ8wULjf3x0?end=69&profile=v1-copy&start=1) |
| 163 쇤베르크 정화된 밤 · 도입 (두 사람이 걷는 달밤) | 다니엘 바렌보임 | 2~123 | 2~111 | 121→109 | [옛](https://kang1027.com/classicmap/clips/5Bgv0Iye6-s?end=123&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/5Bgv0Iye6-s?end=111&profile=v1-copy&start=2) |
| 163 쇤베르크 정화된 밤 · 도입 (두 사람이 걷는 달밤) | 헤르베르트 폰 카라얀 | 1~130 | 0.5~119 | 129→118.5 | [옛](https://kang1027.com/classicmap/clips/6qKOrTNx6ek?end=130&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/6qKOrTNx6ek?end=119&profile=v1-copy&start=0.5) |
| 163 쇤베르크 정화된 밤 · 도입 (두 사람이 걷는 달밤) | 주빈 메타 | 1~155 | 1~143 | 154→142 | [옛](https://kang1027.com/classicmap/clips/8RsX5Wv6rVI?end=155&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/8RsX5Wv6rVI?end=143&profile=v1-copy&start=1) |
| 164 번스타인 <웨스트 사이드 스토리> 중 "심포닉 댄스" · Prologue 도입 (손가락 튕김과 3온음 동기) | 칼 데이비스 | 4~134 | 3.5~126.9 | 130→123.4 | [옛](https://kang1027.com/classicmap/clips/IgXVHd-d45E?end=134&profile=v1-copy&start=4) | [새](https://kang1027.com/classicmap/clips/IgXVHd-d45E?end=126.9&profile=v1-copy&start=3.5) |
| 164 번스타인 <웨스트 사이드 스토리> 중 "심포닉 댄스" · Prologue 도입 (손가락 튕김과 3온음 동기) | 레너드 번스타인 | 0~129 | 0~121.95 | 129→121.95 | [옛](https://kang1027.com/classicmap/clips/PG09Sv94tZU?end=129&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/PG09Sv94tZU?end=121.95&profile=v1-copy&start=0) |
| 164 번스타인 <웨스트 사이드 스토리> 중 "심포닉 댄스" · Prologue 도입 (손가락 튕김과 3온음 동기) | 마이클 틸슨 토머스 | 1~122 | 1~115.1 | 121→114.1 | [옛](https://kang1027.com/classicmap/clips/cyBcpCrOuQg?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/cyBcpCrOuQg?end=115.1&profile=v1-copy&start=1) |
| 180 (미룸) 버르토크 발레 <이상한 만다린> · 도입 (대도시의 소음) | 오자와 세이지 | 2~106 | 2~158.5 | 104→156.5 | [옛](https://kang1027.com/classicmap/clips/MY0vhhR7wCg?end=106&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/MY0vhhR7wCg?end=158.5&profile=v1-copy&start=2) |
| 180 (미룸) 버르토크 발레 <이상한 만다린> · 도입 (대도시의 소음) | 샤를 뒤투아 | 1~98 | 0.5~179.5 | 97→179 | [옛](https://kang1027.com/classicmap/clips/j7RoUbDhIj4?end=98&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/j7RoUbDhIj4?end=179.5&profile=v1-copy&start=0.5) |
| 180 (미룸) 버르토크 발레 <이상한 만다린> · 도입 (대도시의 소음) | 게오르그 솔티 | 1~122 | 1~152.5 | 121→151.5 | [옛](https://kang1027.com/classicmap/clips/yrWvTD_aDhg?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/yrWvTD_aDhg?end=152.5&profile=v1-copy&start=1) |
| 182 바그너 오페라 <트리스탄과 이졸데> · 1막 전주곡 도입 (트리스탄 화음) | 마리스 얀손스 | 0~97 | 0~98 | 97→98 | [옛](https://kang1027.com/classicmap/clips/fnku4qbHJog?end=97&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/fnku4qbHJog?end=98&profile=v1-copy&start=0) |
| 182 바그너 오페라 <트리스탄과 이졸데> · 1막 전주곡 도입 (트리스탄 화음) | 헤르베르트 폰 카라얀 | 1~122 | 1~125 | 121→124 | [옛](https://kang1027.com/classicmap/clips/iTKTV0c7Cno?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/iTKTV0c7Cno?end=125&profile=v1-copy&start=1) |
| 182 바그너 오페라 <트리스탄과 이졸데> · 1막 전주곡 도입 (트리스탄 화음) | 게오르그 솔티 | 0~126 | 0~130 | 126→130 | [옛](https://kang1027.com/classicmap/clips/mf9upCNqyMQ?end=126&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/mf9upCNqyMQ?end=130&profile=v1-copy&start=0) |
| 213 말러 대지의 노래 · 1악장 “Das Trinklied vom Jammer der Erde” 도입 | 헤르베르트 폰 카라얀 | 4~125 | 4~196.5 | 121→192.5 | [옛](https://kang1027.com/classicmap/clips/HcXodVXXreE?end=125&profile=v1-copy&start=4) | [새](https://kang1027.com/classicmap/clips/HcXodVXXreE?end=196.5&profile=v1-copy&start=4) |
| 213 말러 대지의 노래 · 1악장 “Das Trinklied vom Jammer der Erde” 도입 | 게오르그 솔티 | 1~119 | 1~188.25 | 118→187.25 | [옛](https://kang1027.com/classicmap/clips/HoZ2uPNyUHw?end=119&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/HoZ2uPNyUHw?end=188.25&profile=v1-copy&start=1) |
| 213 말러 대지의 노래 · 1악장 “Das Trinklied vom Jammer der Erde” 도입 | 레너드 번스타인 | 7~121 | 7~184.5 | 114→177.5 | [옛](https://kang1027.com/classicmap/clips/q5APtY9c_lM?end=121&profile=v1-copy&start=7) | [새](https://kang1027.com/classicmap/clips/q5APtY9c_lM?end=184.5&profile=v1-copy&start=7) |
| 214 요한 슈트라우스 2세 왈츠 <빈 숲 속의 이야기> · 서주와 첫 왈츠 머리 | 로린 마젤 | 0~121 | 0~145.5 | 121→145.5 | [옛](https://kang1027.com/classicmap/clips/BBy8gWDE2nQ?end=121&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/BBy8gWDE2nQ?end=145.5&profile=v1-copy&start=0) |
| 214 요한 슈트라우스 2세 왈츠 <빈 숲 속의 이야기> · 서주와 첫 왈츠 머리 | 헤르베르트 폰 카라얀 | 5~111 | 5~134.5 | 106→129.5 | [옛](https://kang1027.com/classicmap/clips/Yg_5gR9YZT8?end=111&profile=v1-copy&start=5) | [새](https://kang1027.com/classicmap/clips/Yg_5gR9YZT8?end=134.5&profile=v1-copy&start=5) |
| 214 요한 슈트라우스 2세 왈츠 <빈 숲 속의 이야기> · 서주와 첫 왈츠 머리 | 리카르도 무티 | 0~121 | 0~146 | 121→146 | [옛](https://kang1027.com/classicmap/clips/iZX7RyQ9GNY?end=121&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/iZX7RyQ9GNY?end=146&profile=v1-copy&start=0) |
| 215 요한 슈트라우스 2세 왈츠 <아름답고 푸른 도나우> · 서주와 첫 왈츠 머리 | 로린 마젤 | 4~120 | 0~140.55 | 116→140.55 | [옛](https://kang1027.com/classicmap/clips/GCpSbBZ_dyI?end=120&profile=v1-copy&start=4) | [새](https://kang1027.com/classicmap/clips/GCpSbBZ_dyI?end=140.55&profile=v1-copy&start=0) |
| 215 요한 슈트라우스 2세 왈츠 <아름답고 푸른 도나우> · 서주와 첫 왈츠 머리 | 헤르베르트 폰 카라얀 | 4~113 | 0~134.05 | 109→134.05 | [옛](https://kang1027.com/classicmap/clips/iyG2iBRDSVI?end=113&profile=v1-copy&start=4) | [새](https://kang1027.com/classicmap/clips/iyG2iBRDSVI?end=134.05&profile=v1-copy&start=0) |
| 215 요한 슈트라우스 2세 왈츠 <아름답고 푸른 도나우> · 서주와 첫 왈츠 머리 | 레너드 번스타인 | 4~125 | 0.25~146.95 | 121→146.7 | [옛](https://kang1027.com/classicmap/clips/uZM5scZkm_Y?end=125&profile=v1-copy&start=4) | [새](https://kang1027.com/classicmap/clips/uZM5scZkm_Y?end=146.95&profile=v1-copy&start=0.25) |
| 218 포레 레퀴엠 · 4곡 “Pie Jesu” | 콜린 데이비스 | 1~258 | 0~259 | 257→259 | [옛](https://kang1027.com/classicmap/clips/bju1nDX9_rc?end=258&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/bju1nDX9_rc?end=259&profile=v1-copy&start=0) |
| 218 포레 레퀴엠 · 4곡 “Pie Jesu” | 샤를 뒤투아 | 0~220 | 0~221.5 | 220→221.5 | [옛](https://kang1027.com/classicmap/clips/ygsksBdffJI?end=220&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/ygsksBdffJI?end=221.5&profile=v1-copy&start=0) |
| 234 라벨 볼레로 · 도입 (작은북 오스티나토와 플루트 첫 주제) | 게오르그 솔티 | 0~117 | 0~107 | 117→107 | [옛](https://kang1027.com/classicmap/clips/BV-nm2OIEzM?end=117&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/BV-nm2OIEzM?end=107&profile=v1-copy&start=0) |
| 234 라벨 볼레로 · 도입 (작은북 오스티나토와 플루트 첫 주제) | 클라우디오 아바도 | 6~120 | 6~110.3 | 114→104.3 | [옛](https://kang1027.com/classicmap/clips/pFFigPdKPg4?end=120&profile=v1-copy&start=6) | [새](https://kang1027.com/classicmap/clips/pFFigPdKPg4?end=110.3&profile=v1-copy&start=6) |
| 234 라벨 볼레로 · 도입 (작은북 오스티나토와 플루트 첫 주제) | 헤르베르트 폰 카라얀 | 2~123 | 2~111.6 | 121→109.6 | [옛](https://kang1027.com/classicmap/clips/zfwcuz0W3d4?end=123&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/zfwcuz0W3d4?end=111.6&profile=v1-copy&start=2) |
| 239 라벨 발레 <다프니스와 클로에> 모음곡 2번 · 1곡 “동트기(Lever du jour)” 도입 | 리카르도 무티 | 3~123 | 2.5~133 | 120→130.5 | [옛](https://kang1027.com/classicmap/clips/92TSV_kL_p4?end=123&profile=v1-copy&start=3) | [새](https://kang1027.com/classicmap/clips/92TSV_kL_p4?end=133&profile=v1-copy&start=2.5) |
| 239 라벨 발레 <다프니스와 클로에> 모음곡 2번 · 1곡 “동트기(Lever du jour)” 도입 | 클라우디오 아바도 | 0~88 | 0~94 | 88→94 | [옛](https://kang1027.com/classicmap/clips/Gfujg6ECsz8?end=88&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/Gfujg6ECsz8?end=94&profile=v1-copy&start=0) |
| 239 라벨 발레 <다프니스와 클로에> 모음곡 2번 · 1곡 “동트기(Lever du jour)” 도입 | 샤를 뒤투아 | 24~117 | 24~124.5 | 93→100.5 | [옛](https://kang1027.com/classicmap/clips/OiVOvVao2v4?end=117&profile=v1-copy&start=24) | [새](https://kang1027.com/classicmap/clips/OiVOvVao2v4?end=124.5&profile=v1-copy&start=24) |
| 240 라벨 치간느 · 도입 (무반주 바이올린 카덴차) | 정경화 | 0~121 | 0~116 | 121→116 | [옛](https://kang1027.com/classicmap/clips/9Ho2xgkmaSc?end=121&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/9Ho2xgkmaSc?end=116&profile=v1-copy&start=0) |
| 240 라벨 치간느 · 도입 (무반주 바이올린 카덴차) | 이츠하크 펄만 | 9~130 | 8.5~125.3 | 121→116.8 | [옛](https://kang1027.com/classicmap/clips/N0S7XTFPFAs?end=130&profile=v1-copy&start=9) | [새](https://kang1027.com/classicmap/clips/N0S7XTFPFAs?end=125.3&profile=v1-copy&start=8.5) |
| 240 라벨 치간느 · 도입 (무반주 바이올린 카덴차) | 살바토레 아카르도 | 1~129 | 1~125 | 128→124 | [옛](https://kang1027.com/classicmap/clips/fO7UkB6btLo?end=129&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/fO7UkB6btLo?end=125&profile=v1-copy&start=1) |
| 245 브리튼 전쟁 레퀴엠 · 1곡 “Requiem aeternam” 도입 | 마리스 얀손스 | 1~122 | 0.5~140.6 | 121→140.1 | [옛](https://kang1027.com/classicmap/clips/4eS8SQzuO0s?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/4eS8SQzuO0s?end=140.6&profile=v1-copy&start=0.5) |
| 245 브리튼 전쟁 레퀴엠 · 1곡 “Requiem aeternam” 도입 | 사이먼 래틀 | 2~145 | 2~167.8 | 143→165.8 | [옛](https://kang1027.com/classicmap/clips/jpOnq_Egjp8?end=145&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/jpOnq_Egjp8?end=167.8&profile=v1-copy&start=2) |
| 245 브리튼 전쟁 레퀴엠 · 1곡 “Requiem aeternam” 도입 | 잔안드레아 노세다 | 3~159 | 1.5~185.3 | 156→183.8 | [옛](https://kang1027.com/classicmap/clips/oW9RnGEfs7w?end=159&profile=v1-copy&start=3) | [새](https://kang1027.com/classicmap/clips/oW9RnGEfs7w?end=185.3&profile=v1-copy&start=1.5) |
| 246 브리튼 청소년을 위한 관현악 입문 · 퍼셀 주제 전 관현악 총주 제시 | 앙드레 프레빈 | 0~121 | 0~127.6 | 121→127.6 | [옛](https://kang1027.com/classicmap/clips/CBdltQz5eQM?end=121&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/CBdltQz5eQM?end=127.6&profile=v1-copy&start=0) |
| 246 브리튼 청소년을 위한 관현악 입문 · 퍼셀 주제 전 관현악 총주 제시 | 레너드 슬래트킨 | 1~121 | 0.5~115.75 | 120→115.25 | [옛](https://kang1027.com/classicmap/clips/QcfXhTN3mg4?end=121&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/QcfXhTN3mg4?end=115.75&profile=v1-copy&start=0.5) |
| 246 브리튼 청소년을 위한 관현악 입문 · 퍼셀 주제 전 관현악 총주 제시 | 유진 오르만디 | 1~122 | 1~142.5 | 121→141.5 | [옛](https://kang1027.com/classicmap/clips/eLvdpwvI0sU?end=122&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/eLvdpwvI0sU?end=142.5&profile=v1-copy&start=1) |
| 380 바그너 오페라 <방황하는 네덜란드인> · 서곡 도입 (폭풍과 네덜란드인 동기) | 안드리스 넬손스 | 1~92 | 1~91.5 | 91→90.5 | [옛](https://kang1027.com/classicmap/clips/eQNpcTSWKio?end=92&profile=v1-copy&start=1) | [새](https://kang1027.com/classicmap/clips/eQNpcTSWKio?end=91.5&profile=v1-copy&start=1) |
| 234 (늘리는 안) 라벨 볼레로 · 도입 (작은북 오스티나토와 플루트 첫 주제) | 게오르그 솔티 | 0~117 | 0~154.9 | 117→154.9 | [옛](https://kang1027.com/classicmap/clips/BV-nm2OIEzM?end=117&profile=v1-copy&start=0) | [새](https://kang1027.com/classicmap/clips/BV-nm2OIEzM?end=154.9&profile=v1-copy&start=0) |
| 234 (늘리는 안) 라벨 볼레로 · 도입 (작은북 오스티나토와 플루트 첫 주제) | 클라우디오 아바도 | 6~120 | 6~156.4 | 114→150.4 | [옛](https://kang1027.com/classicmap/clips/pFFigPdKPg4?end=120&profile=v1-copy&start=6) | [새](https://kang1027.com/classicmap/clips/pFFigPdKPg4?end=156.4&profile=v1-copy&start=6) |
| 234 (늘리는 안) 라벨 볼레로 · 도입 (작은북 오스티나토와 플루트 첫 주제) | 헤르베르트 폰 카라얀 | 2~123 | 2~162.3 | 121→160.3 | [옛](https://kang1027.com/classicmap/clips/zfwcuz0W3d4?end=123&profile=v1-copy&start=2) | [새](https://kang1027.com/classicmap/clips/zfwcuz0W3d4?end=162.3&profile=v1-copy&start=2) |

클립은 클리퍼가 `originals/` 의 원본으로 잘랐다(yt-dlp 를 부르지 않음). 오디오 길이는 요청 길이와 0.02초 안,
원본과 파형으로 맞춘 시작 차이는 0.055초 안이다. 공개 주소 넷을 골라 206 을 확인했다.
마이그레이션은 로컬 MySQL 8.0 에 이 15구간 행을 덤프해 두 번 적용해 봤다(같은 결과, 연주·후보 범위 일치).

등록 순서는 1차와 같다: 배포(202612049102) → `clip-assets-batch2.jsonl` dry-run(삽입 42, retired 42) → 적재 → dry-run(0).
