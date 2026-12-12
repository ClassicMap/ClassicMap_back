# 사람이 들어 볼 곳 (쇼스타코비치 피아노 협주곡 2번 이어 붙인 원본)

세 곳이에요. 위에서부터 중요한 순서예요. 이은 파일은 공개 전이라 맥미니 파일 경로와 시각으로 적었어요.
같은 자리를 YouTube 트랙 링크로도 적었어요. 들은 뒤 맞으면 ✓, 아니면 무엇이 들리는지 적어 주세요.

이은 파일(맥미니):
- 레온스카야 `/Volumes/kang1028/gonghunt-garage/clipper-cache/originals/__a6f7e4173-4efd52176fa3.mp4`(운영 클리퍼 캐시에도 같은 파일을 둠)
- 멜니코프(싣지 않음) `/Volumes/kang1028/classicmap-fullmedia/p458/originals-hold/__af4c088fe-4efd52176fa3.mp4`

## 1. 멜니코프 2악장이 같은 녹음인지 (싣기 전 확인)

- 세 트랙 모두 같은 Topic 채널(Alexander Melnikov - Topic)·같은 앨범(「Dmitri Shostakovich: Piano Concertos」, 2012)이라 판정은 HIGH 였어요.
- 소리 점검에서 트랙끼리 센 쪽 음량 차이가 17.0 LU 로 문턱(10 LU)을 크게 넘어 MEDIUM 이 됐어요. 그래서 싣지 않고 하이라이트로 남겨요.
  - 1악장 −15.3, 2악장 −31.9, 3악장 −17.3 LUFS 예요. 2악장만 16 LU 가까이 낮아요.
  - 레온스카야는 같은 자리에서 −17.0 · −21.1 · −18.2 로 4 LU 차이예요. 2악장이 여린 곡이라는 것만으로는 설명이 안 될 만큼 커요.
- 들을 곳: 이은 파일 7분 10.7초(2악장 시작), 14분 53.2초(3악장 시작) 앞뒤. 2악장만 소리가 멀거나 홀 울림이 다른지.
  [1악장](https://www.youtube.com/watch?v=YB7aEt793ow), [2악장](https://www.youtube.com/watch?v=GO7hN5R1td4), [3악장](https://www.youtube.com/watch?v=kpOIlCO9nA4)
- 같은 녹음이면: `assembled-sources.jsonl` 에 멜니코프 줄을 `humanReviewed: true` 로 더하는 후속 PR 을 내요(파일은 맥미니에 있음).
  2악장 음량만 다르게 올린 업로드라면 이어 붙인 파일에서 악장이 넘어갈 때 소리가 갑자기 작아져요. 그때는 싣지 않는 편이 나아요.

## 2. 레온스카야 트랙 이음매에 틱·끊김이 없는지

- 7분 32.8초(2악장 시작), 14분 31.9초(3악장 시작) 앞뒤 5초씩.
- 맞으면: 앨범 그대로 이어져요. 딸깍 소리나 소리가 잠깐 끊기는 곳이 없어요.
  [2악장](https://www.youtube.com/watch?v=bJaJVywUXs4), [3악장](https://www.youtube.com/watch?v=7ElJA8C9MP0)

## 3. 레온스카야 3악장이 1·2악장과 같은 연주인지

- 3악장 트랙(`7ElJA8C9MP0`)은 이번에 새로 찾았어요. 같은 Topic 채널·같은 앨범(「Shostakovich: Piano Concertos Nos. 1 & 2, Piano Sonata No. 2」)이에요.
- 트랙 제목은 「Piano Concerto No. 2 in F Major, Op. 102: III. Allegro」예요. 앨범에 협주곡 1번도 들어 있어서, 2번 3악장이 맞는지 들어 봐요.
- 들을 곳: 이은 파일 14분 31.9초부터 30초.
