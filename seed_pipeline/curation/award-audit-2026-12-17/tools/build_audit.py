"""evidence.jsonl(스크립트 1차 대조) + decisions/*.jsonl(사람·AI 확인)을 합쳐 audit.jsonl 을 만든다.

decision 의 ev 는 근거 위치다. 이 도구가 받은 원문에서 그 글이 정말 있는지 다시 찾고,
있으면 고정 링크(oldid)와 원문 한 줄을 채운다. 못 찾으면 실패한다(근거를 지어내지 못하게).
  ["en", "<목록 문서 제목>", <해 또는 null>, "<원문에 있는 글>"]   목록 문서의 단위
  ["bio-en" | "bio-ko", null, null, "<원문에 있는 글>"]            그 연주자의 위키백과 문서
  ["url", "<공식 페이지 URL>", null, "<그 페이지에서 읽은 글>"]      공식 사이트(손으로 읽음)
  null                                                               근거 문서 없음(unverifiable)

사용: python3.12 -I tools/build_audit.py
"""

from __future__ import annotations

import glob
import json
import os
import re
from typing import Any

from common import BASE, load_awards, load_page, page_units, sitelinks
from units import fold, plain

STATUSES = {"match", "mismatch", "not_found", "unverifiable"}


def find_in_units(lang: str, title: str, year: int | None, needle: str) -> tuple[str, str]:
    p = load_page(lang, title)
    if not p:
        raise SystemExit(f"page not fetched: {lang}:{title}")
    key = fold(needle)
    for u in page_units(lang, title):
        if (year is None or u.year == year) and key in fold(u.text):
            return u.url, quote(u.text, needle)
    raise SystemExit(f"evidence not found: {lang}:{title} {year} {needle!r}")


def find_in_bio(
    lang: str, row: dict[str, Any], links: dict[str, Any], needle: str
) -> tuple[str, str]:
    qid = row.get("wikidata")
    title = links.get(qid, {}).get(f"{lang}wiki") if qid else None
    if not title:
        raise SystemExit(f"no {lang} bio for row {row['id']}")
    p = load_page(lang, title)
    if not p:
        raise SystemExit(f"bio not fetched: {lang}:{title}")
    text = plain(p["content"])
    if fold(needle) not in fold(text):
        # 각주(<ref>) 안의 글은 plain() 에서 빠지므로
        # 링크·굵게 표시만 걷어 낸 원문에서 한 번 더 찾는다
        raw = (
            re.sub(r"\[\[(?:[^|\]]*\|)?|\]\]", "", p["content"])
            .replace("'''", "")
            .replace("''", "")
        )
        text = re.sub(r"\s+", " ", raw)
    if fold(needle) not in fold(text):
        raise SystemExit(f"bio evidence not found: row {row['id']} {needle!r}")
    return p["url"], quote(text, needle)


def quote(text: str, needle: str) -> str:
    i = fold(text).find(fold(needle))
    start = max(0, i - 120)
    s = text[start : i + len(needle) + 160]
    s = re.sub(r"\{\{smalldiv\|.*", "", s)
    return re.sub(r"\s+", " ", s).strip()


def write_pages_index() -> None:
    """받은 위키 문서의 고정판(revid) 목록.

    원문은 저장소에 넣지 않고 이 목록으로 다시 받을 수 있게 한다.
    """
    lines = []
    for path in sorted(glob.glob(os.path.join(BASE, "raw", "wiki", "*", "*.json"))):
        with open(path, encoding="utf-8") as f:
            p = json.load(f)
        lang = os.path.basename(os.path.dirname(path))
        lines.append(f"{lang}\t{p['title']}\t{p['revid']}\t{p['url']}")
    with open(os.path.join(BASE, "raw", "pages.tsv"), "w", encoding="utf-8") as f:
        f.write("lang\ttitle\trevid\turl\n" + "\n".join(lines) + "\n")


def main() -> None:
    links = sitelinks()
    rows = {r["id"]: r for r in load_awards()}
    auto = {}
    with open(os.path.join(BASE, "work", "evidence.jsonl"), encoding="utf-8") as f:
        for line in f:
            e = json.loads(line)
            auto[e["id"]] = e
    decisions: dict[int, dict[str, Any]] = {}
    for path in sorted(glob.glob(os.path.join(BASE, "decisions", "*.jsonl"))):
        with open(path, encoding="utf-8") as f:
            for n, line in enumerate(f, 1):
                if not line.strip():
                    continue
                d = json.loads(line)
                if d["id"] in decisions:
                    raise SystemExit(f"duplicate decision {d['id']} in {path}:{n}")
                if d["status"] not in STATUSES:
                    raise SystemExit(f"bad status {d}")
                d["_file"] = os.path.basename(path)
                decisions[d["id"]] = d
    out = []
    for rid in sorted(rows):
        r = rows[rid]
        d = decisions.get(rid)
        e = auto[rid]
        rec = {
            "id": rid,
            "artist_id": r["artist_id"],
            "artist": r["artist_name"],
            "artist_en": r["artist_name_en"],
            "year": r["year"],
            "award_name": r["award_name"],
            "category": r["category"],
            "ranking": r["ranking"],
            "notes": r["notes"],
            "group": e["group"],
            "auto": e["auto"],
        }
        if not d:
            rec.update({"status": "pending", "checked_by": "script"})
            out.append(rec)
            continue
        ev = d.get("ev")
        url, q, tier = None, None, None
        if ev:
            kind = ev[0]
            if kind in ("en", "de", "fr", "ko", "ru"):
                url, q = find_in_units(kind, ev[1], ev[2], ev[3])
                tier = "wikipedia_list"
            elif kind.startswith("bio-"):
                url, q = find_in_bio(kind[4:], r, links, ev[3])
                tier = "artist_bio"
            elif kind == "url":
                url, q, tier = ev[1], ev[3], d.get("tier", "official")
            else:
                raise SystemExit(f"bad ev kind {ev}")
        rec.update(
            {
                "status": d["status"],
                "fix": d.get("fix"),
                "flags": d.get("flags", []),
                "evidence_url": url,
                "evidence_quote": q,
                "source_tier": tier,
                "checked_by": "script+manual"
                if e["auto"] == "auto_match" and d["status"] == "match"
                else "manual",
                "note": d.get("note"),
            }
        )
        out.append(rec)
    with open(os.path.join(BASE, "audit.jsonl"), "w", encoding="utf-8") as f:
        for rec in out:
            f.write(json.dumps(rec, ensure_ascii=False) + "\n")
    assert {x["id"] for x in out} == set(rows), "audit ids differ from awards ids"
    write_pages_index()
    from collections import Counter

    print(len(out), Counter(x["status"] for x in out))


if __name__ == "__main__":
    main()
