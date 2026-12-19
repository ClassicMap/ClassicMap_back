"""QID 없는 연주자의 위키데이터 후보를 찾고 대조할 값을 받는다.

후보는 이름 검색(wbsearchentities)과 위키백과 문서 제목(en·ko)으로만 모은다. 확정은 하지 않는다.
확정은 사람이 생년·악기(단체 종류)·국적·문서 내용을 대조해 decisions/qid.jsonl 에 적는다.

- User-Agent 는 award-rebuild-2026-12-19/tools/wiki.py 와 같다. 요청 사이에 1.5초 쉰다.
- 받은 응답은 raw/wd/ 에 두고 SHA-256 을 raw/manifest.tsv 에 적는다.

사용: python3 -I tools/find_qid.py <폴더>  (폴더에 targets.jsonl 이 있어야 함)
targets.jsonl 의 extra_terms([[검색어, 언어], …])는 다른 로마자·원어 표기로 더 찾을 때 쓴다.
"""

import json
import os
import sys
import time
import urllib.parse
from typing import Any

sys.path.insert(
    0,
    os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "..", "award-rebuild-2026-12-19", "tools"
    ),
)
from wiki import PAUSE, fetch_qids, get_json, record_manifest

API = "https://www.wikidata.org/w/api.php"
# 대조에 쓰는 속성: 생년·창단(P569·P571), 국적·나라(P27·P17·P495), 직업·악기·종류(P106·P1303·P31)
REF_PROPS = ("P27", "P17", "P495", "P106", "P1303", "P31", "P19")


def search(term: str, lang: str) -> list[str]:
    params = {
        "action": "wbsearchentities",
        "search": term,
        "language": lang,
        "uselang": lang,
        "type": "item",
        "limit": "7",
        "format": "json",
    }
    data = get_json(API + "?" + urllib.parse.urlencode(params))
    time.sleep(PAUSE)
    return [str(x["id"]) for x in data.get("search", [])]


def entities(
    qids: list[str], props: str = "claims|labels|descriptions|sitelinks"
) -> dict[str, Any]:
    out: dict[str, Any] = {}
    for i in range(0, len(qids), 50):
        params = {
            "action": "wbgetentities",
            "ids": "|".join(qids[i : i + 50]),
            "props": props,
            "languages": "en|ko|ja|zh|ru|it|es|de|fr",
            "format": "json",
            "formatversion": "2",
        }
        data = get_json(API + "?" + urllib.parse.urlencode(params))
        out.update(data.get("entities", {}))
        time.sleep(PAUSE)
    return out


def save(root: str, name: str, data: Any) -> None:
    path = os.path.join(root, "raw", "wd", name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, sort_keys=True)
    record_manifest(os.path.join(root, "raw"), path)


def main() -> None:
    root = sys.argv[1]
    with open(os.path.join(root, "targets.jsonl"), encoding="utf-8") as f:
        targets = [json.loads(x) for x in f if x.strip()]
    cands: dict[str, dict[str, list[str]]] = {}
    for t in targets:
        found: dict[str, list[str]] = {}
        for term, lang in ((t["english_name"], "en"), (t["name"], "ko")):
            for q in search(term, lang):
                found.setdefault(q, []).append(f"search:{lang}:{term}")
        for term, lang in t.get("extra_terms", []):
            for q in search(term, lang):
                found.setdefault(q, []).append(f"search:{lang}:{term}")
        cands[str(t["id"])] = found
    for lang, key in (("en", "english_name"), ("ko", "name")):
        titles = sorted({t[key] for t in targets})
        for title, q in fetch_qids(lang, titles).items():
            for t in targets:
                if t[key] == title:
                    cands[str(t["id"])].setdefault(q, []).append(f"title:{lang}:{title}")
    save(root, "candidates_search.json", cands)
    qids = sorted({q for c in cands.values() for q in c})
    ents = entities(qids)
    save(root, "candidates.json", ents)
    refs: set[str] = set()
    for e in ents.values():
        for p in REF_PROPS:
            for c in e.get("claims", {}).get(p, []):
                v = c.get("mainsnak", {}).get("datavalue", {}).get("value")
                if isinstance(v, dict) and v.get("id"):
                    refs.add(str(v["id"]))
    save(root, "refs.json", entities(sorted(refs), "labels"))
    print("targets", len(targets), "candidates", len(qids), "refs", len(refs))


if __name__ == "__main__":
    main()
