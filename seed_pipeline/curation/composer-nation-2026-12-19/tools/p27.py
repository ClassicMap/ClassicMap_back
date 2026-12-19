# ruff: noqa: E501  (판정 인용·한국어 설명을 한 줄로 둔다)
"""위키데이터 P27(국적)을 작곡가·연주자 14명마다 정리한다.

award-nation-2026-12-19/tools/p27.py 와 같은 규칙이다.
- 사람(P31 Q5)만 후보를 만든다.
- P27 진술 가운데 deprecated 순위, 끝난 때(P582)가 붙은 것은 후보에서 뺀다.
  다만 작곡가는 끝난 해가 죽은 해와 같으면(죽어서 끝난 것) 끝난 것으로 보지 않는다(프랑크 프랑스 1890).
- 나라 항목은 현행 ISO 3166-1 alpha-2(award-nation-2026-12-19/iso3166_alpha2.json) 코드가 있고
  폐지(P576)가 없을 때만 코드로 바꾼다. 옛 국가(소련·러시아 제국·오스트리아 제국·프로이센 등)는 빠진다.
사용: python3 -I tools/p27.py <폴더> <award-nation 폴더>
  → p27_composers.jsonl(작곡가마다 P27 전부와 두 번째 국적 후보), p27_artists.jsonl(14명)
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


def country_codes(countries: dict[str, Any], iso: set[str]) -> dict[str, str]:
    code_of: dict[str, str] = {}
    for q, e in countries.items():
        claims = e.get("claims", {})
        if claims.get("P576"):
            continue
        for c in claims.get("P297", []):
            v = c.get("mainsnak", {}).get("datavalue", {}).get("value")
            if v in iso:
                code_of[q] = v
    return code_of


def end_years(c: dict[str, Any]) -> list[int]:
    years = []
    for q in c.get("qualifiers", {}).get("P582", []):
        t = q.get("datavalue", {}).get("value", {}).get("time")
        if isinstance(t, str):
            years.append(int(t[1:5]) * (-1 if t.startswith("-") else 1))
    return years


def p27_of(
    entity: dict[str, Any],
    countries: dict[str, Any],
    code_of: dict[str, str],
    death_year: int | None = None,
) -> list[dict[str, Any]]:
    out = []
    for c in entity.get("claims", {}).get("P27", []):
        cq = item_id(c) or ""
        ended = bool(c.get("qualifiers", {}).get("P582"))
        ends = end_years(c)
        ended_at_death = ended and death_year is not None and ends == [death_year]
        out.append(
            {
                "qid": cq,
                "label": countries.get(cq, {}).get("labels", {}).get("en", {}).get("value"),
                "code": code_of.get(cq),
                "rank": c.get("rank"),
                "ended": ended and not ended_at_death,
                "end_years": ends,
                "ended_at_death": ended_at_death,
            }
        )
    return out


def usable(p27: list[dict[str, Any]]) -> list[str]:
    return sorted(
        {p["code"] for p in p27 if p["code"] and p["rank"] != "deprecated" and not p["ended"]}
    )


def main() -> None:
    root, award = sys.argv[1], sys.argv[2]
    with open(os.path.join(award, "iso3166_alpha2.json"), encoding="utf-8") as f:
        iso = set(json.load(f)["codes"])
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    with open(os.path.join(root, "raw", "wd", "countries.json"), encoding="utf-8") as f:
        countries: dict[str, Any] = json.load(f)
    code_of = country_codes(countries, iso)

    with open(os.path.join(root, "raw", "wd", "composers.json"), encoding="utf-8") as f:
        people: dict[str, Any] = json.load(f)
    out = []
    for a in load(os.path.join(root, "composers.jsonl")):
        for q in a["wikidata"] or []:
            e = people.get(q, {})
            human = any(item_id(c) == "Q5" for c in e.get("claims", {}).get("P31", []))
            p27 = p27_of(e, countries, code_of, a["death_year"])
            legacy = nmap["map"].get(a["nationality"])
            extra = [c for c in usable(p27) if c != legacy] if human and legacy else []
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
                    "extra": extra,
                    "enwiki": sl.get("enwiki", {}).get("title"),
                    "kowiki": sl.get("kowiki", {}).get("title"),
                }
            )
    with open(os.path.join(root, "p27_composers.jsonl"), "w", encoding="utf-8") as f:
        for r in out:
            f.write(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n")
    print(
        "composers linked",
        len(out),
        "human",
        sum(r["human"] for r in out),
        "candidate composers",
        sum(bool(r["extra"]) for r in out),
        "pairs",
        sum(len(r["extra"]) for r in out),
    )

    with open(os.path.join(root, "raw", "wd", "artists.json"), encoding="utf-8") as f:
        artists: dict[str, Any] = json.load(f)
    rows = []
    for a in load(os.path.join(root, "artists.jsonl")):
        q = (a["wikidata"] or [None])[0]
        e = artists.get(q or "", {})
        p27 = p27_of(e, countries, code_of)
        sl = e.get("sitelinks", {})
        rows.append(
            {
                "id": a["id"],
                "name": a["name"],
                "english_name": a["english_name"],
                "nationality": a["nationality"],
                "nationalities": a["nationalities"],
                "qid": q,
                "p27": p27,
                "usable": usable(p27),
                "enwiki": sl.get("enwiki", {}).get("title"),
                "kowiki": sl.get("kowiki", {}).get("title"),
            }
        )
    with open(os.path.join(root, "p27_artists.jsonl"), "w", encoding="utf-8") as f:
        for r in rows:
            f.write(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n")
    print("artists", len(rows))


if __name__ == "__main__":
    main()
