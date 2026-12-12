"""단악장 묶음의 작품 단위 정렬 지도 초안을 적재기 입력으로 바꾼다.

    python3 finalize_work_alignments.py <묶음 폴더>

`<묶음>/work-alignments.draft.jsonl`(bma.py 를 WORK 범위로 돌린 결과)을 읽어
`<묶음>/work-alignments.jsonl`(load_media_work_alignments 입력)로 쓴다. 표준 라이브러리만 쓴다.

기준 범위는 `<묶음>/segments.jsonl`(적재할 WORK 구간)과 맞춘다. 적재기는 기준 원본의 공개
WORK 구간과 지도 기준 범위가 1ms 라도 다르면 작품 전체를 REFERENCE_SEGMENT_CHANGED 로 건너뛴다.
지도 입력(manifest)의 구간 끝을 100ms 로 올림한 값(파일 길이로 자르기 전)으로 만들면
이렇게 어긋난다.
- 시작이 다르면 점 격자가 통째로 밀리므로 멈춘다(지도를 다시 만들어야 함).
- 끝만 다르고 점 수가 같으면 끝을 구간 값으로 바꾸고, 그 밖으로 나간 무효 구간 끝을 잘라 맞춘다.
  점 수가 달라지면 멈춘다.
- 다른 원본 점이 그 원본 WORK 구간 밖이면 적재기가 SEGMENT_CHANGED 로 건너뛰므로 멈춘다.

초안 줄은 악장 지도 줄 모양에 `piecePartId: null`·`scope: "work"` 가 붙어 있다. 그 둘을 빼고,
남은 키가 적재기 줄 모양과 정확히 같은지 본다(모르는 키가 있거나 빠지면 멈춘다).
작품 단위 지도인지(`scope == "work"`, 악장 id 없음)도 확인한다.
줄 순서는 (작품, 원본) 순으로 맞춘다.
지도 값(조각·무효 구간·해시)은 바꾸지 않는다. 검증은 적재기가 다시 한다.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

DRAFT_NAME = "work-alignments.draft.jsonl"
OUTPUT_NAME = "work-alignments.jsonl"
SEGMENTS_NAME = "segments.jsonl"
DRAFT_ONLY_KEYS = frozenset({"piecePartId", "scope"})
RECORD_KEYS = frozenset(
    {
        "pieceId",
        "sourceId",
        "referenceSourceId",
        "analyzerVersion",
        "mediaSha256",
        "referenceMediaSha256",
        "stepMs",
        "referenceStartMs",
        "referenceEndMs",
        "runs",
        "invalid",
        "cost",
    }
)


class DraftError(ValueError):
    """초안 줄이 작품 단위 지도 모양이 아니다"""


Segments = dict[tuple[int, int], tuple[int, int]]


def read_segments(text: str) -> Segments:
    """segments.jsonl 의 (작품, 원본) → (시작, 끝). 같은 열쇠가 두 번 나오면 멈춘다"""
    segments: Segments = {}
    for index, line in enumerate(text.splitlines(), start=1):
        if not line.strip():
            continue
        row = json.loads(line)
        key = (int(row["pieceId"]), int(row["performanceSourceId"]))
        if key in segments:
            raise DraftError(f"segments {index}번 줄: 작품 {key[0]} 원본 {key[1]} 이 두 번 나옴")
        segments[key] = (int(row["startMs"]), int(row["endMs"]))
    return segments


def expected_points(start_ms: int, end_ms: int, step_ms: int) -> int:
    """적재기와 같은 셈: 기준 범위 안 격자 점 수"""
    return (end_ms - start_ms) // step_ms + 1


def match_segments(record: dict[str, Any], segments: Segments, line_number: int) -> str | None:
    """기준 범위를 WORK 구간에 맞춘다. 끝을 고쳤으면 그 설명을 돌려준다"""
    piece = int(record["pieceId"])
    reference = segments.get((piece, int(record["referenceSourceId"])))
    if reference is None:
        raise DraftError(
            f"{line_number}번 줄: 기준 원본 {record['referenceSourceId']} 의 WORK 구간이 없음"
        )
    own = segments.get((piece, int(record["sourceId"])))
    if own is None:
        raise DraftError(f"{line_number}번 줄: 원본 {record['sourceId']} 의 WORK 구간이 없음")
    start, end = reference
    if int(record["referenceStartMs"]) != start:
        raise DraftError(
            f"{line_number}번 줄: 기준 시작 {record['referenceStartMs']} 이 "
            f"구간 시작 {start} 과 다름(지도를 다시 만들어야 함)"
        )
    positions = [p for run in record["runs"] for p in run["positionsMs"]]
    if any(p < own[0] or p > own[1] for p in positions):
        raise DraftError(f"{line_number}번 줄: 원본 {record['sourceId']} 점이 WORK 구간 {own} 밖임")
    old_end = int(record["referenceEndMs"])
    if old_end == end:
        return None
    step = int(record["stepMs"])
    if expected_points(start, old_end, step) != expected_points(start, end, step):
        raise DraftError(
            f"{line_number}번 줄: 기준 끝 {old_end} → 구간 끝 {end} 로 바꾸면 점 수가 달라짐"
            "(지도를 다시 만들어야 함)"
        )
    record["referenceEndMs"] = end
    invalid: list[dict[str, Any]] = []
    for item in record["invalid"]:
        if int(item["referenceStartMs"]) >= end:
            continue
        invalid.append({**item, "referenceEndMs": min(int(item["referenceEndMs"]), end)})
    record["invalid"] = invalid
    return f"작품 {piece} 원본 {record['sourceId']}: 기준 끝 {old_end} → {end}"


def finalize_line(draft: dict[str, Any], line_number: int) -> dict[str, Any]:
    if draft.get("scope") != "work":
        raise DraftError(f"{line_number}번 줄: scope 가 work 가 아님")
    if draft.get("piecePartId") is not None:
        raise DraftError(f"{line_number}번 줄: 악장 id 가 있음(악장 지도는 media-alignments.jsonl)")
    record = {key: value for key, value in draft.items() if key not in DRAFT_ONLY_KEYS}
    keys = frozenset(record)
    if keys != RECORD_KEYS:
        missing = sorted(RECORD_KEYS - keys)
        extra = sorted(keys - RECORD_KEYS)
        raise DraftError(f"{line_number}번 줄: 빠진 키 {missing}, 모르는 키 {extra}")
    return record


def finalize(text: str, segments: Segments | None = None) -> list[dict[str, Any]]:
    """segments 를 주면 기준 범위를 WORK 구간에 맞추고 고친 줄을 stderr 에 적는다"""
    records: list[dict[str, Any]] = []
    seen: set[tuple[int, int]] = set()
    for index, line in enumerate(text.splitlines(), start=1):
        if not line.strip():
            continue
        draft = json.loads(line)
        if not isinstance(draft, dict):
            raise DraftError(f"{index}번 줄: 객체가 아님")
        record = finalize_line(draft, index)
        key = (int(record["pieceId"]), int(record["sourceId"]))
        if key in seen:
            raise DraftError(f"{index}번 줄: 작품 {key[0]} 원본 {key[1]} 이 두 번 나옴")
        seen.add(key)
        if segments is not None:
            fixed = match_segments(record, segments, index)
            if fixed:
                print(f"고침: {fixed}", file=sys.stderr)
        records.append(record)
    records.sort(key=lambda record: (int(record["pieceId"]), int(record["sourceId"])))
    return records


def render(records: list[dict[str, Any]]) -> str:
    return "".join(json.dumps(record, separators=(",", ":")) + "\n" for record in records)


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print("사용법: finalize_work_alignments.py <묶음 폴더>", file=sys.stderr)
        return 2
    bundle = Path(argv[1])
    segments = read_segments((bundle / SEGMENTS_NAME).read_text(encoding="utf-8"))
    records = finalize((bundle / DRAFT_NAME).read_text(encoding="utf-8"), segments)
    (bundle / OUTPUT_NAME).write_text(render(records), encoding="utf-8")
    pieces = len({record["pieceId"] for record in records})
    print(f"{bundle / OUTPUT_NAME}: 작품 {pieces}곡, 줄 {len(records)}개")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
