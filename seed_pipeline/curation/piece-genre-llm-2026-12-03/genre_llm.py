# ruff: noqa: E501, RUF001 — 표·SQL 줄과 생몰년 줄표는 한 줄로 둔다.
"""작곡가 화면 '기타'(갈래 없음) 작품을 LLM(세션 서브에이전트)으로 분류하는 도구.

LLM 호출은 이 스크립트가 하지 않는다. 묶음 파일(in_NN.jsonl)을 만들면 서브에이전트가 prompt.md 를 읽고
out_NN.jsonl 을 쓴다. 이 스크립트는 그 앞뒤(입력 만들기 · 채점 · 모으기 · 마이그레이션)만 한다.

하위 명령 (seed_pipeline 에서 uv run python curation/piece-genre-llm-2026-12-03/genre_llm.py <명령> …)
  inputs     --dump <pieces.tsv> --unclassified <unclassified.json>  → inputs/*.jsonl
  split      <입력.jsonl> <묶음 폴더> --size 55 [--hard]               → <묶음 폴더>/in_NN.jsonl
  score      <묶음 폴더>                                                  시험 채점(갈래 정확도·대조군)
  collect    <묶음 폴더> <결과.jsonl>                                    검증 + 처리 길(apply/review/keep)
  migration  <결과.jsonl> <마이그레이션.sql> --dump <pieces.tsv> [--decisions <확인표.json>]
"""

from __future__ import annotations

import argparse
import collections
import csv
import gzip
import json
import random
import re
import urllib.parse
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
FILL = HERE.parent / "piece-genre-fill-2026-11-17"
INPUTS = HERE / "inputs"
csv.field_size_limit(10**9)

# F8 멜로드라마(리스트 5곡·스트라빈스키 「페르세포네」)는 다른 작업에서 다룬다.
MELODRAMA = {28228, 28229, 28230, 28231, 28232, 31893}
OUT_OF_SCOPE_COMPOSERS = {"93", "99"}  # 글래스(F6 영화 큐), 피아졸라(F7)
PIAZZOLLA = "99"

# '모름' 대조군: 비워야 하는 곡(전자·멜로드라마)과 작사가만 보면 성악으로 틀리는 무대 작품.
CONTROL_KEEP = [1005, 19674, 10707, 18101, 9897, 407, 422, 19478, 19842,
                33169, 9110, 2552, 16989, 28228, 28230, 28232, 10454]
CONTROL_STAGE = [2821, 2064, 2382, 8305, 9323, 8278, 18729]

CANON = re.compile(
    r"canon|kanon|카논|돌림노래|\bround\b|음악적 농담|음악적 인사|musical joke|musikalischer", re.I
)
# 기악 카논을 '기타'로 남긴 까닭(편성 자유·불명) — 12/3 규칙으로 실내악 제안
CANON_INSTRUMENTAL_KEEP = {"편성 자유", "편성 불명(가사 없는 2성 카논, 악기 미지정)"}
LEAK = re.compile(
    r"piano|klavier|clavier|violin|violon|viola|cello|violoncel|orchest|organ|orgue|orgel|guitar|"
    r"guitare|gitarre|harp|flute|flûte|oboe|clarinet|horn|trumpet|voice|voix|stimme|choir|chorus|"
    r"chœur|chor\b|soprano|tenor|alto|bass\b|quartet|quatuor|quartett|trio|quintet|ensemble|string|"
    r"harpsichord|cembalo|피아노|바이올린|첼로|관현악|오르간|기타|합창|소프라노|중주|성악|노래|가곡|"
    r"song|lied|mass|messe|requiem|psalm|motet|hymn|cantat|oratori|opera|ballet|symphon|concert|sonat",
    re.I,
)


def null(v: str | None) -> str | None:
    return None if v in (None, "NULL", "") else v


def read_jsonl(path: Path) -> list[dict[str, Any]]:
    with path.open(encoding="utf-8") as f:
        return [json.loads(line) for line in f if line.strip()]


def write_jsonl(path: Path, rows: list[dict[str, Any]]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as f:
        for r in rows:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")


def load_dump(path: Path) -> dict[int, dict[str, str]]:
    with path.open(encoding="utf-8") as f:
        reader = csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE)
        return {int(r["id"]): r for r in reader}


