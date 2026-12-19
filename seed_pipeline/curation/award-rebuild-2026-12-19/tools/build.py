"""뽑은 수상(found.jsonl)을 기존 줄과 맞춰 넣을 줄·후보·지울 줄로 나눈다.

- 넣을 줄: 범위(SCOPE) 안이고, 근거 있는 기존 줄과
  (연주자, 상 묶음, 해[, 그래미 부문])가 겹치지 않는 것.
- 후보: 범위 밖, 해가 1년 어긋나 겹칠 수 있는 것, 요약 줄이 있는 연주자, 위키데이터에만 있는 것.
- 지울 줄: 지금 evidence_url 이 비어 있는 줄 전부. 줄마다 새 줄로 다시 들어오는지 적는다.

사용: python3 -I tools/build.py <rebuild 폴더> <found.jsonl> <miss.jsonl>
  → decisions/insert.jsonl, decisions/delete.jsonl, candidates.jsonl, summary.json
"""

import json
import os
import re
import sys
from collections import defaultdict
from typing import Any

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from awards_meta import (
    AWARDS,
    GROUP_ORDER,
    MULTI_CATEGORY,
    OTHER_CANON,
    OTHER_ORDER_START,
    RANK_IN_NAME,
    SUMMARY_NAMES,
    category_ko,
    kept_category,
)
from category_en import category_en
from specs import SPECS

VERIFIED_AT = "2026-12-19"
SOURCE = "Wikipedia list"

# 그래미 기존 부문 표기 → 부문 묶음(같은 해·같은 묶음이면 같은 수상)
GRAMMY_SUB = {
    "최우수 기악 솔로": "solo",
    "최우수 기악 솔로 퍼포먼스": "solo",
    "최우수 클래식 기악 솔로": "solo",
    "최우수 실내악 퍼포먼스": "chamber",
    "최우수 오케스트라 퍼포먼스": "orchestral",
    "최우수 오페라 레코딩": "opera",
    "최우수 클래식 보컬 솔로": "vocal",
    "최우수 클래식 솔로 보컬": "vocal",
    "최우수 클래식 솔로 보컬 앨범": "vocal",
    "최우수 합창 퍼포먼스": "choral",
    "최우수 클래식 앨범": "album",
}

# 범위: 묶음 키 → 넣을 부문 판정. None 이면 그 묶음 전부.
# 12/19 사용자 결정(「다 넣고 화면에서 묶기」)으로 음반상도 부문 전부 넣는다.
SCOPE: dict[str, re.Pattern[str] | None] = {k: None for k in AWARDS}

# notes 에 남으면 안 되는 것: 위키 틀·링크·굵게, HTML 태그·글자 이름, 칸 안 가로줄·목록 머리,
# 전체를 감싼 따옴표, 그라모폰 「; 독주자 - solo」 꼬리. 시험 스크립트 SQL 정규식과 같다.
NOTE_JUNK = re.compile(
    r"\{\{|\}\}|\[\[|\]\]|''|<[a-zA-Z/]|&[a-zA-Z]+;|&#\d+;|----|^\s*\*|"
    r'^"[^"]*"$|^\u201c[^\u201c\u201d]*\u201d$|[\u2013-]\s*solo(?:ists?)?\s*$'
)

RANK_ORDER = [
    "Grand Prix",
    "1st",
    "Gold",
    "Winner",
    "Recipient",
    "2nd",
    "Silver",
    "3rd",
    "Bronze",
    "4th",
    "5th",
    "6th",
]


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def years_of(s: str | None) -> list[int]:
    return [int(y) for y in re.findall(r"(?<!\d)(1[89]\d\d|20[0-3]\d)(?!\d)", s or "")]


def rank_pos(r: str | None) -> int:
    for i, k in enumerate(RANK_ORDER):
        if r and r.startswith(k):
            return i
    return len(RANK_ORDER)


def key_of_name(name: str) -> str | None:
    if name in SUMMARY_NAMES:
        return SUMMARY_NAMES[name]
    for k, a in AWARDS.items():
        if name == a.name or name in a.aliases:
            return k
    return None


def sub_of(key: str, category: str | None) -> str | None:
    if key == "grammy":
        return GRAMMY_SUB.get(category or "")
    return None


