#!/usr/bin/env python3
"""part-bounds.json(맥에서 잰 변주 경계)으로 segments.jsonl 을 만든다.

경계는 프레빈 원본에서 MusicBrainz 트랙 시간(같은 녹음 EMI·LSO 판)으로 잡고, 다른 두 원본은
작품 전체 chroma DTW 로 옮긴 뒤 ±2.5초 안 음량 골(-26dB 아래)이 있으면 그 골로 맞췄다.
"""

import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
PARTS = [
    38500,
    38509,
    38506,
    38507,
    38503,
    38502,
    38499,
    38505,
    38501,
    38495,
    38508,
    38497,
    38496,
    38504,
    38498,
]
SOURCES = {"CBdltQz5eQM": 638, "QcfXhTN3mg4": 641, "eLvdpwvI0sU": 643}
# 마지막 소리(-50dB 위 마지막 0.1초 칸) +1.25초를 버린 정수 초. 파일 길이보다 짧다.
WORK_END_MS = {"CBdltQz5eQM": 1030000, "QcfXhTN3mg4": 988000, "eLvdpwvI0sU": 1070000}
# 띠(운영 연주 726·729·731)는 주제 안이다.
BANDS = {"CBdltQz5eQM": (0, 127600), "QcfXhTN3mg4": (500, 115750), "eLvdpwvI0sU": (1000, 142500)}


def main() -> None:
    bounds = json.loads((HERE / "part-bounds.json").read_text(encoding="utf-8"))
    rows = []
    for video_id, source_id in SOURCES.items():
        b = bounds[video_id]
        starts = [round(s * 1000) for s in b["starts"]]
        work_end = WORK_END_MS[video_id]
        assert len(starts) == len(PARTS)
        assert starts == sorted(starts) and starts[0] == 0
        assert starts[1] >= BANDS[video_id][1], "띠가 주제 밖으로 나감"
        rows.append(
            {
                "performanceSourceId": source_id,
                "videoId": video_id,
                "pieceId": 356,
                "startMs": 0,
                "endMs": work_end,
                "startMethod": "onset",
                "endMethod": "onset",
                "confidence": "high",
                "evidence": [
                    {"kind": "rule", "note": "WORK 는 주제 첫 음부터 푸가 끝 화음까지"},
                    {"kind": "onset", "atMs": round(b["first"] * 1000), "note": "첫 소리"},
                    {
                        "kind": "onset",
                        "atMs": round(b["last"] * 1000),
                        "note": "마지막 화음 울림 끝(-50dB), 뒤는 무음",
                    },
                ],
            }
        )
        for k, part_id in enumerate(PARTS):
            start = starts[k]
            end = starts[k + 1] if k + 1 < len(PARTS) else work_end
            how = b["how"][k]
            end_how = b["how"][k + 1] if k + 1 < len(PARTS) else "end"
            evidence = [
                {
                    "kind": "rule",
                    "note": (
                        "변주 경계는 다음 변주 시작과 같음(detect). "
                        "프레빈 MusicBrainz 트랙 시간을 DTW 로 옮기고 음량 골로 맞춤"
                    ),
                }
            ]
            if how.startswith("dip") or end_how.startswith("dip"):
                evidence.append({"kind": "detect", "note": f"시작 {how}, 끝 {end_how}"})
            rows.append(
                {
                    "performanceSourceId": source_id,
                    "videoId": video_id,
                    "pieceId": 356,
                    "piecePartId": part_id,
                    "startMs": start,
                    "endMs": end,
                    "startMethod": "onset" if k == 0 else "detect",
                    "endMethod": "onset" if k + 1 == len(PARTS) else "detect",
                    "attaccaIn": False,
                    "confidence": "high" if k == 0 else "medium",
                    "evidence": evidence,
                }
            )
    out = HERE / "segments.jsonl"
    out.write_text(
        "".join(json.dumps(r, ensure_ascii=False) + "\n" for r in rows), encoding="utf-8"
    )
    print(len(rows))


if __name__ == "__main__":
    main()
