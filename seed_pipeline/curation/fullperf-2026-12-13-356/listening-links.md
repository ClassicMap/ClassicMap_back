# 들어 볼 곳 (fullperf-2026-12-13-356)

소리는 듣지 않고 넣었어요(12/11 결정: 전곡 모드 시범은 청취 없이 먼저 넣음). 틀리면 `part-bounds.json` 을 고치고 `make_segments.py` 를 다시 돌려 후속 PR 로 바꿔요.

1. 해설 없는 판인지: 세 원본 모두 작품 전체 chroma DTW 기울기가 0.89~1.16 으로 이어지고 거리도 낮아 말소리 구간이 없다고 봤어요. 오르만디 처음 1분만 들어 보면 돼요.
   - https://www.youtube.com/watch?v=eLvdpwvI0sU&t=0s
2. 변주 B→C(오보에→클라리넷): 셋 다 여린 대목이라 음량 골이 약해요. 프레빈은 트랙 시간 223.4초로 잡았어요.
   - https://www.youtube.com/watch?v=CBdltQz5eQM&t=218s
3. 변주 D→E(바순→바이올린): 프레빈 316초, 슬래트킨 298초, 오르만디 326초는 골 없이 DTW 로 옮긴 자리예요.
   - https://www.youtube.com/watch?v=CBdltQz5eQM&t=305s
4. 변주 K→L(트럼펫→트롬본): 프레빈 682초(트롬본 들어오는 소리), 트랙 시간은 684.5초예요.
   - https://www.youtube.com/watch?v=CBdltQz5eQM&t=675s
5. 변주 M→푸가: 프레빈 859.5초(징 여운 뒤 피콜로 첫 소리). 세 원본 모두 그보다 7초쯤 앞(851.9초)에 깊은 골이 있어 헷갈리기 쉬운 곳이에요.
   - https://www.youtube.com/watch?v=CBdltQz5eQM&t=848s
6. 오르만디 변주 E: 전곡 지도 비용이 0.15 로 다른 변주(0.02~0.09)보다 높아요.
   - https://www.youtube.com/watch?v=eLvdpwvI0sU&t=326s