# 위키데이터 상 항목 → 묶음 키를 정할 때 쓰는 영어 위키백과 제목(설정 문서 제목 외)
EXTRA_TITLES = {
    "Grammy Awards": "grammy",
    "International Tchaikovsky Competition": "tchaikovsky",
    "Queen Elisabeth Competition": "qe",
    "Van Cliburn International Piano Competition": "cliburn",
    "International Chopin Piano Competition": "chopin",
    "Herbert von Karajan Music Prize": "karajan",
    "ARD International Music Competition": "ard",
}


def claim_id(c: dict[str, Any]) -> str | None:
    v = c.get("mainsnak", {}).get("datavalue", {}).get("value", {})
    return v.get("id") if isinstance(v, dict) else None


def wikidata_awards(root: str) -> list[tuple[int, str, int | None, str]]:
    """(artist_id, 묶음 키, 해, 상 항목 QID).

    상 항목은 제목이나 상위 항목(P279·P361·P31) 제목으로 묶음에 잇는다.
    """
    with open(os.path.join(root, "raw", "wd", "awards.json"), encoding="utf-8") as f:
        items: dict[str, Any] = json.load(f)
    with open(os.path.join(root, "raw", "wd", "artists.json"), encoding="utf-8") as f:
        people: dict[str, Any] = json.load(f)
    t2k = {s.title: s.key for s in SPECS if s.lang == "en"} | EXTRA_TITLES

    def title(q: str | None) -> str | None:
        t: str | None = items.get(q or "", {}).get("sitelinks", {}).get("enwiki", {}).get("title")
        return t

    q2k: dict[str, str] = {}
    for q, e in items.items():
        t = title(q)
        if t in t2k:
            q2k[q] = t2k[t]
            continue
        for prop in ("P279", "P361", "P31"):
            for c in e.get("claims", {}).get(prop, []):
                pt = title(claim_id(c))
                if pt in t2k:
                    q2k[q] = t2k[pt]
    qid_artist = {
        q: a["id"]
        for a in load(os.path.join(root, "artists.jsonl"))
        if not a["hidden_reason"]
        for q in a["wikidata"] or []
    }
    out: list[tuple[int, str, int | None, str]] = []
    for q, e in people.items():
        if q not in qid_artist:
            continue
        for c in e.get("claims", {}).get("P166", []):
            v = claim_id(c)
            if v not in q2k:
                continue
            year = None
            for t in c.get("qualifiers", {}).get("P585", []):
                tv = t.get("datavalue", {}).get("value", {}).get("time", "")
                m = re.match(r"^[+]?(\d{4})", tv)
                if m:
                    year = int(m.group(1))
            out.append((qid_artist[q], q2k[v], year, v))
    return out


UPDATE_COLS = (
    "award_name",
    "award_name_en",
    "award_type",
    "organization",
    "category",
    "ranking",
    "display_order",
    "notes",
)
# 이름에 부문을 붙여 적은 기존 줄: 이름을 맞추면서 부문을 부문 칸으로 옮긴다
NAME_CATEGORY = {"인터내셔널 오페라 어워드 독자상": "Readers' Award"}


# 출처 없는 일반 문구(수상 내용이 아닌 꾸밈말)는 notes 에서 비운다
GENERIC_NOTES = {"다수 수상 경력 보유", "북유럽 최고 음악상", "Gilmore Young Artist Award"}


def clean_note(note: str | None) -> str | None:
    """글자·숫자가 하나도 없는 notes(목록 표 빈 칸의 「—」·「-」 등)는 NULL 로 둔다.

    202612190006 이 운영의 「—」 3줄을 비웠다. 다시 돌려도 같은 값이 들어가지 않게 한다.
    """
    if note is None or not any(ch.isalnum() for ch in note):
        return None
    return note


