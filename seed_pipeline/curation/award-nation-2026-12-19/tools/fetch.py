"""위키데이터·위키백과를 묶어서, 쉬면서 받는다(받은 파일은 신뢰하지 않는 데이터).

- User-Agent 'classicmap-mock/1.0 (design mock; low rate)', 요청 사이 2초.
- 받은 것은 raw/ 에 그대로 두고 SHA-256 을 raw/manifest.tsv 에 적는다.
  raw/wd·raw/wiki 는 커밋하지 않는다.

사용:
  python3 -I tools/fetch.py iso <폴더>                       # P297 있는 항목 전부
  python3 -I tools/fetch.py entities <폴더> <qids.txt> <이름>  # claims·sitelinks(en·ko)
  python3 -I tools/fetch.py pages <폴더> <lang> <titles.txt>   # 문서 본문과 판 번호
"""

import hashlib
import json
import os
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from typing import Any

UA = "classicmap-mock/1.0 (design mock; low rate)"
PAUSE = 2.0


def get_json(url: str) -> dict[str, Any]:
    for attempt in range(6):
        req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "application/json"})
        try:
            with urllib.request.urlopen(req, timeout=90) as resp:
                data: dict[str, Any] = json.loads(resp.read().decode("utf-8"))
                return data
        except urllib.error.HTTPError as err:
            if err.code in (429, 503):
                time.sleep(int(err.headers.get("Retry-After") or 0) or 10 * (attempt + 1))
                continue
            raise
    raise RuntimeError("too many retries: " + url)


def save(root: str, rel: str, data: Any) -> None:
    path = os.path.join(root, "raw", rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    body = json.dumps(data, ensure_ascii=False, sort_keys=True)
    with open(path, "w", encoding="utf-8") as f:
        f.write(body)
    digest = hashlib.sha256(body.encode("utf-8")).hexdigest()
    with open(os.path.join(root, "raw", "manifest.tsv"), "a", encoding="utf-8") as f:
        f.write(f"{rel}\t{digest}\n")


def iso(root: str) -> None:
    q = "SELECT ?item ?code WHERE { ?item wdt:P297 ?code . }"
    url = "https://query.wikidata.org/sparql?" + urllib.parse.urlencode(
        {"query": q, "format": "json"}
    )
    save(root, "wd/iso3166.json", get_json(url))


def entities(root: str, qids: list[str], name: str) -> None:
    out: dict[str, Any] = {}
    for i in range(0, len(qids), 50):
        params = {
            "action": "wbgetentities",
            "ids": "|".join(qids[i : i + 50]),
            "props": "claims|sitelinks|labels",
            "languages": "en|ko",
            "sitefilter": "enwiki|kowiki",
            "format": "json",
            "formatversion": "2",
        }
        out.update(
            get_json("https://www.wikidata.org/w/api.php?" + urllib.parse.urlencode(params)).get(
                "entities", {}
            )
        )
        time.sleep(PAUSE)
    save(root, f"wd/{name}.json", out)
    print(name, len(out))


def pages(root: str, lang: str, titles: list[str]) -> None:
    out: dict[str, Any] = {}
    for i in range(0, len(titles), 20):
        chunk = titles[i : i + 20]
        params = {
            "action": "query",
            "format": "json",
            "formatversion": "2",
            "redirects": "1",
            "prop": "revisions",
            "rvprop": "ids|content",
            "rvslots": "main",
            "titles": "|".join(chunk),
        }
        cont: dict[str, str] = {}
        while True:
            data = get_json(
                f"https://{lang}.wikipedia.org/w/api.php?"
                + urllib.parse.urlencode({**params, **cont})
            )
            q = data.get("query", {})
            alias = {t: t for t in chunk}
            for step in ("normalized", "redirects"):
                for n in q.get(step, []):
                    for k, v in list(alias.items()):
                        if v == n["from"]:
                            alias[k] = n["to"]
            got = {}
            for p in q.get("pages", []):
                revs = p.get("revisions") or []
                if p.get("missing") or not revs:
                    continue
                got[p["title"]] = {
                    "title": p["title"],
                    "revid": revs[0]["revid"],
                    "url": f"https://{lang}.wikipedia.org/w/index.php?oldid={revs[0]['revid']}",
                    "content": revs[0]["slots"]["main"]["content"],
                }
            for asked, real in alias.items():
                if real in got:
                    out[asked] = got[real]
            time.sleep(PAUSE)
            if "continue" not in data:
                break
            cont = data["continue"]
    save(root, f"wiki/{lang}.json", out)
    print(lang, len(out), "/", len(titles))


def read_list(path: str) -> list[str]:
    with open(path, encoding="utf-8") as f:
        return [x.strip() for x in f if x.strip()]


def main() -> None:
    mode, root = sys.argv[1], sys.argv[2]
    if mode == "iso":
        iso(root)
    elif mode == "entities":
        entities(root, read_list(sys.argv[3]), sys.argv[4])
    elif mode == "pages":
        pages(root, sys.argv[3], read_list(sys.argv[4]))
    else:
        raise SystemExit(f"unknown mode {mode}")


if __name__ == "__main__":
    main()
