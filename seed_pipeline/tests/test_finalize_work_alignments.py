from __future__ import annotations

import importlib.util
import json
import sys
from pathlib import Path
from types import ModuleType
from typing import Any

import pytest


def load_tool() -> ModuleType:
    path = Path(__file__).resolve().parents[1] / "tools" / "finalize_work_alignments.py"
    spec = importlib.util.spec_from_file_location("finalize_work_alignments", path)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    return module


tool = load_tool()


def draft(source: int, **overrides: Any) -> dict[str, Any]:
    line: dict[str, Any] = {
        "pieceId": 103,
        "piecePartId": None,
        "scope": "work",
        "sourceId": source,
        "referenceSourceId": 456,
        "analyzerVersion": "chroma-dtw-chain-v1",
        "mediaSha256": "a" * 64,
        "referenceMediaSha256": "b" * 64,
        "stepMs": 500,
        "referenceStartMs": 0,
        "referenceEndMs": 1000,
        "runs": [{"referenceStartMs": 0, "positionsMs": [0, 480, 990]}],
        "invalid": [],
        "cost": 0.04,
    }
    line.update(overrides)
    return line


def as_text(*lines: dict[str, Any]) -> str:
    return "\n".join(json.dumps(line) for line in lines) + "\n"


def test_draft_keys_are_dropped_and_lines_sorted() -> None:
    records = tool.finalize(as_text(draft(455), draft(453)))
    assert [record["sourceId"] for record in records] == [453, 455]
    assert "scope" not in records[0] and "piecePartId" not in records[0]
    assert records[0]["runs"] == [{"referenceStartMs": 0, "positionsMs": [0, 480, 990]}]
    rendered = tool.render(records).splitlines()
    assert json.loads(rendered[0])["sourceId"] == 453


@pytest.mark.parametrize(
    "line",
    [
        draft(453, scope="part"),
        draft(453, piecePartId=40503),
        draft(453, extra=1),
        {key: value for key, value in draft(453).items() if key != "cost"},
    ],
)
def test_non_work_or_misshapen_lines_stop(line: dict[str, Any]) -> None:
    with pytest.raises(tool.DraftError):
        tool.finalize(as_text(line))


def test_duplicate_source_stops() -> None:
    with pytest.raises(tool.DraftError):
        tool.finalize(as_text(draft(453), draft(453)))


def segment_rows(*rows: tuple[int, int, int]) -> str:
    return "".join(
        json.dumps({"pieceId": 103, "performanceSourceId": s, "startMs": a, "endMs": b}) + "\n"
        for s, a, b in rows
    )


SEGMENTS = {(103, 456): (0, 1000), (103, 453): (0, 1000)}


def test_reference_end_rounded_up_is_snapped_to_segment_end() -> None:
    # 작품 231: 지도 입력은 끝을 100ms 로 올림(367200)했고
    # WORK 구간 끝은 파일 길이로 자른 367173 이었다
    line = draft(
        453,
        referenceEndMs=367200,
        runs=[{"referenceStartMs": 0, "positionsMs": list(range(0, 367500, 500))}],
        invalid=[
            {"referenceStartMs": 366000, "referenceEndMs": 367200, "reason": "low-similarity"}
        ],
    )
    segments = {(103, 456): (0, 367173), (103, 453): (0, 367173)}
    record = tool.finalize(as_text(line), segments)[0]
    assert record["referenceEndMs"] == 367173
    assert record["invalid"] == [
        {"referenceStartMs": 366000, "referenceEndMs": 367173, "reason": "low-similarity"}
    ]
    assert len(record["runs"][0]["positionsMs"]) == tool.expected_points(0, 367173, 500)


def test_matching_reference_is_unchanged() -> None:
    record = tool.finalize(as_text(draft(453)), SEGMENTS)[0]
    assert record["referenceEndMs"] == 1000 and record["invalid"] == []


@pytest.mark.parametrize(
    ("line", "segments"),
    [
        (draft(453), {(103, 453): (0, 1000)}),
        (draft(453), {(103, 456): (0, 1000)}),
        (draft(453), {(103, 456): (100, 1000), (103, 453): (0, 1000)}),
        (draft(453), {(103, 456): (0, 1600), (103, 453): (0, 1000)}),
        (draft(453), {(103, 456): (0, 1000), (103, 453): (0, 900)}),
    ],
    ids=["no-reference-segment", "no-own-segment", "start-moved", "points-change", "point-outside"],
)
def test_reference_that_cannot_be_matched_stops(
    line: dict[str, Any], segments: dict[tuple[int, int], tuple[int, int]]
) -> None:
    with pytest.raises(tool.DraftError):
        tool.finalize(as_text(line), segments)


def test_duplicate_segment_row_stops() -> None:
    with pytest.raises(tool.DraftError):
        tool.read_segments(segment_rows((453, 0, 1000), (453, 0, 1000)))


def test_bundle_is_written(tmp_path: Path) -> None:
    (tmp_path / tool.DRAFT_NAME).write_text(as_text(draft(453)), encoding="utf-8")
    (tmp_path / tool.SEGMENTS_NAME).write_text(
        segment_rows((456, 0, 1000), (453, 0, 1000)), encoding="utf-8"
    )
    assert tool.main(["finalize_work_alignments.py", str(tmp_path)]) == 0
    written = (tmp_path / tool.OUTPUT_NAME).read_text(encoding="utf-8").splitlines()
    assert len(written) == 1 and json.loads(written[0])["pieceId"] == 103