def normalize_kept(
    kept: list[dict[str, Any]],
    single_cat: dict[str, str | None],
    notes_drop: set[int],
) -> list[dict[str, Any]]:
    """남는 줄의 상 표기를 맞춘다(화면에서 상별로 묶으려고).

    바꾸는 칸: 상 이름·영어 이름·종류·주최·display_order, 이름에 순위가 붙어 있고 순위 칸이
    빈 줄의 순위, 새 줄과 표기가 다른 부문(`KEPT_CATEGORY`). 해·근거·notes 는 건드리지 않는다.
    요약 줄(「그래미 총 25회」)은 이름을 그대로 두고 묶음 순서만 맞춘다.
    """
    other_names: set[str] = set()
    canon_key: dict[int, str] = {}
    canon_of: dict[int, tuple[str, str | None, str | None, str | None, int | None]] = {}
    for r in kept:
        k = key_of_name(r["award_name"])
        if k == "grammy" and "평생" in (r["category"] or ""):
            k = "grammy_lifetime"
        if k:
            canon_key[r["id"]] = k
        if k and r["award_name"] in SUMMARY_NAMES:
            canon_of[r["id"]] = (
                r["award_name"],
                r["award_name_en"],
                r["award_type"],
                r["organization"],
                # 요약 줄은 그 상 묶음 바로 뒤, 요약 문구마다 하나씩
                GROUP_ORDER[k] + 1 + sorted(SUMMARY_NAMES).index(r["award_name"]),
            )
        elif k:
            a = AWARDS[k]
            canon_of[r["id"]] = (a.name, a.name_en, a.award_type, a.organization, GROUP_ORDER[k])
        elif r["award_name"] in OTHER_CANON:
            other_names.add(OTHER_CANON[r["award_name"]][0])
        else:
            other_names.add(r["award_name"])
    # 묶음 키 없는 상: 콩쿠르 → 상 → 훈장, 같은 종류 안에서는 이름순
    kind_rank = {"Competition": 0, "Honor": 2}

    def kind_of(name: str) -> int:
        for r in kept:
            canon = OTHER_CANON.get(r["award_name"], (r["award_name"], "", r["award_type"], ""))
            if canon[0] == name:
                return kind_rank.get(canon[2] or "", 1)
        return 1

    other_order = {
        name: OTHER_ORDER_START + i * 10
        for i, name in enumerate(sorted(other_names, key=lambda n: (kind_of(n), n)))
    }
    out: list[dict[str, Any]] = []
    for r in kept:
        if r["id"] in canon_of:
            name, en, kind, org, order = canon_of[r["id"]]
        else:
            name, en, kind, org = OTHER_CANON.get(
                r["award_name"],
                (r["award_name"], r["award_name_en"], r["award_type"], r["organization"]),
            )
            order = other_order[name]
        ranking = r["ranking"]
        if ranking is None:
            for rx, rank in RANK_IN_NAME:
                if re.search(rx, r["award_name"]):
                    ranking = rank
        new = {
            "award_name": name,
            "award_name_en": en,
            "award_type": kind,
            "organization": org,
            "category": NAME_CATEGORY.get(
                r["award_name"], kept_category(canon_key.get(r["id"]), r["year"], r["category"])
            ),
            "notes": None
            if r["notes"] in GENERIC_NOTES or r["id"] in notes_drop
            else clean_note(r["notes"]),
            "ranking": ranking,
            "display_order": order,
        }
        k = canon_key.get(r["id"])
        if k in single_cat:
            new["category"] = single_cat[k]
        changed = {c: new[c] for c in UPDATE_COLS if new[c] != r[c]}
        if changed:
            out.append(
                {
                    "id": r["id"],
                    "artist_id": r["artist_id"],
                    "old": {c: r[c] for c in changed},
                    "new": changed,
                }
            )
    return out