# ------------------------------------------------------------------ inputs
def mb_facts(works: dict[str, dict[str, Any]], mbids: str | None) -> list[dict[str, Any]] | None:
    out = []
    for m in (mbids or "").split(","):
        w = works.get(m)
        if not w:
            continue
        rels: dict[str, list[str]] = collections.defaultdict(list)
        parents = []
        for r in w.get("relations", []):
            if r.get("target-type") == "artist" and r["type"] != "composer":
                rels[r["type"]].append(r["artist"]["name"])
            if (r.get("target-type") == "work" and r["type"] == "parts"
                    and r.get("direction") == "backward"):
                parents.append(r["work"]["title"])
        facts = {
            "title": w.get("title"),
            "disambiguation": w.get("disambiguation") or None,
            "type": w.get("type"),
            "language": ",".join(w.get("languages") or []) or None,
            "rels": {k: v[:3] for k, v in rels.items()} or None,
            "parent": parents[:2] or None,
            "tags": [t["name"] for t in w.get("tags", [])][:6] or None,
            "attrs": [f"{a['type']}={a['value']}" for a in w.get("attributes", [])][:4] or None,
        }
        out.append({k: v for k, v in facts.items() if v})
    return out or None


def album_name(url: str | None) -> str | None:
    """Apple Music 음반 URL 의 이름 부분(소문자, 하이픈 → 빈칸)."""
    if not url:
        return None
    parts = urllib.parse.urlparse(url).path.split("/")
    if "album" in parts:
        i = parts.index("album")
        if i + 2 < len(parts):
            return urllib.parse.unquote(parts[i + 1]).replace("-", " ")
    return None


def cmd_inputs(args: argparse.Namespace) -> None:
    rows = load_dump(Path(args.dump))
    works: dict[str, dict[str, Any]] = {}
    with gzip.open(FILL / "mb_works.jsonl.gz", "rt", encoding="utf-8") as f:
        for line in f:
            d = json.loads(line)
            works[d["mbid"]] = d["work"]

    def item(pid: int) -> dict[str, Any]:
        r = rows[pid]
        catalogue = " ".join(x for x in [null(r["catalogue_system"]), null(r["catalogue_number"])] if x)
        d = {
            "id": pid,
            "composer": f"{r['cname']} ({null(r['cname_en'])}, {null(r['birth_year'])}–{null(r['death_year'])})",
            "title": r["title"], "titleEn": null(r["title_en"]), "year": null(r["composition_year"]),
            "opus": null(r["opus_number"]), "catalogue": catalogue or None,
            "workType": null(r["work_type"]), "minutes": null(r["duration_minutes"]),
            "description": (null(r["description"]) or "")[:300] or None,
            "appleAlbum": album_name(null(r["apple_music_url"])),
            "parts": (null(r["parts"]) or "")[:400] or None,
            "mb": mb_facts(works, null(r["mbids"])),
        }
        return {k: v for k, v in d.items() if v is not None}

    # 12/3 운영 API 의 '기타'(보이는 최상위 작품). 덤프만 보면 다른 작품의 part 로 이어진 줄이 섞인다.
    unc = {d["id"] for d in json.loads(Path(args.unclassified).read_text(encoding="utf-8"))}
    target = sorted(
        pid for pid, r in rows.items()
        if r["tier"] in ("S", "A") and null(r["genre"]) is None and null(r["form_key"]) is None
        and r["composer_id"] not in OUT_OF_SCOPE_COMPOSERS and pid not in MELODRAMA and pid in unc
    )
    piazzolla = sorted(pid for pid, r in rows.items()
                       if r["composer_id"] == PIAZZOLLA and r["genre"] == "vocal")
    # 정답 200곡: 11/17 손 카탈로그 표시(catalog 규칙)로 채운 455곡에서 갈래별로 고르게
    fills = [f for f in read_jsonl(FILL / "fills.jsonl") if f["source"] == "catalog" and f["pieceId"] in rows]
    rng = random.Random(1203)
    by_genre: dict[str, list[dict[str, Any]]] = collections.defaultdict(list)
    for fill in fills:
        by_genre[fill["genre"]].append(fill)
    pick: list[dict[str, Any]] = []
    genres = sorted(by_genre, key=lambda g: len(by_genre[g]))
    for i, g in enumerate(genres):
        share = (200 - len(pick)) // (len(genres) - i)
        lst = by_genre[g][:]
        rng.shuffle(lst)
        pick += lst[:share]
    answers = {f["pieceId"]: {"genre": f["genre"], "formKey": f["formKey"], "rule": f["rule"]} for f in pick}
    control = {**{i: {"expect": "keep"} for i in CONTROL_KEEP},
               31893: {"expect": "keep|stage"},
               **{i: {"expect": "stage"} for i in CONTROL_STAGE},
               17366: {"expect": "vocal"}}
    write_jsonl(INPUTS / "target.jsonl", [item(p) for p in target])
    write_jsonl(INPUTS / "piazzolla.jsonl", [item(p) for p in piazzolla])
    write_jsonl(INPUTS / "test.jsonl", [item(p) for p in sorted(answers)])
    write_jsonl(INPUTS / "control.jsonl", [item(p) for p in sorted(control)])
    (INPUTS / "test_answers.json").write_text(json.dumps(answers, ensure_ascii=False, indent=0), encoding="utf-8")
    (INPUTS / "control_answers.json").write_text(json.dumps(control, ensure_ascii=False, indent=0), encoding="utf-8")
    mix = read_jsonl(INPUTS / "test.jsonl") + read_jsonl(INPUTS / "control.jsonl")
    random.Random(7).shuffle(mix)
    write_jsonl(INPUTS / "testmix.jsonl", mix)
    print("target", len(target), "piazzolla", len(piazzolla), "test", len(answers), "control", len(control))


