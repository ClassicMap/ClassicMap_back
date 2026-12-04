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
4. 연주마다 0.25초 음량으로 끝 둘레를 다시 보고, 소리가 꺼진 뒤·다음 어택 앞의 정수 초를 끝으로 둔다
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
