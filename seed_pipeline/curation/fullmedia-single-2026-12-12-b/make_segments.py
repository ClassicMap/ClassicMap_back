"""단악장 원본의 WORK 줄(segments.jsonl)을 만든다. -a 규칙에 「연주끼리 길이 대조」를 더했다.

1. 소리 감지(work_bounds.py) 범위와 띠를 합친 넓은 후보를 만든다.
2. 넓은 후보 길이가 같은 곡 다른 연주들의 넓은 후보 길이 중앙값의 1.15배 이하면 그대로 쓴다
   (띠가 곡 끝 전에 끊겼거나 곡 앞에서 늦게 시작한 경우를 바로잡는다).
3. 넘으면 앞뒤에 곡이 아닌 소리(말·앙코르·뒤 음악)가 있다고 보고 -a 규칙으로 둔다:
   띠 바로 앞 3초 안 시작, 띠 뒤 30초 안 끝만 넓힌다.
4. 띠보다 10초 넘게 넓힌 쪽이 있거나 3에서 넓히지 못한 소리가 있으면 medium 이다.
5. 소리 감지는 박수도 음악으로 잡는다. 띠 뒤 조용한 틈 다음 고른 소리 덩어리(박수)나
   정렬에서 다른 연주와 안 맞는 앞뒤 끝은 segment-overrides.json 으로 손으로 고친다
   (근거는 evidence 에 남긴다).
WORK 는 늘 띠를 덮는다(적재기 규칙).

    python3 -I make_segments.py bounds.jsonl bands.tsv batch-sources.tsv \
        segment-overrides.json segments.jsonl
"""

import collections
import json
import statistics
import sys
from typing import Any

PRE_MS = 3000
POST_MS = 30000
WIDE_MS = 10000
LENGTH_RATIO = 1.15


def read_rows(path: str) -> list[list[str]]:
    with open(path, encoding="utf-8") as handle:
        return [line.rstrip("\n").split("\t") for line in handle if line.strip()]


def note(kind: str, text: str, **extra: Any) -> dict[str, Any]:
    return {"kind": kind, **extra, "note": text}


def main() -> None:
    bounds_path, bands_path, sources_path, overrides_path, out_path = sys.argv[1:6]
    with open(bounds_path, encoding="utf-8") as handle:
        detected = {
            row["file"][:-4]: row for row in (json.loads(line) for line in handle if line.strip())
        }
    with open(overrides_path, encoding="utf-8") as handle:
        overrides: dict[str, dict[str, Any]] = json.load(handle)
    band: dict[str, list[int]] = collections.defaultdict(lambda: [10**12, 0])
    for row in read_rows(bands_path):
        band[row[3]][0] = min(band[row[3]][0], int(row[5]))
        band[row[3]][1] = max(band[row[3]][1], int(row[6]))
    sources = read_rows(sources_path)
    wide: dict[str, tuple[int, int]] = {}
    for _piece, _source, video_id, _duration in sources:
        found = detected[video_id]
        start = min(band[video_id][0], found["startMs"] if found["startMs"] is not None else 10**12)
        end = max(band[video_id][1], found["endMs"] or 0)
        wide[video_id] = (start // 100 * 100, min(found["durMs"], (end + 99) // 100 * 100))
    by_piece: dict[str, list[str]] = collections.defaultdict(list)
    for piece_id, _source, video_id, _duration in sources:
        by_piece[piece_id].append(video_id)

    records: list[dict[str, Any]] = []
    for piece_id, source_id, video_id, _duration in sources:
        band_start, band_end = band[video_id]
        found = detected[video_id]
        evidence: list[dict[str, Any]] = [
            note(
                "rule",
                "단악장: WORK 는 작품 첫 음부터 끝 울림까지. "
                "띠·소리 감지·연주끼리 길이로 정함",
            ),
            {"kind": "band", "startMs": band_start, "endMs": band_end},
        ]
        others = [wide[v][1] - wide[v][0] for v in by_piece[piece_id] if v != video_id]
        length = wide[video_id][1] - wide[video_id][0]
        confidence = "high"
        if others and length <= LENGTH_RATIO * statistics.median(others):
            start, end = wide[video_id]
            start_method = "detect" if start < band_start else "manual"
            end_method = "detect" if end > band_end else "manual"
            evidence.append(
                note(
                    "length",
                    "소리 감지 범위 길이가 다른 연주 중앙값의 1.15배 이하라 그대로 씀",
                    lengthMs=length,
                    othersMedianMs=int(statistics.median(others)),
                )
            )
            if band_start - start > WIDE_MS or end - band_end > WIDE_MS:
                confidence = "medium"
        else:
            start, start_method = band_start, "manual"
            found_start = found["startMs"]
            if found_start is not None and band_start - PRE_MS <= found_start < band_start:
                start, start_method = found_start // 100 * 100, "detect"
            end, end_method = band_end, "manual"
            if found["endMs"] is not None and band_end < found["endMs"] <= band_end + POST_MS:
                end = min(found["durMs"], (found["endMs"] + 99) // 100 * 100)
                end_method = "detect"
            evidence.append(
                note(
                    "length",
                    "소리 감지 범위가 다른 연주보다 1.15배 넘게 길어 "
                    "앞뒤 곡 아닌 소리로 보고 띠 기준으로 둠",
                    lengthMs=length,
                    othersMedianMs=int(statistics.median(others)) if others else None,
                )
            )
            if (found["startMs"] or 0) < start - PRE_MS or (found["endMs"] or 0) > end + WIDE_MS:
                confidence = "medium"
        fix = overrides.get(video_id)
        if fix:
            start = fix.get("startMs", start)
            end = fix.get("endMs", end)
            start_method = "manual" if "startMs" in fix else start_method
            end_method = "manual" if "endMs" in fix else end_method
            confidence = fix.get("confidence", "medium")
            evidence.append(note("manual", fix["note"]))
        evidence.append(
            note(
                "detect",
                "work_bounds.py: 상대 -38dB 위·평탄도 0.25 아래가 3초 넘게",
                startMs=found["startMs"],
                endMs=found["endMs"],
            )
        )
        records.append(
            {
                "performanceSourceId": int(source_id),
                "videoId": video_id,
                "pieceId": int(piece_id),
                "startMs": min(start, band_start),
                "endMs": max(end, band_end),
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