# ------------------------------------------------------------------ split
def cmd_split(args: argparse.Namespace) -> None:
    rows = read_jsonl(Path(args.src))
    out = Path(args.dir)
    for d in rows:
        if args.hard:  # 시험용: 편성을 바로 말해 주는 MB 설명·유형·태그를 뺀다(대상 652곡은 이 칸이 거의 없다)
            for m in d.get("mb") or []:
                for k in ("disambiguation", "type", "tags"):
                    m.pop(k, None)
    for i in range(0, len(rows), args.size):
        write_jsonl(out / f"in_{i // args.size + 1:02d}.jsonl", rows[i:i + args.size])
    print(out, len(rows))


def load_batches(d: Path) -> tuple[list[dict[str, Any]], dict[int, dict[str, Any]], list[int]]:
    inp = [r for p in sorted(d.glob("in_*.jsonl")) for r in read_jsonl(p)]
    out: dict[int, dict[str, Any]] = {}
    dup = []
    for p in sorted(d.glob("out_*.jsonl")):
        for r in read_jsonl(p):
            if r["id"] in out:
                dup.append(r["id"])
            out[r["id"]] = r
    return inp, out, dup


# ------------------------------------------------------------------ score
def cmd_score(args: argparse.Namespace) -> None:
    inp_rows, out, _ = load_batches(Path(args.dir))
    inp = {r["id"]: r for r in inp_rows}
    answers = {int(k): v for k, v in json.loads((INPUTS / "test_answers.json").read_text()).items()}
    control = {int(k): v for k, v in json.loads((INPUTS / "control_answers.json").read_text()).items()}

    def leak(d: dict[str, Any]) -> bool:
        txt = " ".join([d.get("title", ""), d.get("titleEn") or "", d.get("appleAlbum") or "",
                        d.get("parts") or "", *[m.get("title", "") for m in d.get("mb") or []]])
        return bool(LEAK.search(txt))

    stat: dict[str, collections.Counter[str]] = collections.defaultdict(collections.Counter)
    forms: collections.Counter[str] = collections.Counter()
    wrong = []
    for pid, a in answers.items():
        o = out[pid]
        conf = o["confidence"] if o.get("genre") else "unknown"
        ok = o.get("genre") == a["genre"]
        for key in (conf, f"{conf}/{'leak' if leak(inp[pid]) else 'clean'}", "all"):
            stat[key]["n"] += 1
            stat[key]["ok"] += ok
        if o.get("genre") and not ok:
            wrong.append((conf, pid, inp[pid]["title"], f"답 {a['genre']}/{a['formKey']}",
                          f"LLM {o['genre']}/{o.get('formKey')}", o.get("evidence")))
        if ok:
            if o.get("formKey") == a["formKey"]:
                forms["같음"] += 1
            elif a["formKey"].endswith("_other") or a["formKey"] == "character":
                forms["답안지가 거침(같은 갈래 안 구체 형식)"] += 1
            else:
                forms["다름"] += 1
    print("갈래 정확도 (자신감별, clean = 남은 칸에 편성 낱말 없음)")
    for key in ["high", "high/clean", "high/leak", "medium", "medium/clean", "medium/leak",
                "low", "unknown", "all"]:
        c = stat[key]
        if c["n"]:
            print(f"  {key:14s} {c['ok']:3d}/{c['n']:3d} = {c['ok'] / c['n'] * 100:5.1f}%")
    print("형식(갈래 맞은 줄):", dict(forms))
    print("틀린 줄")
    for w in sorted(wrong, key=str):
        print("  ", " | ".join(str(x) for x in w))
    print("대조군")
    for pid, c in control.items():
        o = out[pid]
        got = o.get("genre") or "keep"
        ok = got in c["expect"].split("|")
        conf = o["confidence"] if o.get("genre") else "-"
        print(f"  {'OK ' if ok else 'BAD'} {pid} {inp[pid]['title'][:40]} 기대 {c['expect']} → {got} {conf}")


