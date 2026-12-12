"""단악장 원본의 WORK 줄(segments.jsonl)을 만든다. -b 규칙의 손 판정(박수)을 규칙으로 옮겼다.

입력은 work_bounds.py 의 프레임 분류(m 음악, s 약한 음악, a 박수, . 기타)다.

1. 박수 덩어리는 6프레임 중 5프레임이 a 인 곳이다. 띠 끝 뒤 첫 박수 덩어리 시작이 뒤 한계,
   띠 시작 앞 마지막 박수 덩어리 끝이 앞 한계다(없으면 파일 끝·처음).
2. 띠 끝에서 뒤로, 띠 시작에서 앞으로 프레임을 따라간다. m·s 가 나오면 계속 가고,
   그 밖의 프레임이 GAP_FRAMES 넘게 이어지거나 한계에 닿으면 멈춘다.
   끝은 마지막 m 프레임 + 1초, 시작은 첫 m 프레임 - 0.5초다.
3. 규칙이 확신 못 하는 원본은 unsure 로 표시하고 손으로 본다(segment-overrides.json).
   - music-after-end·music-before-start: 멈춘 자리 바깥 30초 안(한계 안)에 m 이 1.5초 넘게 있음
   - applause-inside: 띠 밖 WORK 안에 박수 덩어리가 있음
   - length: 띠 밖으로 15초 넘게 넓혔고 WORK 길이가 같은 곡 다른 연주 중앙값의 1.3배를 넘거나
     1/1.3 보다 짧음(빠르기 차이는 1.3배 안에 든다)
4. 띠보다 10초 넘게 넓힌 쪽이 있으면 medium 이다. WORK 는 늘 띠를 덮는다(적재기 규칙).

    python3 -I make_segments.py frames.jsonl bands.tsv batch-sources.tsv \\
        segment-overrides.json segments.jsonl unsure.tsv
"""

import collections
import json
import statistics
import sys
from typing import Any

GAP_FRAMES = 8
WINDOW = 6
NEED = 5
LOOK_MS = 30000
MUSIC_AFTER_MS = 1500
WIDE_MS = 10000
LENGTH_RATIO = 1.3
EXTEND_MS = 15000


def read_rows(path: str) -> list[list[str]]:
    with open(path, encoding="utf-8") as handle:
        return [line.rstrip("\n").split("\t") for line in handle if line.strip()]


def applause_blocks(classes: str) -> list[tuple[int, int]]:
    """박수 덩어리를 프레임 [처음, 끝) 로 돌려준다."""
    blocks: list[tuple[int, int]] = []
    for index in range(len(classes) - WINDOW + 1):
        if classes[index : index + WINDOW].count("a") < NEED:
            continue
        first = index + classes[index : index + WINDOW].index("a")
        last = index + classes[index : index + WINDOW].rindex("a") + 1
        if blocks and first <= blocks[-1][1]:
            blocks[-1] = (blocks[-1][0], max(blocks[-1][1], last))
        else:
            blocks.append((first, last))
    return blocks


def grow(classes: str, edge: int, step: int, limit: int) -> int:
    """edge 에서 step 방향으로 음악을 따라가 마지막 m 프레임을 돌려준다."""
    last = edge
    gap = 0
    index = edge
    while 0 <= index + step < len(classes) and (
        index + step < limit if step > 0 else index + step >= limit
    ):
        index += step
        if classes[index] in "ms":
            gap = 0
            if classes[index] == "m":
                last = index
        else:
            gap += 1
            if gap > GAP_FRAMES:
                break
    return last


def note(kind: str, text: str, **extra: Any) -> dict[str, Any]:
    return {"kind": kind, **extra, "note": text}


