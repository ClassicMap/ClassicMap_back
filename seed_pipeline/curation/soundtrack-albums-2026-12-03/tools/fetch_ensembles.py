# ruff: noqa: E501 — SQL 줄과 한국어 설명은 한 줄로 둔다.
"""작곡가 이름이 아닌 앙상블 이름으로 낸 음반(Michael Nyman Band 등)을 훑는다. 사운드트랙 음반은 대표 판 트랙까지."""

import json
import sys
from pathlib import Path

sys.path.insert(0, "curation/catalog-wave6-2026-11-10/tools")
from fetch import mb

ENSEMBLES = {
    "280": ["590cad97-411f-409d-8d86-566d7c56fd4c", "07bed729-a8f2-4eef-8417-529278f4541e"],
    "93": ["05081f96-3bad-452e-8fed-c424593a9268"],
}
out = {}
for cid, artists in ENSEMBLES.items():
    res = out.setdefault(cid, {})
    for artist in artists:
        rels, off = [], 0
        while True:
            page = mb(
                "release", {"artist": artist, "limit": 100, "offset": off, "inc": "release-groups"}
            )
            if not page:
                break
            rels.extend(page["releases"])
            off += 100
            if off >= page["release-count"]:
                break
        groups = {}
        for r in rels:
            rg = r.get("release-group") or {}
            groups.setdefault(rg.get("id"), {"rg": rg, "releases": []})["releases"].append(r)
        for gid, g in groups.items():
            types = [g["rg"].get("primary-type")] + (g["rg"].get("secondary-types") or [])
            best = sorted(
                g["releases"],
                key=lambda r: (r.get("status") != "Official", r.get("date") or "9999", r["id"]),
            )[0]
            res[gid] = {
                "title": g["rg"].get("title"),
                "types": types,
                "release": best["id"],
                "artist": artist,
            }
            if "Soundtrack" in types:
                mb("release/" + best["id"], {"inc": "recordings+work-rels+recording-level-rels"})
        print(
            cid,
            artist,
            len(rels),
            len(groups),
            sum("Soundtrack" in g["types"] for g in res.values()),
            flush=True,
        )
Path(sys.argv[1]).write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
print("done")
