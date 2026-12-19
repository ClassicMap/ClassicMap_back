# ruff: noqa: E501  (만드는 SQL 의 주석 글을 한 줄로 둔다)
"""판정 파일로 데이터 migration 세 개를 만든다.

- 작곡가 국적 1단계: nationality_map.json 의 값 대응으로 INSERT … SELECT(값 기준, 202612190009 와 같은 꼴).
  적용할 때 늘어난 작곡가도 같은 값이면 들어가고, 이미 국적 줄이 있는 작곡가는 건너뛴다.
- 작곡가 두 번째 국적: decisions/composer_second_nationality.jsonl 의 add 만 INSERT … SELECT.
  작곡가의 지금 nationality 값이 판정 때와 같고, 대표 국적 줄이 있고, 같은 나라 줄이 없을 때만 넣는다.
  display_order 는 대표 국적(0) 다음에 빗금 값 뒤 나라를 1, 나머지는 나라 코드 순.
- 연주자 대표 국적: decisions/artist_primary.jsonl 의 change·add_second 만(add_second 는 칸을 안 바꿈).
  연주자마다 국적 줄 지우기·순서 바꾸기·넣기를 「지금 nationality 값이 판정 때와 같을 때」로 묶고,
  nationality 칸(영어 국가명, #210·202612190012 와 같은 꼴)을 그 사람의 맨 마지막 문장에서 바꾼다.
  그래서 다시 돌리면 모든 문장이 0줄이다.

사용: python3 -I tools/make_migrations.py <폴더> <award-nation 폴더> <작곡가 1단계 .sql> <작곡가 2단계 .sql>
      <연주자 대표 국적 .sql>
"""

import collections
import json
import os
import sys
from typing import Any


def load(path: str) -> list[dict[str, Any]]:
    with open(path, encoding="utf-8") as f:
        return [json.loads(x) for x in f if x.strip()]


def lit(v: Any) -> str:
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("\\", "\\\\").replace("'", "''") + "'"


def legacy_sql(root: str, award: str) -> str:
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    with open(os.path.join(award, "iso3166_alpha2.json"), encoding="utf-8") as f:
        iso = set(json.load(f)["codes"])
    with open(os.path.join(award, "nationality_map.json"), encoding="utf-8") as f:
        artist_map = json.load(f)["map"]
    pairs = sorted(nmap["map"].items())
    for value, code in pairs:
        if code not in iso:
            raise SystemExit(f"ISO 코드 아님: {code}")
        if value in artist_map and artist_map[value] != code:
            raise SystemExit(f"연주자 대응표와 다름: {value}")
    rows = "\n    UNION ALL ".join(f"SELECT {lit(v)} AS value, {lit(c)} AS code" for v, c in pairs)
    skip = ", ".join(f"{k}({v})" for k, v in sorted(nmap["skip"].items()))
    return (
        "-- 작곡가 국적 1단계: composers.nationality(한 칸, 한국어 표기)를 ISO 3166-1 alpha-2 로 옮긴다.\n"
        "-- 대응표는 seed_pipeline/curation/composer-nation-2026-12-19/nationality_map.json 이고,\n"
        "-- 연주자 대응표(202612190009)와 같은 값은 같은 코드다. src/nationality.rs 가 둘을 함께 쓴다.\n"
        "-- 빗금 값(「러시아/미국」)은 앞 나라만 옮긴다. 뒤 나라는 2단계 판정(202612190015)을 따른다.\n"
        "-- 괄호 값(「독일 (본)」「체코 (보헤미아)」「러시아 (소련)」)은 괄호 앞 현대 국가로 옮긴다.\n"
        f"-- 옮기지 않는 값: {skip}.\n"
        "-- 값 기준이라 적용 때 늘어난 작곡가도 잡힌다. 국적 줄이 이미 있는 작곡가는 건너뛴다(다시 넣어도 0줄).\n"
        "\n"
        "INSERT INTO composer_nationalities (composer_id, country_code, display_order, source)\n"
        "SELECT c.id, m.code, 0, 'legacy_nationality'\n"
        "FROM composers c\n"
        "JOIN (\n"
        f"    {rows}\n"
        ") m ON c.nationality = m.value COLLATE utf8mb4_unicode_ci\n"
        "WHERE NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id);\n"
    )


def second_sql(root: str) -> str:
    rows = [
        r
        for r in load(os.path.join(root, "decisions", "composer_second_nationality.jsonl"))
        if r["verdict"] == "add"
    ]
    by_composer: dict[int, list[dict[str, Any]]] = collections.defaultdict(list)
    for r in rows:
        by_composer[r["id"]].append(r)
    out = [
        "-- 작곡가 두 번째 국적: 위키데이터 P27 에 현대 국가로 있고, 위키백과 문서(en 또는 ko)가",
        "-- 국적·시민권·귀화로 적은 나라만 넣는다(source 'wikidata+wikipedia', evidence_url 은 문서 고정 판).",
        "-- 연주자(202612190011)와 같은 규칙이다. 옛 국가(그레이트브리튼 왕국·러시아 제국 등)는 넣지 않는다.",
        "-- 작곡가의 지금 nationality 값이 판정 때와 같고, 대표 국적(display_order 0, 202612190014) 줄이 있고,",
        "-- 같은 나라 줄이 없을 때만 넣는다(다시 돌려도 0줄).",
        "-- 판정·인용: seed_pipeline/curation/composer-nation-2026-12-19/decisions/composer_second_nationality.jsonl",
        f"-- 작곡가 {len(by_composer)}명, {len(rows)}줄.",
        "",
    ]
    for cid in sorted(by_composer):
        group = sorted(by_composer[cid], key=lambda r: (not r["slash_rest"], r["code"]))
        for order, r in enumerate(group, start=1):
            out.append(f"-- {cid} {r['name']} +{r['code']}: {r['why']}")
            out.append(f"--   {r['evidence_url']}")
            out.append(f"--   「{r['quote']}」")
            out.append(
                "INSERT INTO composer_nationalities (composer_id, country_code, display_order, source, evidence_url)"
            )
            out.append(
                f"SELECT c.id, {lit(r['code'])}, {order}, 'wikidata+wikipedia', {lit(r['evidence_url'])}\n"
                f"FROM composers c WHERE c.id = {cid} AND c.nationality <=> {lit(r['nationality'])}"
                f" AND EXISTS (SELECT 1 FROM composer_nationalities z WHERE z.composer_id = c.id AND z.display_order = 0)"
                f" AND NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id AND n.country_code = {lit(r['code'])});"
            )
    return "\n".join(out) + "\n"


