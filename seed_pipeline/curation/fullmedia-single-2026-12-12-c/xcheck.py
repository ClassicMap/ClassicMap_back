"""WORK 정렬 지도(원본 좌표)를 자동 점검한다. 작업 폴더(wa/ 와 TSV 가 있는 곳)에서 돌린다.

    python3 -I xcheck.py flags   # 띠 안 클립 지도와 2초 넘게 어긋난 점 앞뒤 5초를 overrides 에 더함
    python3 -I xcheck.py ratio   # 지도 없이 WORK 안 비율로 맞출 때(지금 화면) 오차

입력(운영 DB 읽기만):
- clipinfo.tsv: clip_asset_id, source_id, band_start_ms, band_end_ms, piece_id, sector_id
- clipmaps.tsv: clip_alignments 의 clip_asset_id, reference_clip_asset_id, step_ms, cost,
  positions_ms, source_id, band_start_ms, piece_id
- wa/<piece>.manifest.json·wa/<piece>.raw.jsonl: build_media_alignments.py 입출력(partId 0)
"""

import collections
import json
import statistics
import sys
from typing import Any

FLAG_MS = 2000
PAD_MS = 5000
SAMPLE_EVERY = 4

Media = list[dict[str, Any]]


def read_rows(path: str) -> list[list[str]]:
    with open(path, encoding="utf-8") as handle:
        return [line.rstrip("\n").split("\t") for line in handle if line.strip()]


def load_media(piece: int) -> Media:
    with open(f"wa/{piece}.raw.jsonl", encoding="utf-8") as handle:
        return [json.loads(line) for line in handle if line.strip()]


def row_of(media: Media, source: int) -> dict[str, Any]:
    return next(row for row in media if row["sourceId"] == source)


def forward(media: Media, source: int, ref_ms: int, ref: int) -> int | None:
    """기준 원본 시각 → source 원본 시각"""
    if source == ref:
        return ref_ms
    row = row_of(media, source)
    for run in row["runs"]:
        index = round((ref_ms - run["referenceStartMs"]) / row["stepMs"])
        if 0 <= index < len(run["positionsMs"]):
            return int(run["positionsMs"][index])
    return None


def inverse(media: Media, source: int, at_ms: int, ref: int) -> int | None:
    """source 원본 시각 → 기준 원본 시각(가장 가까운 점)"""
    if source == ref:
        return at_ms
    row = row_of(media, source)
    best: int | None = None
    best_gap = float("inf")
    for run in row["runs"]:
        for index, position in enumerate(run["positionsMs"]):
            if abs(position - at_ms) < best_gap:
                best_gap = abs(position - at_ms)
                best = run["referenceStartMs"] + index * row["stepMs"]
    return best


def is_invalid(media: Media, source: int, ref_ms: int, ref: int) -> bool:
    if source == ref:
        return False
    return any(
        span["referenceStartMs"] <= ref_ms <= span["referenceEndMs"]
        for span in row_of(media, source)["invalid"]
    )


def summary(values: list[float]) -> str:
    if not values:
        return "n 0"
    ordered = sorted(values)
    return (
        f"n {len(ordered)} med {statistics.median(ordered) / 1000:.2f}"
        f" p90 {ordered[int(len(ordered) * 0.9)] / 1000:.2f} max {ordered[-1] / 1000:.2f}"
    )


def flags(pieces: list[int]) -> None:
    clips = {row[0]: (int(row[1]), int(row[2])) for row in read_rows("clipinfo.tsv")}
    maps = read_rows("clipmaps.tsv")
    for piece in pieces:
        media = load_media(piece)
        ref = media[0]["referenceSourceId"]
        marks: dict[int, list[int]] = collections.defaultdict(list)
        gaps: list[float] = []
        for clip_id, ref_clip_id, step, _cost, positions, _src, _start, map_piece in maps:
            if int(map_piece) != piece or clip_id not in clips or ref_clip_id not in clips:
                continue
            other, other_start = clips[clip_id]
            base, base_start = clips[ref_clip_id]
            present = {row["sourceId"] for row in media} | {ref}
            if other not in present or base not in present:
                continue
            points = json.loads(positions)
            for index in range(0, len(points), SAMPLE_EVERY):
                ref_ms = inverse(media, base, base_start + index * int(step), ref)
                if ref_ms is None or any(
                    is_invalid(media, side, ref_ms, ref) for side in (other, base)
                ):
                    continue
                mapped = forward(media, other, ref_ms, ref)
                if mapped is None:
                    continue
                gap = mapped - (other_start + points[index])
                gaps.append(abs(gap))
                if abs(gap) > FLAG_MS:
                    for side in {other, base} - {ref}:
                        marks[side].append(ref_ms)
        path = f"wa/{piece}.manifest.json"
        with open(path, encoding="utf-8") as handle:
            manifest = json.load(handle)
        ref_start = manifest["parts"][0]["segments"][str(ref)][0]
        for source, points_ms in marks.items():
            merged: list[list[int]] = []
            for at in sorted(points_ms):
                if merged and at - PAD_MS <= merged[-1][1]:
                    merged[-1][1] = at + PAD_MS
                else:
                    merged.append([at - PAD_MS, at + PAD_MS])
            for start, end in merged:
                manifest["overrides"].append(
                    {
                        "partId": 0,
                        "sourceId": source,
                        "partOffsetStartMs": max(0, start - ref_start),
                        "partOffsetEndMs": end - ref_start,
                        "reason": "clip-map",
                    }
                )
        with open(path, "w", encoding="utf-8") as handle:
            json.dump(manifest, handle, ensure_ascii=False)
        print(piece, summary(gaps), "overrides", len(manifest["overrides"]))


def ratio(pieces: list[int]) -> None:
    with open("segments.jsonl", encoding="utf-8") as handle:
        work = {
            row["performanceSourceId"]: row
            for row in (json.loads(line) for line in handle if line.strip())
        }
    everything: list[float] = []
    for piece in pieces:
        media = load_media(piece)
        ref = media[0]["referenceSourceId"]
        base = work[ref]
        errors: list[float] = []
        for row in media:
            other = work[row["sourceId"]]
            scale = (other["endMs"] - other["startMs"]) / (base["endMs"] - base["startMs"])
            for run in row["runs"]:
                for index, position in enumerate(run["positionsMs"]):
                    ref_ms = run["referenceStartMs"] + index * row["stepMs"]
                    if is_invalid(media, row["sourceId"], ref_ms, ref):
                        continue
                    guess = other["startMs"] + (ref_ms - base["startMs"]) * scale
                    errors.append(abs(guess - position))
        everything += errors
        print(piece, "ratio", summary(errors))
    print("ALL ratio", summary(everything))


def main() -> None:
    with open("batch.txt", encoding="utf-8") as handle:
        pieces = sorted(int(word) for word in handle.read().split())
    if sys.argv[1] == "flags":
        flags(pieces)
    else:
        ratio(pieces)


if __name__ == "__main__":
    main()
