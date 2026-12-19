"""위키데이터에서 연주자의 수상(P166)과 상 항목 정보를 묶어 받는다.

- 50개씩 wbgetentities 로 받고 요청 사이에 1.5초 쉰다. User-Agent 는 wiki.py 와 같다.
- 받은 응답은 raw/wd/ 에 그대로 두고 SHA-256 을 raw/manifest.tsv 에 적는다.

사용:
  python3 -I tools/wikidata.py entities <qids.txt> <raw 폴더> <이름>  # claims·labels·sitelinks
"""

import hashlib
import json
import os
import sys
import time
import urllib.parse
from typing import Any

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wiki import get_json

API = "https://www.wikidata.org/w/api.php"


def fetch_entities(qids: list[str], raw_dir: str, name: str) -> None:
    os.makedirs(os.path.join(raw_dir, "wd"), exist_ok=True)
    out: dict[str, Any] = {}
    for i in range(0, len(qids), 50):
        batch = qids[i : i + 50]
        params = {
            "action": "wbgetentities",
            "ids": "|".join(batch),
            "props": "claims|labels|sitelinks",
            "languages": "en|ko|de|fr",
            "sitefilter": "enwiki|kowiki|dewiki|frwiki",
            "format": "json",
            "formatversion": "2",
        }
        data = get_json(API + "?" + urllib.parse.urlencode(params))
        out.update(data.get("entities", {}))
        time.sleep(1.5)
    path = os.path.join(raw_dir, "wd", f"{name}.json")
    body = json.dumps(out, ensure_ascii=False, sort_keys=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write(body)
    digest = hashlib.sha256(body.encode("utf-8")).hexdigest()
    with open(os.path.join(raw_dir, "manifest.tsv"), "a", encoding="utf-8") as f:
        f.write(f"{os.path.relpath(path, raw_dir)}\t{digest}\n")
    print(name, len(out))


def main() -> None:
    mode = sys.argv[1]
    if mode == "entities":
        with open(sys.argv[2], encoding="utf-8") as f:
            qids = [x.strip() for x in f if x.strip()]
        fetch_entities(qids, sys.argv[3], sys.argv[4])
    else:
        raise SystemExit(f"unknown mode {mode}")


if __name__ == "__main__":
    main()