def main() -> None:
    root, found_path, miss_path = sys.argv[1], sys.argv[2], sys.argv[3]
    artists = {a["id"]: a for a in load(os.path.join(root, "artists.jsonl"))}
    rows = load(os.path.join(root, "awards.jsonl"))
    found = load(found_path)

    # 목록 문서에 없는 수상 중 연주자 문서에 해·상 이름이 한 문장에 적힌 것(손으로 고름)
    article_path = os.path.join(root, "decisions", "article.jsonl")
    for a in load(article_path) if os.path.exists(article_path) else []:
        found.append({**a, "source": "Wikipedia article"})

    # 목록에서 링크로 이었지만 원문을 보면 그 연주자 수상이 아닌 것(손으로 확인, 이유 적음)
    exclude_path = os.path.join(root, "decisions", "exclude.jsonl")
    excluded = {
        (e["artist_id"], e["key"], e["year"], e["page"]): e["why"]
        for e in (load(exclude_path) if os.path.exists(exclude_path) else [])
    }

    # 근거는 있지만 지우기로 한 줄(후보 줄로 확인된 것, 여러 해를 한 줄에 적은 요약 줄)
    kept_del_path = os.path.join(root, "decisions", "delete_kept.jsonl")
    kept_del = {
        d["id"]: d["why"] for d in (load(kept_del_path) if os.path.exists(kept_del_path) else [])
    }
    kept = [r for r in rows if r["evidence_url"] and r["id"] not in kept_del]
    kept_rows: dict[tuple[int, str], list[dict[str, Any]]] = defaultdict(list)
    for r in kept:
        k = key_of_name(r["award_name"])
        if k == "grammy" and "평생" in (r["category"] or ""):
            k = "grammy_lifetime"
        if k:
            # 부문 비교는 맞춘 뒤 표기로(「올해의 젊은 아티스트」→「올해의 신인」 등)
            norm = {**r, "category": kept_category(k, r["year"], r["category"])}
            kept_rows[(r["artist_id"], k)].append(norm)
    # 남는 줄과 같은 해인데 부문 표기가 다른 새 줄: 손으로 대조한 판정(insert | dup)
    same_path = os.path.join(root, "decisions", "same_year.jsonl")
    same_year = {
        (d["artist_id"], d["key"], d["year"], d["category_src"], d.get("note")): d["verdict"]
        for d in (load(same_path) if os.path.exists(same_path) else [])
    }
    doomed = [r for r in rows if not r["evidence_url"] or r["id"] in kept_del]

    # 기존 근거 있는 줄의 (연주자, 묶음) → [(해들, 부문 묶음, 요약 줄인지)]
    have: dict[tuple[int, str], list[tuple[list[int], str | None, bool]]] = defaultdict(list)
    for r in kept:
        k = key_of_name(r["award_name"])
        if k == "grammy" and "평생" in (r["category"] or ""):
            k = "grammy_lifetime"
        if k:
            have[(r["artist_id"], k)].append(
                (years_of(r["year"]), sub_of(k, r["category"]), r["award_name"] in SUMMARY_NAMES)
            )

    # 같은 수상을 여러 문서에서 뽑았으면 하나로(순위가 더 높은 것, 먼저 나온 근거)
    best: dict[tuple[int, str, int, str | None, str | None], dict[str, Any]] = {}
    for f in found:
        if f["year"] is None:
            continue
        f["category_src"] = f["category"]
        f["category_en"] = category_en(f["key"], f["category"], f.get("page"))
        cat = category_ko(f["key"], f["category"])
        f["category"] = cat
        # 같은 해 같은 상이라도 부문이 다르면 다른 수상이다. 음반상은 같은 부문이라도
        # 음반이 다르면(같은 해 두 음반 수상) 다른 수상이다.
        ident = (
            f["artist_id"],
            f["key"],
            f["year"],
            f["category_src"],
            f.get("note") if f["key"] in MULTI_CATEGORY else None,
        )
        old = best.get(ident)
        if old is None or rank_pos(f["ranking"]) < rank_pos(old["ranking"]):
            if old is not None:
                f.setdefault("also", []).append(old["url"])
            best[ident] = f

    inserts: list[dict[str, Any]] = []
    candidates: list[dict[str, Any]] = []
    used_verdicts: set[tuple[Any, ...]] = set()
    for ident, f in sorted(best.items(), key=lambda kv: (kv[0][0], kv[0][1], kv[0][2] or 0)):
        aid, key, year, _, _ = ident
        meta = AWARDS[key]
        scope = SCOPE.get(key)
        base = {
            "artist_id": aid,
            "artist": artists[aid]["name"],
            "key": key,
            "year": year,
            "category": f["category"],
            "ranking": f["ranking"],
            "evidence_url": f["url"],
            "page": f["page"],
            "quote": f["quote"],
        }
        why = excluded.get((aid, key, year, f["page"]))
        if why:
            candidates.append({**base, "why": why})
            continue
        if scope is not None and not scope.search(f.get("category_src") or ""):
            candidates.append({**base, "why": "범위 밖(음반 부문상)"})
            continue
        # 겹침은 남는(근거 있는) 기존 줄하고만 본다. 새 줄끼리는 위 ident 로 이미 하나씩이다.
        prev = have.get((aid, key), [])
        if any(summary for _, _, summary in prev):
            candidates.append({**base, "why": "요약 줄이 있는 연주자(개별 줄을 넣으면 겹침)"})
            continue
        sub = sub_of(key, f["category"])
        vkey = (aid, key, year, f["category_src"], f.get("note"))
        if vkey not in same_year:
            vkey = (aid, key, year, f["category_src"], None)
        override = same_year.get(vkey)
        if override is not None:
            used_verdicts.add(vkey)
        if key == "grammy" and override != "insert":
            if any(
                any(abs(y - year) <= 1 for y in ys) and (s is None or s == sub) for ys, s, _ in prev
            ):
                continue
        else:
            same = [r for r in kept_rows.get((aid, key), []) if year in years_of(r["year"])]
            # 손으로 정한 판정이 있으면 그것을 따른다(같은 부문의 다른 음반 등)
            if same and override != "insert":
                if override == "dup":
                    continue
                if key not in MULTI_CATEGORY or any(
                    (r["category"] or "") == (f["category"] or "") for r in same
                ):
                    continue
                candidates.append(
                    {
                        **base,
                        "why": "남는 줄과 같은 해, 부문 표기가 달라 손으로 대조해야 함",
                        "kept": [r["id"] for r in same],
                    }
                )
                continue
        near_rows = [
            r
            for r in kept_rows.get((aid, key), [])
            if any(abs(y - year) == 1 for y in years_of(r["year"]))
        ]
        if key in MULTI_CATEGORY:
            # 여러 부문을 주는 상은 부문까지 같을 때만 해 어긋남을 의심한다
            near_rows = [r for r in near_rows if (r["category"] or "") in ("", f["category"] or "")]
        if override == "insert":
            near_rows = []
        if near_rows and key != "grammy":
            candidates.append({**base, "why": "기존 줄과 해가 1년 차이(같은 수상일 수 있음)"})
            continue
        inserts.append(
            {
                "artist_id": aid,
                "year": str(year),
                "award_name": meta.name,
                "award_name_en": meta.name_en,
                "award_type": meta.award_type,
                "organization": meta.organization,
                "category": f["category"],
                "category_en": f["category_en"],
                "ranking": f["ranking"],
                "source": f.get("source", SOURCE),
                "display_order": GROUP_ORDER[key],
                "notes": clean_note(f.get("note")),
                "evidence_url": f["url"],
                "verified_at": VERIFIED_AT,
                "key": key,
                "quote": f["quote"],
            }
        )

    # 위키데이터에만 있는 수상: 목록 문서에서 못 찾았고 기존 줄에도 없는 것
    got: dict[tuple[int, str], list[int]] = {(f["artist_id"], f["key"]): [] for f in found}
    for f in found:
        if f["year"] is not None:
            got[(f["artist_id"], f["key"])].append(f["year"])
    for aid, key, wd_year, item in wikidata_awards(root):
        ys = got.get((aid, key), []) + [y for yy, _, _ in have.get((aid, key), []) for y in yy]
        if wd_year is not None and any(abs(y - wd_year) <= 1 for y in ys):
            continue
        if wd_year is None and ys:
            continue
        candidates.append(
            {
                "artist_id": aid,
                "artist": artists[aid]["name"],
                "key": key,
                "year": wd_year,
                "category": None,
                "ranking": None,
                "evidence_url": f"https://www.wikidata.org/wiki/{item}",
                "page": "Wikidata P166",
                "quote": item,
                "why": "위키데이터에만 있음(목록 문서에서 링크로 못 찾음)",
            }
        )

    # 이름만 맞은 항목(링크 없음·QID 없음): 이미 넣거나 있는 수상이 아니면 후보로만
    for m in load(miss_path):
        if m["year"] is None:
            continue
        ys = [y for yy, _, _ in have.get((m["artist_id"], m["key"]), []) for y in yy]
        if any(abs(y - m["year"]) <= (1 if m["key"] == "grammy" else 0) for y in ys):
            continue
        candidates.append(
            {
                "artist_id": m["artist_id"],
                "artist": artists[m["artist_id"]]["name"],
                "key": m["key"],
                "year": m["year"],
                "category": category_ko(m["key"], m["category"]),
                "ranking": m["ranking"],
                "evidence_url": m["url"],
                "page": m["page"],
                "quote": m["quote"],
                "why": m["why"]
                + ("" if artists[m["artist_id"]]["wikidata"] else ", 연주자 QID 없음"),
            }
        )

    # 지울 줄마다: 같은 연주자·묶음·해의 새 줄이 들어오는지
    new_idx = {(r["artist_id"], r["key"], int(r["year"])) for r in inserts}
    cand_idx = {(c["artist_id"], c["key"], c["year"]) for c in candidates}
    deletes = []
    for r in doomed:
        k = key_of_name(r["award_name"])
        ys = years_of(r["year"])
        state = "사라짐"
        if k and any((r["artist_id"], k, y) in new_idx for y in ys):
            state = "다시 들어옴"
        elif k and any((r["artist_id"], k, y) in cand_idx for y in ys):
            state = "후보"
        elif k and any(a == r["artist_id"] and kk == k for a, kk, _ in cand_idx):
            state = "후보(해 다름)"
        deletes.append(
            {
                **{
                    c: r[c]
                    for c in ("id", "artist_id", "year", "award_name", "category", "ranking")
                },
                "evidence_url": r["evidence_url"],
                "why": kept_del.get(r["id"]),
                "artist": artists[r["artist_id"]]["name"],
                "has_qid": bool(artists[r["artist_id"]]["wikidata"]),
                "key": k,
                "state": state,
            }
        )

    # 한 부문뿐인 상: 남는 줄의 부문 글도 새 줄과 같은 값(대개 비움)으로
    single_cat: dict[str, str | None] = {}
    by_key: dict[str, set[str | None]] = defaultdict(set)
    for r in inserts:
        by_key[r["key"]].add(r["category"])
    for k, cats in by_key.items():
        if k not in MULTI_CATEGORY and AWARDS[k].award_type != "Competition" and len(cats) == 1:
            single_cat[k] = next(iter(cats))
    # 남는 줄 notes 의 사실 주장: 근거 문서에서 같은 사실을 못 찾은 줄은 비운다
    check_path = os.path.join(root, "decisions", "notes_check.jsonl")
    notes_drop = {
        d["id"]
        for d in (load(check_path) if os.path.exists(check_path) else [])
        if d["verdict"] == "null"
    }
    updates = normalize_kept(kept, single_cat, notes_drop)

    # notes·category 가 바뀌어 손 판정이 아무 줄에도 안 걸리면 조용히 풀린다. 멈춘다.
    stale = set(same_year) - used_verdicts
    if stale:
        raise SystemExit(
            f"same_year.jsonl 판정 {len(stale)}건이 어느 줄에도 안 맞음: {sorted(stale)}"
        )
    bad = [
        (r["artist_id"], r["year"], r["notes"])
        for r in [*inserts, *updates]
        if r.get("notes") and NOTE_JUNK.search(r["notes"])
    ]
    if bad:
        raise SystemExit(f"notes 에 위키 문법·감싼 따옴표·독주자 꼬리가 남음: {bad}")

    os.makedirs(os.path.join(root, "decisions"), exist_ok=True)
    for name, data in (
        ("decisions/insert.jsonl", inserts),
        ("decisions/update.jsonl", updates),
        ("decisions/delete.jsonl", deletes),
        ("candidates.jsonl", candidates),
    ):
        with open(os.path.join(root, name), "w", encoding="utf-8") as fh:
            for x in data:
                fh.write(json.dumps(x, ensure_ascii=False, sort_keys=True) + "\n")
    print(
        "insert",
        len(inserts),
        "update",
        len(updates),
        "candidates",
        len(candidates),
        "delete",
        len(deletes),
    )
    assert {s.key for s in SPECS} <= set(AWARDS), {s.key for s in SPECS} - set(AWARDS)


if __name__ == "__main__":
    main()
