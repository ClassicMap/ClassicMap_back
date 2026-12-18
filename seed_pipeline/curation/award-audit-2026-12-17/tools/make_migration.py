"""감사 판정과 사용자 결정(2026-12-18)으로 artist_awards 고침 migration 을 만든다.

- 지우기: 같은 수상 중복, 반대 근거가 있는 줄, 후보(Nominee) 줄, 상이 아닌 기록.
- 고치기: 판정이 「틀림」이고 고칠 값이 있는 줄(운영자 확인 줄은 뺀다).
- 근거 채우기: 남는 줄 중 「맞음」·고친 줄에 evidence_url·verified_at.
- 「확인 못 함」 줄과 운영자 확인 줄은 건드리지 않는다(결정으로 지우는 줄은 예외).

모든 문장은 내보낸 때(awards.jsonl)의 값과 지금 값이 같을 때만 걸린다.
근거 채우기는 evidence_url 이 비어 있을 때만 걸려 두 번 넣어도 바뀌지 않는다.

사용: python3 -I tools/make_migration.py <감사 폴더> <migration 파일> <plan.json>
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

Row = dict[str, Any]

VERIFIED_AT = "2026-12-17"
GUARD_COLS = ("artist_id", "year", "award_name")

# 사용자 결정 ①: 후보 줄은 수상 기록에 두지 않는다.
NOMINEE_IDS = {33, 111, 118, 181, 205, 216, 218, 223, 228, 278, 282, 285, 286, 290, 292, 293}
# 사용자 결정 ②: 상이 아닌 기록(그라모폰 평론가 순위, 영국 왕실 후원).
NOT_AWARD_IDS = {
    210: "그라모폰 평론가 선정 세계 오케스트라 순위",
    208: "영국 왕실 후원",
    219: "영국 왕실 후원",
}
# 운영자 확인이 필요해 이번에 건드리지 않는 줄.
HOLD_IDS = {264, 296, 247, 30, 272, 283}


def lit(v: Any) -> str:
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    s = str(v).replace("\\", "\\\\").replace("'", "''")
    return f"'{s}'"


def guard(old: Row, cols: list[str]) -> str:
    parts = [f"id = {old['id']}"]
    for c in dict.fromkeys([*GUARD_COLS, *cols]):
        parts.append(f"{c} <=> {lit(old[c])}")
    return " AND ".join(parts)


def label(old: Row) -> str:
    name = old["artist_name_en"] or old["artist_name"]
    return f"-- id {old['id']} {name} | {old['year']} {old['award_name']} | {old['ranking']}"


def main() -> None:
    base, out_path, plan_path = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
    old = {r["id"]: r for r in map(json.loads, (base / "awards.jsonl").read_text().splitlines())}
    audit = {r["id"]: r for r in map(json.loads, (base / "audit.jsonl").read_text().splitlines())}

    deletes: list[tuple[int, str, str]] = []  # (id, 이유 종류, 문장)
    deleted: set[int] = set()

    def add_delete(i: int, kind: str, why: str, extra: list[str]) -> None:
        o = old[i]
        stmt = f"{label(o)}\n--   {why}\nDELETE FROM artist_awards WHERE {guard(o, extra)};"
        deletes.append((i, kind, stmt))
        deleted.add(i)

    for i, a in sorted(audit.items()):
        if a["fix"] != "delete" or i in HOLD_IDS:
            continue
        dup = next((f for f in a["flags"] or [] if f.startswith("duplicate_of:")), None)
        if dup:
            add_delete(i, "duplicate", f"같은 연주자의 줄 {dup.split(':')[1]} 과 같은 수상", [])
        else:
            add_delete(i, "counter_evidence", f"{a['note']} 근거: {a['evidence_url']}", [])
    for i in sorted(NOMINEE_IDS - deleted):
        assert old[i]["ranking"] == "Nominee", i
        add_delete(i, "nominee", "후보 기록(사용자 결정: 후보는 두지 않음)", ["ranking"])
    for i, why in sorted(NOT_AWARD_IDS.items()):
        if i not in deleted:
            add_delete(i, "not_award", f"상이 아닌 기록: {why}", ["category"])

    updates: list[tuple[int, str]] = []
    fills: list[tuple[int, str]] = []
    for i, a in sorted(audit.items()):
        if i in deleted or i in HOLD_IDS:
            continue
        o = old[i]
        fix = a["fix"]
        ev = {"evidence_url": a["evidence_url"], "verified_at": VERIFIED_AT}
        if isinstance(fix, dict) and a["status"] in ("match", "mismatch"):
            changed = {c: v for c, v in fix.items() if v != o[c]}
            assert changed, i
            sets = {**changed, **ev} if a["evidence_url"] else changed
            body = ", ".join(f"{c} = {lit(v)}" for c, v in sets.items())
            stmt = (
                f"{label(o)}\n--   {a['note'] or ''}\n"
                f"UPDATE artist_awards SET {body} WHERE {guard(o, list(changed))};"
            )
            updates.append((i, stmt))
        elif a["status"] == "match" and a["evidence_url"]:
            body = ", ".join(f"{c} = {lit(v)}" for c, v in ev.items())
            stmt = f"UPDATE artist_awards SET {body} WHERE {guard(o, [])} AND evidence_url IS NULL;"
            fills.append((i, stmt))

    kinds = {
        k: sum(1 for _, kk, _ in deletes if kk == k) for k in dict.fromkeys(d[1] for d in deletes)
    }
    head = [
        "-- 연주자 수상 기록 감사(2026-12-17)와 사용자 결정(2026-12-18)을 반영한다.",
        "-- 자료·근거: seed_pipeline/curation/award-audit-2026-12-17/"
        "(REPORT.md, audit.jsonl 의 evidence_url·note).",
        f"-- 지우기 {len(deletes)}줄 "
        + ", ".join(f"{k} {n}" for k, n in kinds.items())
        + f", 고치기 {len(updates)}줄, 근거만 채우기 {len(fills)}줄.",
        f"-- 운영자 확인 줄({', '.join(map(str, sorted(HOLD_IDS)))})과",
        "--   「확인 못 함」 줄은 건드리지 않는다(사용자 결정으로 지우는 줄은 예외).",
        "-- 지금 값이 감사 때(2026-12-17) 본 값과 같을 때만 바뀐다. 두 번 넣어도 같다.",
        "",
    ]
    sections = [
        "-- 1. 지우기",
        "",
        "\n\n".join(s for _, _, s in deletes),
        "",
        "-- 2. 고치기 (고친 줄에 근거도 같이 넣는다)",
        "",
        "\n\n".join(s for _, s in updates),
        "",
        "-- 3. 맞는 줄에 근거 넣기",
        "",
        "\n".join(s for _, s in fills),
        "",
    ]
    out_path.write_text("\n".join(head + sections))
    plan = {
        "delete": [{"id": i, "kind": k} for i, k, _ in deletes],
        "update": [i for i, _ in updates],
        "fill": [i for i, _ in fills],
        "hold": sorted(HOLD_IDS),
    }
    plan_path.write_text(json.dumps(plan, ensure_ascii=False, indent=1) + "\n")
    print(f"delete={len(deletes)} {kinds} update={len(updates)} fill={len(fills)}")


if __name__ == "__main__":
    main()
