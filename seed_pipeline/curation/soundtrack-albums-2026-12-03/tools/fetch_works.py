"""작곡가별 MB 작품 목록(작곡 관계 있는 work 전부)."""

import json
import sys
from pathlib import Path

sys.path.insert(0, "curation/catalog-wave6-2026-11-10/tools")
from fetch import mb

ARTISTS = {
    "93": "5ae54dee-4dba-49c0-802a-a3b3b3adfe9b",
    "280": "c3161cf7-cab1-4409-9b1f-876561dd7716",
    "290": "c8c021ad-6397-4990-b3b7-23d027c5931a",
    "293": "cd9e43ec-12dc-4567-9c60-1e554164cf05",
}
out = {}
for cid, a in ARTISTS.items():
    ids, off = {}, 0
    while True:
        page = mb("work", {"artist": a, "limit": 100, "offset": off})
        if not page:
            break
        for w in page["works"]:
            ids[w["id"]] = w["title"]
        off += 100
        if off >= page["work-count"]:
            break
    out[cid] = ids
    print(cid, len(ids), flush=True)
Path(sys.argv[1]).write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
