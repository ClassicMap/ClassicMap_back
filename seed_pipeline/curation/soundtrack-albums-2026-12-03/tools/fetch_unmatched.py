"""음반 못 찾은 곡: 작품 → 녹음(work 관계) → 녹음이 실린 음반(release group) 을 모은다."""

import csv
import json
import os
import sys
from pathlib import Path

sys.path.insert(0, "curation/catalog-wave6-2026-11-10/tools")
from fetch import mb

cand, pieces, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
mbids = {}
for r in csv.DictReader(
    Path(pieces).read_text(encoding="utf-8").splitlines(), delimiter="\t", quoting=csv.QUOTE_NONE
):
    mbids[r["id"]] = [m for m in r["mbids"].split(",") if m and m != "NULL"]
rows = [
    r
    for r in csv.DictReader(
        Path(cand).read_text(encoding="utf-8").splitlines(), delimiter="\t", quoting=csv.QUOTE_NONE
    )
    if "못 찾음" in r["분류"]
]
out = json.loads(Path(out_path).read_text(encoding="utf-8")) if os.path.exists(out_path) else {}
for i, r in enumerate(rows):
    pid = r["piece_id"]
    if pid in out:
        continue
    res = []
    for m in mbids.get(pid, []):
        w = mb("work/" + m, {"inc": "recording-rels"}) or {}
        recs = [
            x["recording"]["id"]
            for x in w.get("relations", [])
            if x.get("target-type") == "recording"
        ]
        for rid in recs[:6]:
            rec = mb("recording/" + rid, {"inc": "releases+release-groups+artist-credits"}) or {}
            for rel in rec.get("releases", []):
                rg = rel.get("release-group") or {}
                res.append(
                    {
                        "work": m,
                        "recording": rid,
                        "rec_title": rec.get("title"),
                        "artist": rec.get("artist-credit-phrase")
                        or " ".join(a.get("name", "") for a in rec.get("artist-credit", [])),
                        "release": rel["id"],
                        "release_title": rel.get("title"),
                        "date": rel.get("date"),
                        "status": rel.get("status"),
                        "rg": rg.get("id"),
                        "rg_title": rg.get("title"),
                        "types": [rg.get("primary-type")] + (rg.get("secondary-types") or []),
                    }
                )
    out[pid] = res
    if i % 10 == 0:
        Path(out_path).write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
        print(i, len(rows), flush=True)
Path(out_path).write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
print("done")
