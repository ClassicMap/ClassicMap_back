"""위키데이터 항목과 위키백과 문서(고정 판)를 받아 raw/ 에 둔다.

SHA-256 은 raw/manifest.tsv 에 적는다.

사용: python3 -I tools/fetch.py <이 폴더>
받은 파일은 신뢰하지 않는 데이터라 JSON 으로만 읽는다. 호출은 묶어서 보내고 사이에 쉰다.
"""

import hashlib
import json
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

USER_AGENT = "classicmap-mock/1.0 (design mock; low rate)"
PAUSE_SECONDS = 2.0

# artists.id → 위키데이터 QID
# (award-qid-fill-2026-12-19/decisions/qid.jsonl 확정 8명. 악단 QID 는 따로)
PEOPLE: dict[int, str] = {
    192: "Q23829586",
    193: "Q9298953",
    195: "Q113490321",
    221: "Q1659273",
    229: "Q17160446",
    230: "Q108915116",
    244: "Q85984134",
    313: "Q20635115",
}
ORCHESTRA_QIDS = ["Q1328398", "Q181410"]
WIKIS = ["en", "ko"]


def get_json(url: str, params: dict[str, str]) -> Any:
    query = urllib.parse.urlencode(params)
    request = urllib.request.Request(f"{url}?{query}", headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(request, timeout=60) as response:
        body = response.read()
    time.sleep(PAUSE_SECONDS)
    return json.loads(body)


def save(root: Path, rel: str, data: Any, manifest: list[tuple[str, str]]) -> None:
    path = root / "raw" / rel
    path.parent.mkdir(parents=True, exist_ok=True)
    raw = json.dumps(data, ensure_ascii=False, sort_keys=True, indent=1).encode("utf-8")
    path.write_bytes(raw)
    manifest.append((hashlib.sha256(raw).hexdigest(), rel))


def main() -> None:
    root = Path(sys.argv[1]).resolve()
    manifest: list[tuple[str, str]] = []
    wikidata = "https://www.wikidata.org/w/api.php"

    ids = list(PEOPLE.values()) + ORCHESTRA_QIDS
    entities = get_json(
        wikidata,
        {
            "action": "wbgetentities",
            "ids": "|".join(ids),
            "props": "labels|claims|sitelinks/urls",
            "languages": "en|ko|it",
            "format": "json",
        },
    )["entities"]
    save(root, "wd/entities.json", entities, manifest)

    # 국적(P27) 값 항목의 이름
    countries: set[str] = set()
    for entity in entities.values():
        for claim in entity.get("claims", {}).get("P27", []):
            value = claim["mainsnak"].get("datavalue", {}).get("value", {})
            if "id" in value:
                countries.add(value["id"])
    country_labels = get_json(
        wikidata,
        {
            "action": "wbgetentities",
            "ids": "|".join(sorted(countries)),
            "props": "labels",
            "languages": "en|ko",
            "format": "json",
        },
    )["entities"]
    save(root, "wd/countries.json", country_labels, manifest)

    # 위키백과 문서: 사이트 링크가 있는 사람 문서와 악단 문서를 위키마다 한 번에 받는다
    for wiki in [*WIKIS, "it"]:
        titles = [
            entity["sitelinks"][f"{wiki}wiki"]["title"]
            for qid, entity in entities.items()
            if f"{wiki}wiki" in entity.get("sitelinks", {})
            and (wiki != "it" or qid in ORCHESTRA_QIDS)
        ]
        if not titles:
            continue
        pages = get_json(
            f"https://{wiki}.wikipedia.org/w/api.php",
            {
                "action": "query",
                "prop": "revisions",
                "rvprop": "ids|timestamp|content",
                "rvslots": "main",
                "titles": "|".join(titles),
                "redirects": "1",
                "format": "json",
                "formatversion": "2",
            },
        )
        save(root, f"wiki/{wiki}.json", pages, manifest)

    lines = [f"{sha}\t{rel}" for sha, rel in sorted(manifest, key=lambda x: x[1])]
    (root / "raw" / "manifest.tsv").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"받은 파일 {len(manifest)}개")


if __name__ == "__main__":
    main()
