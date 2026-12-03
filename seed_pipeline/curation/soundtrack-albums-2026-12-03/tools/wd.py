import json
import sys
from pathlib import Path

sys.path.insert(0, "curation/catalog-wave6-2026-11-10/tools")
import film_catalog as fc

out = {}
for cid, q in [("93", "Q189729"), ("280", "Q313639"), ("290", "Q319777"), ("293", "Q3339870")]:
    s = fc.screen_works(q)
    out[cid] = s
    for x in s:
        if x["kowiki"]:
            print(
                cid,
                x["qid"],
                "F" if x["film"] else "",
                "T" if x["tv"] else "",
                x["kowiki"],
                "|",
                "; ".join(x["names"][:3]),
            )
Path(sys.argv[1]).write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
