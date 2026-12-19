"""위키데이터 P27(국적)에서 지금 대표 국적이 아닌 현대 국가를 뽑아 두 번째 국적 후보를 만든다.

- 사람(P31 Q5)만. 악단·단체는 뺀다.
- P27 진술 가운데 deprecated 순위, 끝난 때(P582)가 붙은 것은 뺀다.
- 나라 항목은 현행 ISO 3166-1 alpha-2(iso3166_alpha2.json) 코드가 있고
  폐지(P576)가 없을 때만 코드로 바꾼다.
  옛 국가(소련·러시아 제국·오스트리아 제국 등)는 여기서 빠진다.
사용: python3 -I tools/p27.py <폴더>  → p27.jsonl(연주자마다 P27 전부와 판정 재료)
"""

import json
import os
import sys
from typing import Any


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def item_id(c: dict[str, Any]) -> str | None:
    v = c.get("mainsnak", {}).get("datavalue", {}).get("value")
    return v.get("id") if isinstance(v, dict) else None


def main() -> None:
    root = sys.argv[1]
    with open(os.path.join(root, "iso3166_alpha2.json"), encoding="utf-8") as f:
        iso = set(json.load(f)["codes"])
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    with open(os.path.join(root, "raw", "wd", "artists.json"), encoding="utf-8") as f:
        people: dict[str, Any] = json.load(f)
    with open(os.path.join(root, "raw", "wd", "countries.json"), encoding="utf-8") as f:
        countries: dict[str, Any] = json.load(f)

    code_of: dict[str, str] = {}
    for q, e in countries.items():
        claims = e.get("claims", {})
        if claims.get("P576"):
            continue
        for c in claims.get("P297", []):
            v = c.get("mainsnak", {}).get("datavalue", {}).get("value")
            if v in iso:
                code_of[q] = v

    out = []
    for a in load(os.path.join(root, "artists.jsonl")):
        for q in a["wikidata"] or []:
            e = people.get(q, {})
            claims = e.get("claims", {})
            human = any(item_id(c) == "Q5" for c in claims.get("P31", []))
            p27 = []
            for c in claims.get("P27", []):
                cq = item_id(c)
                p27.append(
                    {
                        "qid": cq,
                        "label": countries.get(cq or "", {})
                        .get("labels", {})
                        .get("en", {})
                        .get("value"),
                        "code": code_of.get(cq or ""),
                        "rank": c.get("rank"),
                        "ended": bool(c.get("qualifiers", {}).get("P582")),
                    }
                )
            legacy = nmap["map"].get(a["nationality"])
            usable = sorted(
                {
                    p["code"]
                    for p in p27
                    if p["code"] and p["rank"] != "deprecated" and not p["ended"]
                }
            )
            extra = [c for c in usable if c != legacy]
            sl = e.get("sitelinks", {})
            out.append(
                {
                    "id": a["id"],
                    "name": a["name"],
                    "english_name": a["english_name"],
                    "nationality": a["nationality"],
                    "legacy_code": legacy,
                    "slash_rest": nmap["slash_rest"].get(a["nationality"]),
                    "qid": q,
                    "human": human,
                    "hidden": bool(a["hidden_reason"]),
                    "p27": p27,
                    "extra": extra if human else [],
                    "enwiki": sl.get("enwiki", {}).get("title"),
                    "kowiki": sl.get("kowiki", {}).get("title"),
                }
            )
    with open(os.path.join(root, "p27.jsonl"), "w", encoding="utf-8") as f:
        for r in out:
            f.write(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n")
    cand = [r for r in out if r["extra"]]
    print("linked", len(out), "human", sum(r["human"] for r in out), "candidates", len(cand))


if __name__ == "__main__":
    main()
