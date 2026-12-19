"""decisions/delete.jsonl·update.jsonl·insert.jsonl 로 migration SQL 을 만든다.

- 지우기를 먼저: id 와 옛 값(연주자·해·상 이름)에 `evidence_url IS NULL` 을 걸어,
  그새 근거가 채워진 줄은 건드리지 않는다. 근거가 있지만 지우기로 한 줄
  (decisions/delete_kept.jsonl)은 `evidence_url` 옛 값을 건다.
- 남는 줄 표기 맞추기: id 와 바꾸는 칸의 옛 값을 모두 조건으로 건다. 두 번째에는 옛 값이 없어 0줄.
- 넣기: `INSERT … SELECT … FROM artists WHERE id = ?
  AND NOT EXISTS(같은 연주자·상·해·부문·notes·근거)`.
  연주자 줄이 그새 없어져도 FK 실패로 migration 이 멈추지 않고, 두 번 넣어도 0줄이 된다.

사용: python3 -I tools/make_migration.py <rebuild 폴더> <출력 .sql>
"""

import json
import os
import sys
from typing import Any

LIMITS = {
    "year": 10,
    "award_name": 300,
    "award_name_en": 300,
    "award_type": 100,
    "organization": 200,
    "category": 300,
    "category_en": 300,
    "ranking": 50,
    "source": 100,
    "evidence_url": 500,
    "notes": 65535,
}
COLS = [
    "artist_id",
    "year",
    "award_name",
    "award_name_en",
    "award_type",
    "organization",
    "category",
    "category_en",
    "ranking",
    "source",
    "display_order",
    "notes",
    "evidence_url",
    "verified_at",
]


def lit(v: Any) -> str:
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("\\", "\\\\").replace("'", "''") + "'"


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def main() -> None:
    root, out = sys.argv[1], sys.argv[2]
    deletes = load(os.path.join(root, "decisions", "delete.jsonl"))
    inserts = load(os.path.join(root, "decisions", "insert.jsonl"))
    updates = load(os.path.join(root, "decisions", "update.jsonl"))
    lines = [
        "-- 수상 기록을 출처 기반으로 다시 세운다(award-rebuild-2026-12-19).",
        "-- 1) 근거(evidence_url) 없는 줄을 지운다. 그새 근거가 채워진 줄은 조건에 걸려 남는다.",
        "--    근거가 있어도 후보 줄로 확인된 줄·여러 해를 한 줄에 적은 요약 줄은",
        "--    옛 값 조건으로 지운다.",
        "-- 2) 위키백과 수상자 목록에서 문서 링크→위키데이터 QID→artists 로 이은 수상을 넣는다.",
        "--    같은 연주자·상·해·부문·근거 줄이 이미 있으면 넣지 않는다(다시 돌려도 0줄).",
        "-- 3) 남는 줄의 상 표기(이름·영어 이름·종류·주최·부문)와 display_order 를 상별로 맞추고,",
        "--    출처 없는 꾸밈말 notes 를 비운다.",
        "--    옛 값을 조건으로 걸어 그새 바뀐 줄은 건드리지 않는다.",
        f"-- 지우기 {len(deletes)}줄, 고치기 {len(updates)}줄, 넣기 {len(inserts)}줄. 근거·후보는 "
        "seed_pipeline/curation/award-rebuild-2026-12-19/ 에 있다.",
        "",
    ]
    for d in sorted(deletes, key=lambda x: x["id"]):
        lines.append(
            f"DELETE FROM artist_awards WHERE id = {d['id']} AND artist_id = {d['artist_id']}"
            f" AND year <=> {lit(d['year'])} AND award_name <=> {lit(d['award_name'])}"
            f" AND evidence_url <=> {lit(d.get('evidence_url'))};"
        )
    lines.append("")
    for u in sorted(updates, key=lambda x: x["id"]):
        for c, n in LIMITS.items():
            v = u["new"].get(c)
            if v is not None and len(str(v)) > n:
                raise SystemExit(f"{c} too long: {v!r}")
        sets = ", ".join(f"{c} = {lit(v)}" for c, v in u["new"].items())
        conds = " AND ".join(f"{c} <=> {lit(v)}" for c, v in u["old"].items())
        lines.append(
            f"UPDATE artist_awards SET {sets}"
            f" WHERE id = {u['id']} AND artist_id = {u['artist_id']} AND {conds};"
        )
    lines.append("")
    for r in inserts:
        for c, n in LIMITS.items():
            v = r.get(c)
            if v is not None and len(str(v)) > n:
                raise SystemExit(f"{c} too long: {v!r}")
        # category_en 이 없는 옛 산출(build 를 고치기 전)도 읽히게 get 으로 꺼낸다
        values = ", ".join(lit(r.get(c)) if c != "artist_id" else "a.id" for c in COLS)
        lines.append(
            f"INSERT INTO artist_awards ({', '.join(COLS)})\n"
            f"SELECT {values}\n"
            f"FROM artists a WHERE a.id = {r['artist_id']} AND NOT EXISTS ("
            f"SELECT 1 FROM artist_awards x WHERE x.artist_id = {r['artist_id']}"
            f" AND x.award_name = {lit(r['award_name'])} AND x.year <=> {lit(r['year'])}"
            f" AND x.category <=> {lit(r['category'])} AND x.notes <=> {lit(r['notes'])}"
            f" AND x.evidence_url <=> {lit(r['evidence_url'])});"
        )
    with open(out, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    print("delete", len(deletes), "update", len(updates), "insert", len(inserts))


if __name__ == "__main__":
    main()