# ------------------------------------------------------------------ collect
def cmd_collect(args: argparse.Namespace) -> None:
    forms = dict(
        line.rstrip("\n").split("\t")[:2]
        for line in (HERE / "piece_forms.tsv").read_text(encoding="utf-8").splitlines()
    )
    reject = {int(k) for k in json.loads((INPUTS / "reject_1117.json").read_text())}
    inp, out, dup = load_batches(Path(args.dir))
    current = load_dump(Path(args.dump_current)) if args.dump_current else {}
    ids = [r["id"] for r in inp]
    missing = [i for i in ids if i not in out]
    extra = [i for i in out if i not in set(ids)]
    res = []
    bad = []
    for d in inp:
        o = out[d["id"]]
        g, f = o.get("genre"), o.get("formKey")
        if g and forms.get(str(f)) != g:
            bad.append((d["id"], g, f))
        conf = o.get("confidence") if g else "unknown"
        route = "apply" if conf == "high" else ("keep" if conf == "unknown" else "review")
        flags = []
        title = d["title"] + " " + (d.get("titleEn") or "")
        is_canon = CANON.search(title) or (g == "vocal" and CANON.search(o.get("evidence") or ""))
        if is_canon and (g or o.get("keep") in CANON_INSTRUMENTAL_KEEP):
            # 12/3 사용자 결정: 카논·음악적 농담은 가사가 있으면 성악, 기악곡이면 실내악.
            # 편성이 피아노 독주·관현악으로 정해진 곡은 그 갈래를 두되 확인표에서 보이게 한다.
            if not g:
                o = {**o, "genre": "chamber", "formKey": "chamber_other",
                     "evidence": f"카논 규칙(기악곡 → 실내악). {o.get('evidence') or ''}".strip()}
                g, conf, route = "chamber", "medium", "review"
            elif g != "vocal" and g not in ("piano", "orchestral"):
                o = {**o, "genre": "chamber", "formKey": "chamber_other"}
                g = "chamber"
            flags.append("canon_rule")
        if g and d["id"] in reject:
            flags.append("rejected1117")  # 11/17 에 사람이 보고 비워 둔 곡
        if flags and route == "apply":
            route = "review"
        if args.all_review and route == "apply":
            route = "review"
        if args.dump_current:
            p = current[d["id"]]
            if null(p["genre"]):
                o = {**o, "current": {"genre": p["genre"], "formKey": p["form_key"], "formName": None}}
        res.append({**o, "confidence": conf, "route": route, "flags": flags,
                    "title": d["title"], "titleEn": d.get("titleEn"), "composer": d["composer"]})
    print("빠짐", missing, "중복", dup, "남음", extra, "쌍 어긋남", bad)
    if missing or dup or extra or bad:
        raise SystemExit(1)
    write_jsonl(Path(args.out), res)
    print("자신감", dict(collections.Counter(r["confidence"] for r in res)))
    print("처리", dict(collections.Counter(r["route"] for r in res)))


# ------------------------------------------------------------------ migration
def sql_str(v: str) -> str:
    return "'" + v.replace("\\", "\\\\").replace("'", "''") + "'"