def artist_sql(root: str) -> str:
    decisions = [
        d
        for d in load(os.path.join(root, "decisions", "artist_primary.jsonl"))
        if d["verdict"] in ("change", "add_second")
    ]
    current = {a["id"]: a for a in load(os.path.join(root, "artists.jsonl"))}
    out = [
        "-- 연주자 대표 국적 바로잡기(2026-12-19 리드 지시·결정): 지금 대표 나라가 두 근거(위키데이터 P27,",
        "-- 위키백과 문서 en 또는 ko)어디에도 없을 때만 대표를 P27 과 문서가 함께 가리키는 나라로 바꾸고 옛 대표 줄을 뺀다.",
        "-- 이때 nationality 칸도 #210·202612190012 와 같은 영어 국가명으로 맞춘다.",
        "-- 지금 대표가 근거 하나에라도 있으면 그대로 두고, P27 과 문서가 함께 가리키는 나라가 없으면 뒤에 더한다.",
        "-- 연주자마다 모든 문장이 「id 와 지금 nationality 값이 판정 때와 같을 때」만 바꾸고,",
        "-- nationality 칸은 그 사람의 맨 마지막 문장에서 바꾼다(다시 돌려도 0줄).",
        "-- 판정·인용: seed_pipeline/curation/composer-nation-2026-12-19/decisions/artist_primary.jsonl",
        f"-- 연주자 {len(decisions)}명(대표 바꿈 {sum(d['verdict'] == 'change' for d in decisions)}, 둘째 더함 {sum(d['verdict'] == 'add_second' for d in decisions)}).",
    ]
    for d in decisions:
        aid = d["id"]
        old = d["nationality"]
        if current[aid]["nationality"] != old:
            raise SystemExit(f"판정 뒤 값이 바뀜: {aid}")
        rows = {n["code"]: n for n in current[aid]["nationalities"] or []}
        guard = (
            f"EXISTS (SELECT 1 FROM artists a WHERE a.id = {aid} AND a.nationality <=> {lit(old)})"
        )
        before = ",".join(
            n["code"] for n in sorted(rows.values(), key=lambda n: n["display_order"])
        )
        after = ",".join(t["code"] for t in d["target"])
        out += [
            "",
            f"-- {aid} {d['name']}: nationality {old} → {d['value']}, 국적 {before} → {after}"
            if d["verdict"] == "change"
            else f"-- {aid} {d['name']}: nationality {old} 그대로, 국적 {before} → {after}",
        ]
        for t in d["target"]:
            out.append(f"--   {t['code']}: {t['why']}")
            for e in t["evidence"]:
                out.append(f"--     {e['url']} 「{e['text'][:160]}」")
        for x in d["drop"]:
            out.append(f"--   {x['code']} 뺌: {x['why']}")
        for x in d["drop"]:
            n = rows[x["code"]]
            out.append(
                f"DELETE FROM artist_nationalities\nWHERE artist_id = {aid} AND country_code = {lit(x['code'])}"
                f" AND display_order = {n['display_order']} AND {guard};"
            )
        for order, t in enumerate(d["target"]):
            n = rows.get(t["code"])
            if n is None:
                url = t["evidence"][0]["url"]
                out.append(
                    "INSERT INTO artist_nationalities (artist_id, country_code, display_order, source, evidence_url)\n"
                    f"SELECT a.id, {lit(t['code'])}, {order}, 'wikidata+wikipedia', {lit(url)}\n"
                    f"FROM artists a WHERE a.id = {aid} AND a.nationality <=> {lit(old)}"
                    f" AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id AND n.country_code = {lit(t['code'])});"
                )
            elif n["display_order"] != order:
                out.append(
                    f"UPDATE artist_nationalities SET display_order = {order}\n"
                    f"WHERE artist_id = {aid} AND country_code = {lit(t['code'])}"
                    f" AND display_order = {n['display_order']} AND {guard};"
                )
        if d["verdict"] == "change":
            out.append(
                f"UPDATE artists SET nationality = {lit(d['value'])}\nWHERE id = {aid} AND nationality <=> {lit(old)};"
            )
    return "\n".join(out) + "\n"


def main() -> None:
    root, award, legacy_out, second_out, artist_out = sys.argv[1:6]
    for path, body in (
        (legacy_out, legacy_sql(root, award)),
        (second_out, second_sql(root)),
        (artist_out, artist_sql(root)),
    ):
        with open(path, "w", encoding="utf-8") as f:
            f.write(body)
        print(path)


if __name__ == "__main__":
    main()
