"""수상 줄마다 근거 후보를 모은다(스크립트 1차 대조).

1) 상 묶음의 목록 문서에서 연주자 이름이 든 단위(표 한 줄·목록 한 줄)와 그 해를 찾는다.
2) 연주자 위키백과 문서(영어·한국어, 위키데이터 sitelink 로 찾음)에서 상 낱말이 든 문장을 찾는다.
3) 1차 판정: 목록에서 같은 해에 이름이 나오면 auto_match, 다른 해에만 나오면 auto_year_diff,
   목록은 있는데 이름이 없으면 auto_not_in_list, 목록이 없으면 no_list.
   (순위·부문·후보 여부는 사람이 근거를 보고 확정한다 → manual.jsonl)

사용: python3.12 -I tools/evidence.py <출력 폴더>
"""

from __future__ import annotations

import json
import os
import re
import sys
from typing import Any

from common import hits, load_awards, load_page, name_variants, page_units, sitelinks
from groups import GRAMMY_CATEGORY, GRAMMY_PAGES, group_of, keywords_of, pages_of
from units import fold, plain


def bio_snippets(lang: str, title: str | None, kws: list[str]) -> tuple[str | None, list[str]]:
    if not title:
        return None, []
    p = load_page(lang, title)
    if not p:
        return None, []
    text = plain(p["content"])
    out: list[str] = []
    for kw in kws:
        for m in re.finditer(re.escape(fold(kw)), fold(text)):
            s = text[max(0, m.start() - 160) : m.end() + 200]
            if not any(s[100:200] in o for o in out):
                out.append(s.replace("\n", " "))
            if len(out) >= 6:
                break
    return p["url"], out


def row_year(r: dict[str, Any]) -> int | None:
    m = re.match(r"(\d{4})", r["year"] or "")
    return int(m.group(1)) if m else None


def main() -> None:
    out_dir = sys.argv[1]
    os.makedirs(out_dir, exist_ok=True)
    links = sitelinks()
    cache: dict[tuple[str, str], list[Any]] = {}
    results = []
    for r in load_awards():
        names = name_variants(r, links)
        pages = pages_of(r["award_name"])
        group = group_of(r["award_name"])
        if group == "grammy":
            cat = GRAMMY_CATEGORY.get(r["category"] or "")
            if cat:
                pages = [("en", p) for p in GRAMMY_PAGES[cat]] + [
                    ("en", p) for c, ps in GRAMMY_PAGES.items() if c != cat for p in ps
                ]
        units = []
        for lang, t in pages:
            if (lang, t) not in cache:
                cache[(lang, t)] = page_units(lang, t)
            units += cache[(lang, t)]
        found = hits(units, names) if units else []
        y = row_year(r)
        list_hits = [
            {"page": u.page, "url": u.url, "year": u.year, "role": u.role, "text": u.text[:260]}
            for u in found
        ]
        same = [h for h in list_hits if h["year"] == y]
        if group == "grammy":
            cat = GRAMMY_CATEGORY.get(r["category"] or "")
            cat_pages = set(GRAMMY_PAGES.get(cat, [])) if cat else set()
            same = [h for h in same if h["page"] in cat_pages and h["role"] == "winner"]
        if not pages:
            auto = "no_list"
        elif same:
            auto = "auto_match"
        elif list_hits:
            auto = "auto_year_diff"
        else:
            auto = "auto_not_in_list"
        qid = r.get("wikidata")
        sl = links.get(qid, {}) if qid else {}
        kws = keywords_of(r["award_name"])
        en_url, en_snips = bio_snippets("en", sl.get("enwiki"), kws)
        ko_url, ko_snips = bio_snippets("ko", sl.get("kowiki"), kws)
        results.append(
            {
                "id": r["id"],
                "group": group,
                "auto": auto,
                "names": names,
                "list_pages": [f"{lang}:{t}" for lang, t in pages],
                "list_hits": list_hits[:25],
                "same_year_hits": same[:5],
                "bio_en": {"url": en_url, "snippets": en_snips},
                "bio_ko": {"url": ko_url, "snippets": ko_snips},
            }
        )
    with open(os.path.join(out_dir, "evidence.jsonl"), "w", encoding="utf-8") as f:
        for x in results:
            f.write(json.dumps(x, ensure_ascii=False) + "\n")
    from collections import Counter

    print(Counter(x["auto"] for x in results))


if __name__ == "__main__":
    main()
