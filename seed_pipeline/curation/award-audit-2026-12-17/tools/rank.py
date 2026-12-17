"""콩쿠르 표에서 이름이 든 칸의 순서로 순위를 읽는다(1위·2위·3위 … 열 순서 표).

사용: python3.12 -I tools/rank.py <묶음 키,...>   → 줄마다 (해, 칸 순서, 문서, 칸 글) 출력
"""

from __future__ import annotations

import re
import sys

from common import hits, load_awards, name_variants, page_units, sitelinks
from groups import group_of, pages_of
from units import plain


def cell_rank(lines: list[str], names: list[str]) -> list[tuple[int, str]]:
    cells: list[str] = []
    for ln in lines:
        t = ln.strip()
        if not t or t.startswith("|-") or t.startswith("{|"):
            continue
        if t.startswith("!"):
            continue
        if t.startswith("|"):
            cells += [c for c in re.split(r"\|\|", t[1:])]
    out = []
    from units import fold

    for i, c in enumerate(cells, 1):
        pc = fold(plain(c))
        if any(fold(n) in pc for n in names):
            out.append((i, plain(c)[:80]))
    return out


def main() -> None:
    keys = sys.argv[1].split(",")
    links = sitelinks()
    for r in load_awards():
        if group_of(r["award_name"]) not in keys:
            continue
        names = name_variants(r, links)
        print(
            f"## {r['id']} {r['artist_name_en']} | {r['year']} | {r['award_name']}"
            f" | {r['category']} | {r['ranking']} | {r['notes']}"
        )
        for lang, t in pages_of(r["award_name"]):
            for u in hits(page_units(lang, t), names):
                print(f"   {u.year} cells={cell_rank(u.lines, names)} [{t[:40]}] {u.text[:110]}")


if __name__ == "__main__":
    main()
