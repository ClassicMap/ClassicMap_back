# ruff: noqa: E501 — SQL 줄과 한국어 설명은 한 줄로 둔다.
"""plan.py 의 groups.json 과 손으로 정한 albums.tsv·extra.tsv 로 마이그레이션 SQL 을 만든다(네트워크 없음).

albums.tsv  묶음(key)마다 한 줄: action, container, title_ko, title_en, year, note
  action new       새 음반 작품(type album, manual, 잠금, 갈래 screen/soundtrack)을 만들고 트랙을 part 로 넣는다.
                   이 묶음 곡은 그 part 가 가리키는 안 곡이 되고, 곡이 없는 트랙은 이름만 넣는다.
         existing  이미 있는 영화 작품(container)에 곡을 잇는다. part_key 나 이름이 같은 빈 part 가 있으면
                   그 part 의 linked_piece_id 만 채우고(이름·순서는 그대로), 없으면 맨 뒤에 part 를 더한다.
                   이름만 있는 트랙은 더하지 않는다. 작품의 갈래·형식·연도는 비어 있을 때만 채운다.
         single    묶지 않고 곡의 갈래만 사운드트랙으로(비어 있을 때만). 곡 하나뿐인 음반.
         skip      손대지 않는다(무대 음악 음반 등).
extra.tsv   묶음과 따로 갈래만 채울 작품: piece_id, with_children(1 이면 이 작품 part 가 가리키는 곡도), note

모든 쓰기는 다시 넣어도 같다. 잠긴 줄(editor_locked=1)은 빈 칸만 채운다: 갈래·형식·연도는 NULL 일 때,
part 의 linked_piece_id 는 NULL 일 때만. 곡 제목은 바꾸지 않는다.

사용: uv run python curation/soundtrack-albums-2026-12-03/build_sql.py <출력 .sql>
"""

import csv
import json
import os
import sys
from collections import defaultdict
from pathlib import Path
from typing import Any

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "src")
sys.path.insert(0, os.path.join(HERE, "..", "catalog-wave6-2026-11-10", "tools"))
import film_catalog as fc  # type: ignore[import-not-found]  # noqa: E402

csv.field_size_limit(10_000_000)
NAMES = {
    "93": "필립 글래스",
    "280": "마이클 나이먼",
    "290": "보이치에흐 킬라르",
    "293": "니코 멀리",
}


def q(text: str | None) -> str:
    if text is None:
        return "NULL"
    return "'" + text.replace("\\", "\\\\").replace("'", "''") + "'"


def tsv(path: str) -> list[dict[str, str]]:
    with open(path, encoding="utf-8") as handle:
        return [
            r
            for r in csv.DictReader(handle, delimiter="\t", quoting=csv.QUOTE_NONE)
            if not next(iter(r.values()), "").startswith("#")
        ]


def norm(text: str) -> str:
    return str(fc.auto.normal_title(text or ""))


def fill_genre(ids: list[str], cid: str) -> str:
    if not ids:
        return ""
    return (
        f"UPDATE pieces piece\nSET piece.genre = 'screen', piece.form_key = 'soundtrack'\n"
        f"WHERE piece.id IN ({', '.join(sorted(set(ids), key=int))}) AND piece.composer_id = {cid}\n"
        f"  AND piece.genre IS NULL AND piece.form_key IS NULL;\n"
    )


def linked(pid: str, cid: str) -> str:
    return f"(SELECT linked.id FROM pieces linked WHERE linked.id = {pid} AND linked.composer_id = {cid})"


