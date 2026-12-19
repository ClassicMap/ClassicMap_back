"""운영 수상 줄마다 category_en(원문 영어 부문)을 정한다.

1) 재구축(#208)·QID 채우기(#209)가 넣은 줄: 고친 build.py 를 저장된 found.jsonl 로 다시 돌린
   insert.jsonl(category_en 포함)과 (연주자, 상 이름, 해, 부문, notes, 근거 URL)이
   정확히 1:1 로 맞는 줄.
2) 그 밖의 줄(재구축 전부터 남은 줄):
   - 부문이 비었으면 NULL.
   - 부문에 한글이 없고 원문이 영어가 아닌 상(에코·오푸스·빅투아르)이 아니면 같은 값.
     다만 영어가 아닌 낱말(NOT_ENGLISH, 독일어 「Kammersängerin」)은 NULL.
   - 한글 부문이면 같은 연주자·상·해·부문으로 뽑힌 원문 줄(found, 겹침이라 넣지 않은 것)의 영어가
     하나로 정해질 때만 그 값.
   - 그래미 한국어 부문이 원문 문서 하나에서만 나오면
     (GRAMMY_PAGES 에서 그 한국어로 가는 문서가 하나)
     그 문서 제목의 부문. 실내악(문서 둘)·기악 솔로 퍼포먼스(문서 셋)는 여기서 정하지 않는다.
   - 나머지는 NULL.
사용: python3 -I tools/category_en_fill.py <이 폴더> <award-rebuild 폴더>
      <새 build 산출 #208 폴더> <새 build 산출 #209 폴더>
  → decisions/category_en.jsonl
"""

import collections
import json
import os
import sys
from typing import Any

# 한글은 없지만 영어가 아닌 부문 값
NOT_ENGLISH = {"Kammersängerin"}


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def main() -> None:
    root, rebuild, new208, new209 = sys.argv[1:5]
    sys.path.insert(0, os.path.join(rebuild, "tools"))
    # award-rebuild 도구를 경로로 불러온다(폴더마다 따로 검사하는 curation 스크립트)
    from awards_meta import category_ko  # type: ignore[import-not-found,unused-ignore]
    from build import key_of_name  # type: ignore[import-not-found]
    from category_en import (  # type: ignore[import-not-found]
        GRAMMY_PREFIX,
        HANGUL,
        NON_ENGLISH_SOURCE,
        category_en,
    )
    from specs import GRAMMY_PAGES  # type: ignore[import-not-found]

    grammy_pages: dict[str, set[str]] = collections.defaultdict(set)
    for title, ko in GRAMMY_PAGES:
        grammy_pages[ko].add(title)

    prod = load(os.path.join(root, "awards.jsonl"))
    inserts = []
    for folder, tag in ((new208, "208"), (new209, "209")):
        for r in load(os.path.join(folder, "decisions", "insert.jsonl")):
            inserts.append({**r, "batch": tag})

    def ident(r: dict[str, Any]) -> tuple[Any, ...]:
        return (
            r["artist_id"],
            r["award_name"],
            str(r["year"]),
            r["category"],
            r["notes"],
            r["evidence_url"],
        )

    by_ident: dict[tuple[Any, ...], list[dict[str, Any]]] = collections.defaultdict(list)
    for r in inserts:
        by_ident[ident(r)].append(r)
    prod_count = collections.Counter(ident(r) for r in prod)

    # 넣지 않은(겹침) 원문 줄까지: (연주자, 상 키, 해, 한국어 부문) → 영어 후보
    found_en: dict[tuple[Any, ...], set[str | None]] = collections.defaultdict(set)
    found_src: dict[tuple[Any, ...], list[str]] = collections.defaultdict(list)
    for folder in (new208, new209):
        rows = load(os.path.join(folder, "found.jsonl"))
        art = os.path.join(folder, "decisions", "article.jsonl")
        rows += load(art) if os.path.exists(art) else []
        for f in rows:
            if f.get("year") is None:
                continue
            k = (f["artist_id"], f["key"], str(f["year"]), category_ko(f["key"], f.get("category")))
            found_en[k].add(category_en(f["key"], f.get("category"), f.get("page")))
            found_src[k].append(f["url"])

    out = []
    for r in prod:
        key = key_of_name(r["award_name"])
        if key == "grammy" and "평생" in (r["category"] or ""):
            key = "grammy_lifetime"
        en: str | None = None
        rule: str
        evidence: str | None = None
        hit = by_ident.get(ident(r), [])
        if len(hit) == 1 and prod_count[ident(r)] == 1:
            en = hit[0]["category_en"]
            rule = f"insert_{hit[0]['batch']}"
            evidence = hit[0]["evidence_url"]
        elif hit:
            raise SystemExit(f"1:1 이 아님: {r['id']} {ident(r)}")
        elif r["category"] is None:
            rule = "no_category"
        elif r["category"] in NOT_ENGLISH:
            rule = "not_english_word"
        elif not HANGUL.search(r["category"]) and key not in NON_ENGLISH_SOURCE:
            en = r["category"].replace("\u2019", "'")
            rule = "already_english"
            evidence = r["evidence_url"]
        else:
            k = (r["artist_id"], key, r["year"], r["category"])
            cands = found_en.get(k, set())
            if len(cands) == 1 and None not in cands:
                en = next(iter(cands))
                rule = "kept_matched_found"
                evidence = found_src[k][0]
            elif key == "grammy" and len(grammy_pages.get(r["category"], set())) == 1:
                en = next(iter(grammy_pages[r["category"]]))
                rule = "kept_grammy_single_page"
                evidence = "https://en.wikipedia.org/wiki/" + (GRAMMY_PREFIX + en).replace(" ", "_")
            else:
                rule = "kept_no_source" if not cands else "kept_ambiguous_or_none"
        out.append(
            {
                "id": r["id"],
                "artist_id": r["artist_id"],
                "award_name": r["award_name"],
                "key": key,
                "year": r["year"],
                "category": r["category"],
                "category_en": en,
                "rule": rule,
                "evidence_url": evidence,
            }
        )
    with open(os.path.join(root, "decisions", "category_en.jsonl"), "w", encoding="utf-8") as fh:
        for x in out:
            fh.write(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n")
    c = collections.Counter((x["rule"], x["category_en"] is not None) for x in out)
    for rule_filled, n in sorted(c.items()):
        print(rule_filled, n)
    print("filled", sum(x["category_en"] is not None for x in out), "of", len(out))


if __name__ == "__main__":
    main()