def cmd_migration(args: argparse.Namespace) -> None:
    rows = load_dump(Path(args.dump))
    res = read_jsonl(Path(args.results))
    if args.decisions:
        # 확인표 내보내기: {"done": bool, "reviews": {pieceId: {"verdict": "ok"|"wrong"|"unknown", "genre"?, "formKey"?}}}
        # 사용자가 '다 봤어요'를 누른 뒤에만 만든다. 문서 없는 줄은 '맞음'(기본값)이지만,
        # 표시 줄(canon·rejected1117)은 기본값이 없어 명시 결정이 있을 때만 넣는다.
        exported = json.loads(Path(args.decisions).read_text())
        if not exported.get("done"):
            raise SystemExit("확인표가 '다 봤어요' 상태가 아니에요(meta/status.done)")
        dec = {int(k): v for k, v in exported["reviews"].items()}
        items = []
        for r in res:
            if r["route"] != "review":
                continue
            if "rejected1117" in r["flags"] and r["id"] not in dec:
                continue
            v = dec.get(r["id"], {"verdict": "ok"})
            if v["verdict"] == "ok":
                items.append(r)
            elif v["verdict"] == "wrong" and v.get("genre"):
                items.append({**r, "genre": v["genre"], "formKey": v["formKey"]})
    else:
        items = [r for r in res if r["route"] == "apply"]
    # 지금 값이 있는 줄(피아졸라처럼 값을 바꾸는 줄)은 덤프 값일 때만 바꾸고, 같으면 뺀다.
    # 빈 줄은 빈 칸일 때만 채운다. 숨겼거나 덤프 뒤 다른 작업이 채운 줄은 뺀다.
    body: list[str] = []
    applied: list[dict[str, Any]] = []
    for r in sorted(items, key=lambda r: r["id"]):
        p = rows[r["id"]]
        if null(p.get("hidden_reason")):
            continue
        cur = (null(p["genre"]), null(p["form_key"]))
        sets = [f"genre = {sql_str(r['genre'])}", f"form_key = {sql_str(r['formKey'])}"]
        if cur == (None, None):
            guard = "AND genre IS NULL AND form_key IS NULL"
        elif r.get("current") and cur == (r["current"]["genre"], r["current"]["formKey"]):
            if cur == (r["genre"], r["formKey"]):
                continue
            guard = f"AND genre = {sql_str(p['genre'])} AND form_key = {sql_str(p['form_key'])}"
            m = re.fullmatch(r"가곡 <(.+)>", p["title"])
            if m and p["genre"] == "vocal" and r["genre"] != "vocal":
                sets.insert(0, f"title = {sql_str(m.group(1))}")  # 기악곡에 붙은 「가곡」을 뗀다(F7 과 같은 방식)
        else:
            print("뺌(덤프 뒤 값이 바뀜)", r["id"], cur)
            continue
        applied.append(r)
        body.append(
            f"UPDATE pieces SET {', '.join(sets)}\n"
            f"WHERE id = {r['id']} AND composer_id = {p['composer_id']} AND title = {sql_str(p['title'])}\n"
            f"  {guard};"
        )
    moves = collections.Counter(f"{r['genre']}/{r['formKey']}" for r in applied)
    lines = [*(f"-- {h}" for h in args.header),
             f"-- 작품 {len(applied)}곡. 갈래/형식별: " + ", ".join(f"{k} {v}" for k, v in moves.most_common()),
             "", *body]
    Path(args.out).write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(args.out, len(applied))


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("inputs")
    p.add_argument("--dump", required=True)
    p.add_argument("--unclassified", required=True)
    p.set_defaults(fn=cmd_inputs)
    p = sub.add_parser("split")
    p.add_argument("src")
    p.add_argument("dir")
    p.add_argument("--size", type=int, default=55)
    p.add_argument("--hard", action="store_true")
    p.set_defaults(fn=cmd_split)
    p = sub.add_parser("score")
    p.add_argument("dir")
    p.set_defaults(fn=cmd_score)
    p = sub.add_parser("collect")
    p.add_argument("dir")
    p.add_argument("out")
    p.add_argument("--all-review", action="store_true", help="모든 줄을 확인표로(피아졸라처럼 값을 바꾸는 줄)")
    p.add_argument("--policy-review", action="store_true", help=argparse.SUPPRESS)
    p.add_argument("--dump-current", help="pieces.tsv: 지금 갈래를 결과에 남긴다(값을 바꾸는 줄)")
    p.set_defaults(fn=cmd_collect)
    p = sub.add_parser("migration")
    p.add_argument("results")
    p.add_argument("out")
    p.add_argument("--dump", required=True)
    p.add_argument("--decisions")
    p.add_argument("--header", action="append", default=[])
    p.set_defaults(fn=cmd_migration)
    args = ap.parse_args()
    args.fn(args)


if __name__ == "__main__":
    main()