def main() -> None:
    plan = json.loads(Path(HERE, "groups.json").read_text(encoding="utf-8"))
    pieces = {r["id"]: r for r in tsv(os.path.join(SRC, "pieces.tsv"))}
    parts: dict[str, list[dict[str, str]]] = defaultdict(list)
    for r in tsv(os.path.join(SRC, "parts.tsv")):
        parts[r["piece_id"]].append(r)
    decisions = {r["key"]: r for r in tsv(os.path.join(HERE, "albums.tsv"))}
    extra = tsv(os.path.join(HERE, "extra.tsv"))
    missing = set(plan["groups"]) - set(decisions)
    if missing:
        sys.exit(f"albums.tsv 에 없는 묶음: {sorted(missing)}")

    blocks: list[str] = []
    stats: dict[str, Any] = defaultdict(lambda: defaultdict(int))
    report: list[list[str]] = []
    container_seq: dict[str, int] = {}
    for key, g in plan["groups"].items():
        d = decisions[key]
        cid = g["cid"]
        action = d["action"]
        seeds_on = [t for t in g["tracks"] if t.get("piece")]
        # 6차 규칙: 곡이 하나뿐인 음반은 새 묶음을 만들지 않는다(이미 있는 영화 작품에 잇는 것은 된다)
        if (action == "new" and len(seeds_on) < 2) or (action == "single" and len(seeds_on) != 1):
            sys.exit(f"{key}: {action} 인데 곡 {len(seeds_on)}개")
        albums = " / ".join(
            f"{r['title']} (https://musicbrainz.org/release-group/{r['id']})" for r in g["rg_info"]
        )
        if action == "skip":
            report.append([key, cid, "skip", "", d["title_ko"], "0", d["note"]])
            continue
        if action == "single":
            ids = [t["piece"] for t in seeds_on]
            blocks.append(
                f"-- ===== {NAMES[cid]} · 묶지 않음(곡 하나): {albums}\n{fill_genre(ids, cid)}"
            )
            stats[cid]["single"] += len(ids)
            report.append([key, cid, "single", "", "", str(len(ids)), d["note"]])
            continue
        lines = [
            f"-- ===== {NAMES[cid]} · {d['title_ko'] or pieces[d['container']]['title']}",
            f"-- 음반: {albums}",
        ]
        if d["note"]:
            lines.append(f"-- {d['note']}")
        year = d["year"] or None
        if action == "new":
            title = d["title_ko"]
            lines.append(
                "INSERT INTO pieces\n    (composer_id, title, title_en, type, genre, form_key, composition_year, origin, editor_locked)\n"
                f"SELECT c.id, {q(title)}, {q(d['title_en'])}, 'album', 'screen', 'soundtrack', {year or 'NULL'}, 'manual', 1\n"
                f"FROM composers c\nWHERE c.id = {cid}\nAND NOT EXISTS (\n"
                f"    SELECT 1 FROM pieces existing WHERE existing.composer_id = c.id AND existing.title = {q(title)}\n);\n"
            )
            target = f"p.composer_id = {cid} AND p.title = {q(title)} AND p.origin = 'manual'"
            for seq, t in enumerate(g["tracks"], start=1):
                pid = t.get("piece")
                link = linked(pid, cid) if pid else "NULL"
                lines.append(
                    "INSERT INTO piece_parts\n    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)\n"
                    f"SELECT p.id, NULL, {link}, {q(t['key'])}, {seq}, NULL, {q(t['name'])}, {q(t['name'])}, 'EDITOR_REVIEWED', 'manual', 1\n"
                    f"FROM pieces p\nWHERE {target}\nAND NOT EXISTS (\n"
                    f"    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = {q(t['key'])}\n);\n"
                )
            stats[cid]["albums"] += 1
            stats[cid]["parts"] += len(g["tracks"])
        else:
            container = d["container"]
            assert pieces[container]["composer_id"] == cid, key
            have = parts.get(container, [])
            by_key = {p["part_key"]: p for p in have}
            head = norm(pieces[container]["title_en"])
            by_name: dict[str, dict[str, str]] = {}
            for p in have:
                for n in (p["name_en"], p["name_ko"]):
                    k = norm(n)
                    if head and k.startswith(head) and len(k) > len(head):
                        k = k[len(head) :]
                    by_name.setdefault(k, p)
            # 한 그릇에 묶음 여럿이 들어가면(「캔디맨」) 앞 묶음이 더한 순서 뒤에 잇는다
            next_seq = container_seq.get(
                container, max((int(p["sequence_number"]) for p in have), default=0)
            )
            lines.append(
                f"UPDATE pieces piece\nSET piece.genre = 'screen', piece.form_key = 'soundtrack'\n"
                f"WHERE piece.id = {container} AND piece.composer_id = {cid} AND piece.genre IS NULL AND piece.form_key IS NULL;\n"
            )
            if year:
                lines.append(
                    f"UPDATE pieces piece SET piece.composition_year = {year}\n"
                    f"WHERE piece.id = {container} AND piece.composer_id = {cid} AND piece.composition_year IS NULL;\n"
                )
            for t in seeds_on:
                pid = t["piece"]
                part = (
                    by_key.get(t["key"])
                    or by_name.get(norm(t["name"]))
                    or by_name.get(norm(pieces[pid]["title_en"]))
                )
                if part is not None:
                    if part["linked_piece_id"] not in ("NULL", ""):
                        lines.append(
                            f"-- {pid} 「{pieces[pid]['title']}」: part {part['id']} 이 이미 {part['linked_piece_id']} 을 가리켜 잇지 않음\n"
                        )
                        stats[cid]["skipped_taken"] += 1
                        continue
                    lines.append(
                        f"UPDATE piece_parts part\nSET part.linked_piece_id = {linked(pid, cid)}\n"
                        f"WHERE part.id = {part['id']} AND part.piece_id = {container} AND part.linked_piece_id IS NULL;\n"
                    )
                    stats[cid]["filled_parts"] += 1
                else:
                    next_seq += 1
                    lines.append(
                        "INSERT INTO piece_parts\n    (piece_id, parent_part_id, linked_piece_id, part_key, sequence_number, movement_number, name_ko, name_en, editorial_status, origin, editor_locked)\n"
                        f"SELECT p.id, NULL, {linked(pid, cid)}, {q(t['key'])}, {next_seq}, NULL, {q(t['name'])}, {q(t['name'])}, 'EDITOR_REVIEWED', 'manual', 1\n"
                        f"FROM pieces p\nWHERE p.id = {container} AND p.composer_id = {cid}\nAND NOT EXISTS (\n"
                        f"    SELECT 1 FROM piece_parts existing WHERE existing.piece_id = p.id AND existing.part_key = {q(t['key'])}\n);\n"
                    )
                    stats[cid]["parts"] += 1
            container_seq[container] = next_seq
            stats[cid]["existing"] += 1
        ids = [t["piece"] for t in seeds_on]
        lines.append(fill_genre(ids, cid))
        stats[cid]["bound"] += len(ids)
        report.append([key, cid, action, d["container"], d["title_ko"], str(len(ids)), d["note"]])
        blocks.append("\n".join(lines))

    extra_lines = ["-- ===== 묶음과 따로: 영화 음악 작품과 그 안 곡의 빈 갈래"]
    for r in extra:
        pid = r["piece_id"]
        cid = pieces[pid]["composer_id"]
        ids = [pid]
        if r["with_children"] == "1":
            ids += [
                p["linked_piece_id"]
                for p in parts.get(pid, [])
                if p["linked_piece_id"] not in ("NULL", "")
            ]
        extra_lines.append(
            f"-- {pid} 「{pieces[pid]['title']}」: {r['note']}\n{fill_genre(ids, cid)}"
        )
        stats[cid]["extra"] += len(ids)
    blocks.append("\n".join(extra_lines))

    header = """-- 글래스·나이먼·킬라르·멀리 '기타' 갈래의 영화 음악 큐를 사운드트랙 음반 단위로 묶는다(12/3).
-- 6차 음반 묶음(202611100210~0220)·#86 McQueen 과 같은 꼴: 음반이 한 줄 묶음 작품(type album, manual, 잠금)이
-- 되고 큐는 그 안 곡(piece_parts.linked_piece_id)이 된다. 갈래는 사운드트랙(screen/soundtrack).
-- 이미 영화 작품이 있으면(「영화 <디 아워스> 사운드트랙」 등) 새로 만들지 않고 그 안에 잇는다.
-- 큐 작품은 모두 잠겨 있어(editor_locked=1) 빈 칸만 채운다: 갈래·형식·연도는 NULL 일 때, part 의
-- linked_piece_id 는 NULL 일 때만. 곡 제목은 바꾸지 않는다. 다시 넣어도 같다.
-- 근거와 다시 만들기: seed_pipeline/curation/soundtrack-albums-2026-12-03/README.md
"""
    with open(sys.argv[1], "w", encoding="utf-8") as handle:
        handle.write(header + "\n" + "\n\n".join(blocks) + "\n")
    with open(os.path.join(HERE, "result.tsv"), "w", encoding="utf-8") as handle:
        w = csv.writer(handle, delimiter="\t", lineterminator="\n")
        w.writerow(["key", "composer_id", "action", "container", "title_ko", "bound", "note"])
        w.writerows(report)
    for cid, s in stats.items():
        print(NAMES[cid], dict(s))


if __name__ == "__main__":
    main()
