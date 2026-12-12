"""단악장 묶음의 작품 단위 정렬 지도 초안을 적재기 입력으로 바꾼다.

    python3 finalize_work_alignments.py <묶음 폴더>

`<묶음>/work-alignments.draft.jsonl`(bma.py 를 WORK 범위로 돌린 결과)을 읽어
`<묶음>/work-alignments.jsonl`(load_media_work_alignments 입력)로 쓴다. 표준 라이브러리만 쓴다.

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


def finalize(text: str) -> list[dict[str, Any]]:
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
    records = finalize((bundle / DRAFT_NAME).read_text(encoding="utf-8"))
    (bundle / OUTPUT_NAME).write_text(render(records), encoding="utf-8")
    pieces = len({record["pieceId"] for record in records})
    print(f"{bundle / OUTPUT_NAME}: 작품 {pieces}곡, 줄 {len(records)}개")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
