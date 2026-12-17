"""audit.jsonl 의 판정으로 고칠 값 제안 SQL(proposed_fix.sql)을 만든다.

적용하지 않는 초안이다. 모든 UPDATE·DELETE 는 내보낸 때(awards.jsonl)의 값과
지금 값이 같을 때만 걸리도록 바꿀 칸과 year·award_name 을 WHERE 에 건다.

사용: python3 -I tools/make_sql.py <감사 폴더>
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

Row = dict[str, Any]

GUARD_COLS = ("artist_id", "year", "award_name")


def lit(v: Any) -> str:
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    s = str(v).replace("\\", "\\\\").replace("'", "''")
    return f"'{s}'"


def guard(old: Row, cols: list[str]) -> str:
    parts = [f"id = {old['id']}"]
    seen: set[str] = set()
    for c in [*GUARD_COLS, *cols]:
        if c in seen:
            continue
        seen.add(c)
        parts.append(f"{c} <=> {lit(old[c])}")
    return " AND ".join(parts)


def head(old: Row, a: Row) -> str:
    name = old["artist_name_en"] or old["artist_name"]
    lines = [
        f"-- id {old['id']} {name} | {old['year']} {old['award_name']}"
        f" | {old['category']} | {old['ranking']}",
    ]
    if a.get("note"):
        lines.append(f"--   {a['note']}")
    if a.get("evidence_url"):
        q = (a.get("evidence_quote") or "").replace("\n", " ")[:160]
        lines.append(f"--   근거: {a['evidence_url']} 「{q}」")
    return "\n".join(lines)


def main() -> None:
    base = Path(sys.argv[1])
    old = {r["id"]: r for r in map(json.loads, (base / "awards.jsonl").read_text().splitlines())}
    audit = [json.loads(x) for x in (base / "audit.jsonl").read_text().splitlines()]

    dup_del: list[str] = []
    bad_del: list[str] = []
    updates: list[str] = []
    review: list[str] = []

    for a in sorted(audit, key=lambda r: r["id"]):
        o = old[a["id"]]
        fix = a.get("fix")
        flags = a.get("flags") or []
        dup = next((f.split(":", 1)[1] for f in flags if f.startswith("duplicate_of:")), None)
        if fix == "delete":
            stmt = f"{head(o, a)}\nDELETE FROM artist_awards WHERE {guard(o, [])};"
            if dup:
                keep = old[int(dup)]
                stmt = (
                    f"{head(o, a)}\n--   남길 줄: id {dup} ({keep['year']} {keep['award_name']})\n"
                    f"DELETE FROM artist_awards WHERE {guard(o, [])};"
                )
                dup_del.append(stmt)
            else:
                bad_del.append(stmt)
        elif isinstance(fix, dict):
            cols = list(fix)
            sets = ", ".join(f"{c} = {lit(v)}" for c, v in fix.items())
            updates.append(f"{head(o, a)}\nUPDATE artist_awards SET {sets} WHERE {guard(o, cols)};")
        elif fix == "review" or a["status"] == "unverifiable":
            review.append(
                f"-- id {o['id']} {o['artist_name_en'] or o['artist_name']}"
                f" | {o['year']} {o['award_name']}: {a.get('note') or ''}"
            )

    out: list[str] = [
        "-- 제안 초안: 운영 DB 에 적용하지 말 것. migrations/ 에 넣지 않음.",
        "-- 수상 기록 감사(2026-12-17) 결과로 고칠 값. 근거는 같은 폴더 audit.jsonl·REPORT.md.",
        "-- 운영자가 검토해 채택한 문장만 새 번호 migration",
        "--   (예: migrations/202612170001_fix_artist_awards_audit.sql)으로 옮긴다.",
        "-- 모든 문장은 내보낸 때(awards.jsonl, 2026-12-17)의 값과 지금 값이 같을 때만 걸린다",
        "--   (<=> 는 NULL 도 비교).",
        "-- 적용 뒤 각 문장의 영향 행 수가 1 인지 확인할 것.",
        "--   0 이면 그새 값이 바뀐 것이라 다시 감사한다.",
        "-- award_name 을 고치는 줄은 award_name_en 도 같이 고친다",
        "--   (202611090004 는 한국어 원문 해시가 같을 때만 넣으므로 다시 돌려도 덮지 않음).",
        "",
        f"-- 1. 같은 연주자의 같은 수상이 두 번 들어간 줄 지우기 ({len(dup_del)}줄)",
        "",
        "\n\n".join(dup_del),
        "",
        f"-- 2. 공식 목록·연주자 문서가 반대 근거인 줄 지우기 ({len(bad_del)}줄)",
        "",
        "\n\n".join(bad_del),
        "",
        f"-- 3. 연도·부문·순위·상 이름 고치기 ({len(updates)}줄)",
        "",
        "\n\n".join(updates),
        "",
        f"-- 4. SQL 없음: 근거를 못 찾아 운영자 확인이 필요한 줄 ({len(review)}줄)",
        "\n".join(review),
        "",
        "-- 5. 선택 제안(주석 처리): 근거 URL 을 담을 칸이 없다.",
        "--    source 는 VARCHAR(100) 이고 뜻도 출처 종류(Manual Entry)라",
        "--    공식 사이트 URL 은 넘칠 수 있다.",
        "--    채택하면 별도 additive migration 으로 추가한다.",
        "-- ALTER TABLE artist_awards",
        "--     ADD COLUMN evidence_url VARCHAR(500) NULL,",
        "--     ADD COLUMN verified_at DATE NULL;",
        "",
    ]
    (base / "proposed_fix.sql").write_text("\n".join(out))
    print(
        f"dup_delete={len(dup_del)} delete={len(bad_del)}"
        f" update={len(updates)} review={len(review)}"
    )


if __name__ == "__main__":
    main()
