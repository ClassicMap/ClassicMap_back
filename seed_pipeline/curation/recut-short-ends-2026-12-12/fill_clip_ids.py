#!/usr/bin/env python3
"""발행 뒤 clip_assets id 를 채워 적재용 음량 곡선·정렬 지도를 만든다.

곡선과 지도는 발행 전에 클리퍼가 만든 클립으로 재서 *.pending.jsonl 에 두었다.
clipAssetId 는 새 클립이 96001~96005 자리 표시(등록 전이라 아직 없음)이고, 범위가 그대로인 자산(49·57·633·635)은
진짜 id 다. 등록이 끝나면 해시로 id 를 찾아 바꾼다(DB 는 읽기만 한다).

    SELECT CAST(sha256 AS CHAR), id FROM clip_assets
    WHERE status = 'PUBLISHED' AND sha256 IN (…pending 의 해시…);

위 결과(탭 구분 두 칸)를 ids.tsv 로 저장한 뒤

    python3 fill_clip_ids.py ids.tsv [--partial]

못 찾은 해시가 있으면 아무것도 쓰지 않고 2 로 끝난다. --partial 이면 id 를 다 찾은 줄만 쓴다
(일부 클립만 먼저 등록했을 때 그 구간의 곡선·지도부터 넣는 용도).
"""

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def read_jsonl(name: str) -> list[dict]:
    text = (HERE / name).read_text(encoding="utf-8")
    return [json.loads(line) for line in text.splitlines() if line.strip()]


def write_jsonl(name: str, rows: list[dict]) -> None:
    lines = [json.dumps(row, ensure_ascii=False, separators=(",", ":")) for row in rows]
    (HERE / name).write_text("".join(line + "\n" for line in lines), encoding="utf-8")


def main() -> None:
    ids: dict[str, int] = {}
    for line in Path(sys.argv[1]).read_text(encoding="utf-8").splitlines():
        if line.strip():
            sha, clip_id = line.split()
            ids[sha] = int(clip_id)
    loud = read_jsonl("loudness-profiles.pending.jsonl")
    maps = read_jsonl("alignment-maps.pending.jsonl")
    wanted = {row["clipSha256"] for row in loud + maps}
    wanted |= {row["referenceClipSha256"] for row in maps}
    missing = sorted(wanted - set(ids))
    if missing and "--partial" in sys.argv[2:]:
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


if __name__ == "__main__":
    main()
