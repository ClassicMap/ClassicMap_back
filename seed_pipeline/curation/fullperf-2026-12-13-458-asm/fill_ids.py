#!/usr/bin/env python3
"""발행 뒤 운영 id 를 채워 적재용 jsonl 을 만든다(DB 는 읽기만 한다).

이어 붙인 원본 1개(레온스카야)는 load_assembled_sources 로 적재돼야 id 가 생기고,
새 클립 2개는 발행돼야 id 가 생긴다. 멜니코프·유자 왕 클립(하이라이트)은 이미 운영에 있다.
그 전에 만든 줄은 *.pending.jsonl 에 두고, 적재 뒤 운영 DB 에서 읽은 id 로 채운다.

    -- sources.tsv: 원본 videoId 와 id
    SELECT CAST(provider_video_id AS CHAR), id FROM performance_sources
    WHERE provider = 'classicmap_assembled' AND provider_video_id IN ('__a6f7e4173');
    -- clips.tsv: 클립 해시와 id(구간 99·312 의 지금 클립 6개)
    SELECT CAST(c.sha256 AS CHAR), c.id FROM clip_assets c
    JOIN performances p ON p.id = c.performance_id
    WHERE c.status = 'PUBLISHED' AND c.is_current AND p.retired_at IS NULL
      AND p.sector_id IN (99, 312);

    python3 fill_ids.py sources <sources.tsv>          # segments·media-files·media-alignments
    python3 fill_ids.py clips <clips.tsv> [--partial]  # 음량 곡선·정렬 지도

못 찾은 id 가 있으면 아무것도 쓰지 않고 2 로 끝난다. --partial 이면 id 를 다 찾은 줄만 쓴다.
"""

import json
import sys
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent


def read_jsonl(name: str) -> list[dict[str, Any]]:
    path = HERE / name
    if not path.exists():
        return []
    text = path.read_text(encoding="utf-8")
    return [json.loads(line) for line in text.splitlines() if line.strip()]


def write_jsonl(name: str, rows: list[dict[str, Any]]) -> None:
    lines = [json.dumps(row, ensure_ascii=False, separators=(",", ":")) for row in rows]
    (HERE / name).write_text("".join(line + "\n" for line in lines), encoding="utf-8")


def read_tsv(path: str) -> dict[str, int]:
    ids: dict[str, int] = {}
    for line in Path(path).read_text(encoding="utf-8").splitlines():
        if line.strip():
            key, value = line.split()
            ids[key] = int(value)
    return ids


def fill_sources(ids: dict[str, int]) -> None:
    pending = {
        "segments.jsonl": read_jsonl("segments.pending.jsonl"),
        "media-files.jsonl": read_jsonl("media-files.pending.jsonl"),
    }
    missing = sorted({row["videoId"] for rows in pending.values() for row in rows} - set(ids))
    if missing:
        print("performance_sources 에 없는 videoId:", *missing, file=sys.stderr)
        sys.exit(2)
    for name, rows in pending.items():
        if not rows:
            continue
        for row in rows:
            row["performanceSourceId"] = ids[row["videoId"]]
        # 이미 채운 줄이 있으면 그대로 두고 새 원본 줄을 뒤에 붙인다
        done = {row["videoId"] for row in rows}
        kept = [row for row in read_jsonl(name) if row["videoId"] not in done]
        write_jsonl(name, kept + rows)
        print(f"{name}: 원래 {len(kept)} + 채운 {len(rows)}")


def fill_media_alignments(ids: dict[str, int]) -> None:
    """전곡 악장 정렬 지도의 임시 원본 id(900000 대)를 운영 id 로 바꾼다.

    임시 id 는 media-alignment-manifest.json 의 sources 에 videoId 와 함께 적혀 있다.
    """
    rows = read_jsonl("media-alignments.pending.jsonl")
    if not rows:
        return
    manifest = json.loads((HERE / "media-alignment-manifest.json").read_text(encoding="utf-8"))
    video_of = {source["sourceId"]: source["videoId"] for source in manifest["sources"]}
    provisional = {
        i for row in rows for i in (row["sourceId"], row["referenceSourceId"]) if i >= 900000
    }
    missing = sorted({video_of[i] for i in provisional} - set(ids))
    if missing:
        print("performance_sources 에 없는 videoId:", *missing, file=sys.stderr)
        sys.exit(2)
    for row in rows:
        for key in ("sourceId", "referenceSourceId"):
            if row[key] in provisional:
                row[key] = ids[video_of[row[key]]]
    write_jsonl("media-alignments.jsonl", rows)
    print(f"media-alignments.jsonl: 채운 {len(rows)}")


def fill_clips(ids: dict[str, int], partial: bool) -> None:
    loud = read_jsonl("loudness-profiles.pending.jsonl")
    maps = read_jsonl("alignment-maps.pending.jsonl")
    wanted = {row["clipSha256"] for row in loud + maps}
    wanted |= {row["referenceClipSha256"] for row in maps}
    missing = sorted(wanted - set(ids))
    if missing and partial:
        loud = [row for row in loud if row["clipSha256"] in ids]
        maps = [
            row for row in maps if row["clipSha256"] in ids and row["referenceClipSha256"] in ids
        ]
    elif missing:
        print("clip_assets 에 없는 해시:", *missing, file=sys.stderr)
        sys.exit(2)
    for row in loud:
        row["clipAssetId"] = ids[row["clipSha256"]]
    for row in maps:
        row["clipAssetId"] = ids[row["clipSha256"]]
        row["referenceClipAssetId"] = ids[row["referenceClipSha256"]]
    write_jsonl("loudness-profiles.jsonl", loud)
    write_jsonl("alignment-maps.jsonl", maps)
    print(f"곡선 {len(loud)} · 지도 {len(maps)}")


def main() -> None:
    if len(sys.argv) < 3 or sys.argv[1] not in ("sources", "clips"):
        print(__doc__, file=sys.stderr)
        sys.exit(64)
    ids = read_tsv(sys.argv[2])
    if sys.argv[1] == "sources":
        fill_sources(ids)
        fill_media_alignments(ids)
    else:
        fill_clips(ids, "--partial" in sys.argv[3:])


if __name__ == "__main__":
    main()