def bounds(
    row: dict[str, Any], band_start: int, band_end: int
) -> tuple[int, int, list[str], dict[str, Any]]:
    classes: str = row["classes"]
    frame_ms: float = row["frameMs"]
    count = len(classes)

    def at(ms: float) -> int:
        return max(0, min(count - 1, int(ms / frame_ms)))

    blocks = applause_blocks(classes)
    after = [first for first, last in blocks if first * frame_ms >= band_end - 1000]
    before = [last for first, last in blocks if last * frame_ms <= band_start + 1000]
    tail = min(after) if after else count
    head = max(before) if before else 0
    last = grow(classes, at(band_end), 1, tail)
    first = grow(classes, at(band_start), -1, head)
    end = max(band_end, min(int(tail * frame_ms), int((last + 1) * frame_ms) + 1000))
    end = min(end, row["durMs"]) if end > band_end else band_end
    start = min(band_start, max(int(head * frame_ms), int(first * frame_ms) - 500))
    start = max(0, start)

    def music_ms(lo: float, hi: float) -> float:
        return classes[at(lo) : at(hi)].count("m") * frame_ms

    unsure: list[str] = []
    if music_ms(end, min(tail * frame_ms, end + LOOK_MS)) >= MUSIC_AFTER_MS:
        unsure.append("music-after-end")
    if music_ms(max(head * frame_ms, start - LOOK_MS), start) >= MUSIC_AFTER_MS:
        unsure.append("music-before-start")
    inside = [
        [int(first * frame_ms), int(last * frame_ms)]
        for first, last in blocks
        if first * frame_ms > start + 1000
        and last * frame_ms < end - 1000
        and not (band_start <= first * frame_ms and last * frame_ms <= band_end)
    ]
    if inside:
        unsure.append("applause-inside")
    found = {
        "applauseBeforeMs": int(head * frame_ms) if before else None,
        "applauseAfterMs": int(tail * frame_ms) if after else None,
        "applauseInside": inside,
    }
    return start // 100 * 100, min(row["durMs"], (end + 99) // 100 * 100), unsure, found


def main() -> None:
    frames_path, bands_path, sources_path, overrides_path, out_path, unsure_path = sys.argv[1:7]
    with open(frames_path, encoding="utf-8") as handle:
        frames = {
            row["file"][:-4]: row for row in (json.loads(line) for line in handle if line.strip())
        }
    with open(overrides_path, encoding="utf-8") as handle:
        overrides: dict[str, dict[str, Any]] = json.load(handle)
    band: dict[str, list[int]] = collections.defaultdict(lambda: [10**12, 0])
    for row in read_rows(bands_path):
        band[row[3]][0] = min(band[row[3]][0], int(row[5]))
        band[row[3]][1] = max(band[row[3]][1], int(row[6]))
    sources = read_rows(sources_path)
    found: dict[str, tuple[int, int, list[str], dict[str, Any]]] = {
        video_id: bounds(frames[video_id], *band[video_id]) for _p, _s, video_id, _d in sources
    }
    by_piece: dict[str, list[str]] = collections.defaultdict(list)
    for piece_id, _source, video_id, _duration in sources:
        by_piece[piece_id].append(video_id)

    records: list[dict[str, Any]] = []
    unsure_rows: list[str] = []
    for piece_id, source_id, video_id, _duration in sources:
        band_start, band_end = band[video_id]
        start, end, unsure, detail = found[video_id]
        others = [found[v][1] - found[v][0] for v in by_piece[piece_id] if v != video_id]
        median = statistics.median(others) if others else None
        length = end - start
        extended = (band_start - start) + (end - band_end)
        odd = median and not median / LENGTH_RATIO <= length <= median * LENGTH_RATIO
        if odd and extended > EXTEND_MS:
            unsure = [*unsure, "length"]
        start_method = "detect" if start < band_start else "manual"
        end_method = "detect" if end > band_end else "manual"
        wide = band_start - start > WIDE_MS or end - band_end > WIDE_MS
        confidence = "medium" if wide or unsure else "high"
        evidence: list[dict[str, Any]] = [
            note(
                "rule",
                "단악장: WORK 는 작품 첫 음부터 끝 울림까지. "
                "띠에서 음악 프레임을 따라가고 박수 덩어리에서 멈춤",
            ),
            {"kind": "band", "startMs": band_start, "endMs": band_end},
            note(
                "detect",
                "work_bounds.py: 0.49초 프레임 음악·박수 분류(-c 판)",
                lengthMs=length,
                othersMedianMs=int(median) if median else None,
                unsure=unsure,
                **detail,
            ),
        ]
        fix = overrides.get(video_id)
        if fix:
            start = fix.get("startMs", start)
            end = fix.get("endMs", end)
            start_method = "manual" if "startMs" in fix else start_method
            end_method = "manual" if "endMs" in fix else end_method
            confidence = fix.get("confidence", "medium")
            evidence.append(note("manual", fix["note"]))
        elif unsure:
            unsure_rows.append(
                "\t".join(
                    [
                        piece_id,
                        video_id,
                        ",".join(unsure),
                        str(start),
                        str(end),
                        str(band_start),
                        str(band_end),
                        str(int(median or 0)),
                    ]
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
    with open(unsure_path, "w", encoding="utf-8") as handle:
        handle.write("".join(row + "\n" for row in unsure_rows))
    counts = collections.Counter(record["confidence"] for record in records)
    print(len(records), dict(counts), "unsure", len(unsure_rows))


if __name__ == "__main__":
    main()
