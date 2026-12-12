"""단악장 원본의 WORK 줄(segments.jsonl)을 만든다.

띠(손으로 자른 음악 시작·끝)를 기준으로 둔다. 소리 감지(work_bounds.py)가 띠 바로 앞(3초 안)에서
시작을 찾거나 띠 뒤(30초 안)에서 끝을 찾으면 그만큼 넓힌다. WORK 는 늘 띠를 덮는다(적재기 규칙).

    python3 -I make_segments.py bounds.jsonl bands.tsv batch-sources.tsv segments.jsonl

bands.tsv: piece_id, sector_id, source_id, video_id, source_duration_ms, start_ms, end_ms, clip_path
batch-sources.tsv: piece_id, source_id, video_id, source_duration_ms
"""

import collections
import json
import sys
from typing import Any

PRE_MS = 3000
POST_MS = 30000
POST_MEDIUM_MS = 10000


def read_rows(path: str) -> list[list[str]]:
    with open(path, encoding="utf-8") as handle:
        return [line.rstrip("\n").split("\t") for line in handle if line.strip()]


def main() -> None:
    bounds_path, bands_path, sources_path, out_path = sys.argv[1:5]
    with open(bounds_path, encoding="utf-8") as handle:
        detected = {
            row["file"][:-4]: row for row in (json.loads(line) for line in handle if line.strip())
        }
    band: dict[str, list[int]] = collections.defaultdict(lambda: [10**12, 0])
    for row in read_rows(bands_path):
        band[row[3]][0] = min(band[row[3]][0], int(row[5]))
        band[row[3]][1] = max(band[row[3]][1], int(row[6]))
    records: list[dict[str, Any]] = []
    for piece_id, source_id, video_id, _duration in read_rows(sources_path):
        band_start, band_end = band[video_id]
        found = detected[video_id]
        evidence: list[dict[str, Any]] = [
            {
                "kind": "rule",
                "note": "단악장: WORK 는 작품 첫 음부터 끝 울림까지. "
                "띠(손으로 자른 시작·끝)를 기준으로 소리 감지로 넓힘",
            },
            {"kind": "band", "startMs": band_start, "endMs": band_end},
        ]
        start, start_method, confidence = band_start, "manual", "high"
        if found["startMs"] is not None and band_start - PRE_MS <= found["startMs"] < band_start:
            start, start_method = found["startMs"] // 100 * 100, "detect"
        if found["startMs"] is not None and found["startMs"] < band_start - PRE_MS:
            confidence = "medium"
            evidence.append(
                {
                    "kind": "detect",
                    "atMs": found["startMs"],
                    "note": "띠보다 3초 넘게 앞에서 소리남(말·조율일 수 있어 안 넓힘)",
                }
            )
        end, end_method = band_end, "manual"
        if found["endMs"] is not None and band_end < found["endMs"] <= band_end + POST_MS:
            end = min(found["durMs"], (found["endMs"] + 99) // 100 * 100)
            end_method = "detect"
            if found["endMs"] - band_end > POST_MEDIUM_MS:
                confidence = "medium"
                evidence.append(
                    {
                        "kind": "detect",
                        "atMs": found["endMs"],
                        "note": "띠 끝 뒤 10초 넘게 음악(띠가 일찍 끊겼거나 뒤 음악)",
                    }
                )
        if found["endMs"] is not None and found["endMs"] > band_end + POST_MS:
            confidence = "medium"
            evidence.append(
                {
                    "kind": "detect",
                    "atMs": found["endMs"],
                    "note": "띠 끝 뒤 30초 넘게 소리(넓히지 않음)",
                }
            )
        evidence.append(
            {
                "kind": "detect",
                "startMs": found["startMs"],
                "endMs": found["endMs"],
                "note": "work_bounds.py: 상대 -38dB 위·평탄도 0.25 아래가 3초 넘게",
            }
        )
        records.append(
            {
                "performanceSourceId": int(source_id),
                "videoId": video_id,
                "pieceId": int(piece_id),
                "startMs": start,
                "endMs": end,
                "startMethod": start_method,
                "endMethod": end_method,
                "confidence": confidence,
                "evidence": evidence,
            }
        )
    with open(out_path, "w", encoding="utf-8") as handle:
        for record in records:
            handle.write(json.dumps(record, ensure_ascii=False) + "\n")
    print(len(records), collections.Counter(record["confidence"] for record in records))


if __name__ == "__main__":
    main()
