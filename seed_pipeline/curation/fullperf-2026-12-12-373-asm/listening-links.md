# 사람이 들어 볼 곳 (아이브스 「뉴잉글랜드의 세 장소」 이어 붙인 원본)

네 곳이에요. 위에서부터 중요한 순서예요. 이은 파일은 공개 전이라 맥미니 파일 경로와 시각으로 적었어요.
같은 자리를 YouTube 트랙 링크로도 적었어요. 들은 뒤 맞으면 ✓, 아니면 무엇이 들리는지 적어 주세요.

이은 파일(맥미니, 운영 클리퍼 캐시에도 같은 파일을 둠):
- 틸슨 토머스 `/Volumes/kang1028/gonghunt-garage/clipper-cache/originals/__a3f4d514b-4efd52176fa3.mp4`
- 슬래트킨 `/Volumes/kang1028/gonghunt-garage/clipper-cache/originals/__a06ecf99c-4efd52176fa3.mp4`
- 마주어(싣지 않음) `/Volumes/kang1028/classicmap-fullmedia/b3/373/originals/__a4909cae9-4efd52176fa3.mp4`

## 1. 마주어 세 트랙이 같은 녹음인지 (싣기 전 확인)

- 소리 점검에서 트랙끼리 센 쪽 음량 차이가 10.8 LU 로 문턱(10 LU)을 조금 넘어 확신도가 MEDIUM 이 됐어요.
  그래서 이번 PR 에는 싣지 않고, 마주어는 지금처럼 1곡 하이라이트만 남겨요.
- 같은 모양이 다른 두 연주에도 있어요. 1곡(아주 여린 곡)이 2·3곡보다 틸슨 토머스 5.1 LU, 슬래트킨 8.0 LU 낮아요.
  마주어는 1곡이 −26.0, 2곡 −15.2, 3곡 −15.8 LUFS 예요. 곡 성격 탓으로 보이지만 사람이 확인해야 해요.
- 들을 곳: 이은 파일 8분 15.5초(2곡 시작), 14분 29.1초(3곡 시작) 앞뒤. 세 트랙의 홀 울림·악단 소리가 같은지.
  [1곡](https://www.youtube.com/watch?v=ri8weqSllms), [2곡](https://www.youtube.com/watch?v=kM1U-Xn-oAo), [3곡](https://www.youtube.com/watch?v=-MajTpRc_LY)
- 같으면: `assembled-sources.jsonl` 에 마주어 줄을 `humanReviewed: true` 로 더하는 후속 PR 을 내요(파일은 맥미니에 있음).

## 2. 트랙 이음매에 틱·끊김이 없는지

- 틸슨 토머스: 8분 36초(2곡 시작), 14분 35초(3곡 시작) 앞뒤 5초씩.
- 슬래트킨: 8분 44초(2곡 시작), 14분 29.0초(3곡 시작) 앞뒤 5초씩.
- 맞으면: 앨범 그대로 이어져요. 딸깍 소리나 소리가 잠깐 끊기는 곳이 없어요.

## 3. 1곡 전곡 지도의 무효 구간

- 슬래트킨 기준 5분 31초~5분 41초에서 이정표(센 소리 시작)가 2초 어긋나 지도를 쓰지 않아요. 그 10초는 화면이 악장 안 비율로 맞춰요.
- 큰 대목이 쌓이는 자리예요. [슬래트킨 1곡 5분 25초부터](https://www.youtube.com/watch?v=MeeJoeN3y9c&t=325s),
  [틸슨 토머스 1곡 5분 20초부터](https://www.youtube.com/watch?v=AhbutHpwEh8&t=320s).

## 4. 3곡(하우서토닉강) 지도

- 점검용 국소 크로마 대조에서 틸슨 토머스 쪽 자리가 지도와 고르게 0.5~1.5초 어긋났어요(2초 문턱 안이라 무효는 아님). 비용은 0.072 로 문턱 안이에요.
- 1:1 전곡에서 연주를 바꿀 때 1초쯤 어긋나게 떨어질 수 있어요.
  [틸슨 토머스 3곡](https://www.youtube.com/watch?v=6XBGJicKB98), [슬래트킨 3곡](https://www.youtube.com/watch?v=DCiekckA9c4).
