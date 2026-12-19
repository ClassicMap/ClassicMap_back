"""REPORT.md 에 넣을 표와 raw/pages.tsv 를 만든다.

표: 연주자별 늘고 준 수, 지우는 줄 상태, 상별 넣는 수.

사용: python3 -I tools/make_report.py <rebuild 폴더>  → scope.md, tables.md, raw/pages.tsv
"""

import glob
import json
import os
import sys
from collections import Counter
from typing import Any

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from awards_meta import AWARDS, GROUP_ORDER, MULTI_CATEGORY
from specs import SPECS


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def scope_table(ins: list[dict[str, Any]]) -> list[str]:
    """범위로 정한 상 목록: 목록 문서를 설정한 상 + 지운 줄을 연주자 문서로 다시 넣은 상."""
    pages: dict[str, list[str]] = {}
    for s in SPECS:
        page = f"{s.lang}: {s.title}"
        if page not in pages.setdefault(s.key, []):
            pages[s.key].append(page)
    n = Counter(r["key"] for r in ins)
    who: dict[str, set[int]] = {}
    for r in ins:
        who.setdefault(r["key"], set()).add(r["artist_id"])
    out = [
        "| 순서 | 상 | 영어 이름 | 종류 | 넣는 범위 | 근거 문서 | 넣는 줄 | 연주자 |",
        "|---:|---|---|---|---|---|---:|---:|",
    ]
    keys = [k for k in AWARDS if k in pages] + [k for k in AWARDS if k not in pages and n[k]]
    for k in sorted(keys, key=lambda k: GROUP_ORDER[k]):
        a = AWARDS[k]
        if k == "opernwelt":
            scope = "지운 줄의 연주자(페트렌코) 문서에 적힌 해 전부"
            src = "연주자 문서"
        elif k not in pages:
            scope = "지운 줄을 연주자 문서로 다시 확인한 것만"
            src = "연주자 문서"
        elif a.award_type == "Competition":
            scope = "순위 있는 입상 1~6위(공동 포함)"
            src = "<br>".join(pages[k])
        elif k in MULTI_CATEGORY:
            scope = "부문 전부(작곡가·프로듀서·엔지니어·레이블 몫 제외)"
            src = "<br>".join(pages[k])
        else:
            scope = "수상"
            src = "<br>".join(pages[k])
        kind = "콩쿠르" if a.award_type == "Competition" else "상"
        out.append(
            f"| {GROUP_ORDER[k]} | {a.name} | {a.name_en} | {kind} | {scope} | {src} | {n[k]} |"
            f" {len(who.get(k, set()))} |"
        )
    return out


def main() -> None:
    root = sys.argv[1]
    artists = {a["id"]: a for a in load(os.path.join(root, "artists.jsonl"))}
    rows = load(os.path.join(root, "awards.jsonl"))
    ins = load(os.path.join(root, "decisions", "insert.jsonl"))
    dels = load(os.path.join(root, "decisions", "delete.jsonl"))
    cands = load(os.path.join(root, "candidates.jsonl"))

    with open(os.path.join(root, "raw", "pages.tsv"), "w", encoding="utf-8") as f:
        f.write("lang\ttitle\trevid\turl\n")
        for p in sorted(glob.glob(os.path.join(root, "raw", "wiki", "*", "*.json"))):
            with open(p, encoding="utf-8") as g:
                r = json.load(g)
            lang = os.path.basename(os.path.dirname(p))
            f.write(f"{lang}\t{r['title']}\t{r['revid']}\t{r['url']}\n")

    now = Counter(r["artist_id"] for r in rows)
    lost = Counter(d["artist_id"] for d in dels)
    gain = Counter(r["artist_id"] for r in ins)
    out = [
        "### 연주자별 늘고 준 수",
        "",
        "| 연주자 | id | 지금 | 지움 | 넣음 | 뒤 |",
        "|---|---:|---:|---:|---:|---:|",
    ]
    ids = sorted(set(lost) | set(gain), key=lambda i: (-(gain[i] - lost[i]), artists[i]["name"]))
    for i in ids:
        out.append(
            f"| {artists[i]['name']} | {i} | {now[i]} | {lost[i]} | {gain[i]} |"
            f" {now[i] - lost[i] + gain[i]} |"
        )
    zero = [i for i in now if now[i] - lost[i] + gain[i] == 0]
    out += ["", f"수상 줄이 0이 되는 연주자: {len(zero)}명", ""]
    for i in sorted(zero):
        out.append(f"- {artists[i]['name']}(id {i})")
    out += [
        "",
        "### 지우는 줄",
        "",
        "| id | 연주자 | 해 | 상 | 순위 | QID | 결과 | 이유 |",
        "|---:|---|---|---|---|---|---|---|",
    ]
    reason = {
        r["id"]: r["reason"] for r in load(os.path.join(root, "decisions", "delete_reason.jsonl"))
    }
    for d in sorted(dels, key=lambda x: x["id"]):
        why = d.get("why") or reason[d["id"]]
        out.append(
            f"| {d['id']} | {d['artist']} | {d['year']} | {d['award_name']} |"
            f" {d['ranking'] or ''} |"
            f" {'있음' if d['has_qid'] else '없음'} | {d['state']} | {why} |"
        )
    ups = load(os.path.join(root, "decisions", "update.jsonl"))
    only_order = [u for u in ups if set(u["new"]) == {"display_order"}]
    out += [
        "",
        "### 남는 줄 표기 맞추기",
        "",
        f"고치는 줄 {len(ups)}개 가운데 {len(only_order)}개는 display_order 만 바뀝니다."
        " 나머지는 아래 표와 같습니다.",
        "",
        "| id | 연주자 | 바뀌는 칸 | 옛 값 | 새 값 |",
        "|---:|---|---|---|---|",
    ]
    for u in ups:
        if u in only_order:
            continue
        cols = [c for c in u["new"] if c != "display_order"]
        old = " / ".join(str(u["old"][c]) for c in cols)
        new = " / ".join(str(u["new"][c]) for c in cols)
        out.append(
            f"| {u['id']} | {artists[u['artist_id']]['name']} | {', '.join(cols)} | {old} | {new} |"
        )
    out += ["", "### 상별 넣는 줄", "", "| 상 | 줄 | 연주자 |", "|---|---:|---:|"]
    by: dict[str, set[int]] = {}
    for r in ins:
        by.setdefault(r["award_name"], set()).add(r["artist_id"])
    for name, n in Counter(r["award_name"] for r in ins).most_common():
        out.append(f"| {name} | {n} | {len(by[name])} |")
    out += ["", "### 후보 파일 이유별", "", "| 이유 | 줄 |", "|---|---:|"]
    for why, n in Counter(c["why"] for c in cands).most_common():
        out.append(f"| {why} | {n} |")
    with open(os.path.join(root, "scope.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(scope_table(ins)) + "\n")
    with open(os.path.join(root, "tables.md"), "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")
    print("artists changed", len(ids), "zero", len(zero))


if __name__ == "__main__":
    main()
