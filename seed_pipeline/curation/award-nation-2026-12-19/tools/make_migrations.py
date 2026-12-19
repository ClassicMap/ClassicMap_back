# ruff: noqa: E501  (만드는 SQL 의 주석 글을 한 줄로 둔다)
"""판정 파일로 데이터 migration 세 개를 만든다.

- 국적 1단계: nationality_map.json 의 값 대응으로 INSERT … SELECT(값 기준).
  적용할 때 늘어난 연주자도 같은 값이면 들어가고, 이미 국적 줄이 있는 연주자는 건너뛴다.
- 부문 영어: decisions/category_en.jsonl 의 값이 있는 줄만 UPDATE.
  id·연주자·지금 category 를 조건으로 걸고 category_en 이 비어 있을 때만 바꾼다.
- 국적 2단계: decisions/second_nationality.jsonl 의 add 만 INSERT … SELECT.
  연주자의 지금 nationality 값이 판정 때와 같고, 같은 나라 줄이 없을 때만 넣는다.
  display_order 는 대표 국적(0) 다음에 빗금 값 뒤 나라를 1, 나머지는 나라 코드 순.

- 대표 국적: decisions/second_nationality.jsonl 의 primary 만. 지금 값이 International 인 연주자의
  nationality 칸을 영어 국가명(#210 과 같은 꼴)으로 고치고 display_order 0 줄을 넣는다.

사용: python3 -I tools/make_migrations.py <폴더> <국적 1단계 .sql> <부문 영어 .sql> <국적 2단계 .sql>
      <대표 국적 .sql>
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


def legacy_sql(root: str) -> str:
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    with open(os.path.join(root, "iso3166_alpha2.json"), encoding="utf-8") as f:
        iso = set(json.load(f)["codes"])
    pairs = sorted(nmap["map"].items())
    for _, code in pairs:
        if code not in iso:
            raise SystemExit(f"ISO 코드 아님: {code}")
    rows = "\n    UNION ALL ".join(f"SELECT {lit(v)} AS value, {lit(c)} AS code" for v, c in pairs)
    skip = ", ".join(f"{k}({v})" for k, v in nmap["skip"].items())
    return (
        "-- 연주자 국적 1단계: artists.nationality(한 칸, 표기 섞임)를 ISO 3166-1 alpha-2 로 옮긴다.\n"
        "-- 대응표는 seed_pipeline/curation/award-nation-2026-12-19/nationality_map.json 이다.\n"
        "-- 빗금 값(「중국/미국」)은 앞 나라만 옮긴다. 뒤 나라는 2단계 판정(202612190011)을 따른다.\n"
        f"-- 옮기지 않는 값: {skip}.\n"
        "-- 값 기준이라 적용 때 늘어난 연주자도 잡힌다. 국적 줄이 이미 있는 연주자는 건너뛴다(다시 넣어도 0줄).\n"
        "\n"
        "INSERT INTO artist_nationalities (artist_id, country_code, display_order, source)\n"
        "SELECT a.id, m.code, 0, 'legacy_nationality'\n"
        "FROM artists a\n"
        "JOIN (\n"
        f"    {rows}\n"
        ") m ON a.nationality = m.value COLLATE utf8mb4_unicode_ci\n"
        "WHERE NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id);\n"
    )


def category_sql(root: str) -> str:
    rows = [
        r for r in load(os.path.join(root, "decisions", "category_en.jsonl")) if r["category_en"]
    ]
    c = collections.Counter(r["rule"] for r in rows)
    lines = [
        "-- 수상 부문 영어(category_en)를 줄마다 채운다.",
        "-- 재구축·QID 채우기가 넣은 줄은 원문 영어 부문명이다. 원문이 영어가 아닌 상은 같은 상 영어 문서에",
        "-- 대응 부문이 있을 때만 채웠다. already_english 줄은 재구축 전부터 있던 영어 표기를 그대로 복사한 것이다.",
        "-- id·연주자·지금 category 를 조건으로 걸고, category_en 이 비어 있을 때만 바꾼다(다시 돌려도 0줄).",
        "-- 근거·규칙: seed_pipeline/curation/award-nation-2026-12-19/decisions/category_en.jsonl, REPORT.md",
        f"-- 채우는 줄 {len(rows)}: " + ", ".join(f"{k} {v}" for k, v in sorted(c.items())),
        "",
    ]
    for r in sorted(rows, key=lambda x: x["id"]):
        if len(r["category_en"]) > 300:
            raise SystemExit(f"too long {r['id']}")
        lines.append(
            f"UPDATE artist_awards SET category_en = {lit(r['category_en'])}"
            f" WHERE id = {r['id']} AND artist_id = {r['artist_id']}"
            f" AND category <=> {lit(r['category'])} AND category_en IS NULL;"
        )
    return "\n".join(lines) + "\n"


def second_sql(root: str) -> str:
    rows = [
        r
        for r in load(os.path.join(root, "decisions", "second_nationality.jsonl"))
        if r["verdict"] == "add"
    ]
    by_artist: dict[int, list[dict[str, Any]]] = collections.defaultdict(list)
    for r in rows:
        by_artist[r["id"]].append(r)
    lines = [
        "-- 연주자 두 번째 국적: 위키데이터 P27 에 현대 국가로 있고, 위키백과 문서(en 또는 ko)가",
        "-- 국적·시민권·귀화로 적은 나라만 넣는다(source 'wikidata+wikipedia', evidence_url 은 문서 고정 판).",
        "-- 연주자의 지금 nationality 값이 판정 때와 같고 같은 나라 줄이 없을 때만 넣는다(다시 돌려도 0줄).",
        "-- 대표 국적(display_order 0, 202612190009)이 있는 연주자에게만 넣는다.",
        "-- 판정·인용: seed_pipeline/curation/award-nation-2026-12-19/decisions/second_nationality.jsonl",
        f"-- 연주자 {len(by_artist)}명, {len(rows)}줄.",
        "",
    ]
    for aid in sorted(by_artist):
        group = sorted(by_artist[aid], key=lambda r: (not r["slash_rest"], r["code"]))
        for order, r in enumerate(group, start=1):
            if r["legacy_code"] is None or r["code"] == r["legacy_code"]:
                raise SystemExit(f"대표 국적 문제: {r}")
            lines.append(
                "INSERT INTO artist_nationalities"
                " (artist_id, country_code, display_order, source, evidence_url)\n"
                f"SELECT a.id, {lit(r['code'])}, {order}, 'wikidata+wikipedia', {lit(r['evidence_url'])}\n"
                f"FROM artists a WHERE a.id = {aid} AND a.nationality <=> {lit(r['nationality'])}"
                " AND EXISTS (SELECT 1 FROM artist_nationalities z"
                " WHERE z.artist_id = a.id AND z.display_order = 0)"
                " AND NOT EXISTS (SELECT 1 FROM artist_nationalities n"
                f" WHERE n.artist_id = a.id AND n.country_code = {lit(r['code'])});"
            )
    return "\n".join(lines) + "\n"


# 대표 국적으로 쓰는 영어 국가명. nationality_map.json 에서 같은 코드로 가야 한다.
PRIMARY_NAME = {"CA": "Canada", "IT": "Italy"}


def primary_sql(root: str) -> str:
    rows = [
        r
        for r in load(os.path.join(root, "decisions", "second_nationality.jsonl"))
        if r["verdict"] == "primary"
    ]
    with open(os.path.join(root, "nationality_map.json"), encoding="utf-8") as f:
        nmap = json.load(f)
    lines = [
        "-- 대표 국적이 없던 연주자(nationality = International) 가운데 위키데이터 P27 과 위키백과 문서가",
        "-- 같은 나라인 사람의 nationality 칸을 고치고 대표 국적 줄(display_order 0)을 넣는다.",
        "-- 202612190005(#210)의 소리타·가르시아와 같은 규칙이고, 표기도 같은 영어 국가명이다.",
        "-- 하오 라오(231, 위키데이터 없음)·제이제이 준 리 부이(233, 위키백과 문서 없음)는 근거가 모자라 보류.",
        "-- id 와 옛 값이 같을 때만 바꾸고, 국적 줄이 없을 때만 넣는다(다시 돌려도 0줄).",
        "-- 판정·인용: seed_pipeline/curation/award-nation-2026-12-19/decisions/second_nationality.jsonl",
        "",
    ]
    for r in sorted(rows, key=lambda r: r["id"]):
        name = PRIMARY_NAME[r["code"]]
        if r["nationality"] != "International" or nmap["map"].get(name) != r["code"]:
            raise SystemExit(f"대표 국적 문제: {r}")
        lines += [
            f"-- {r['id']} {r['name']}: nationality International → {name}",
            f"--   {r['evidence_url']}",
            f"--   「{r['quote']}」",
            f"UPDATE artists SET nationality = {lit(name)}",
            f"WHERE id = {r['id']} AND nationality <=> 'International';",
            "INSERT INTO artist_nationalities"
            " (artist_id, country_code, display_order, source, evidence_url)",
            f"SELECT a.id, {lit(r['code'])}, 0, 'wikidata+wikipedia', {lit(r['evidence_url'])}",
            f"FROM artists a WHERE a.id = {r['id']} AND a.nationality <=> {lit(name)}"
            " AND NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id);",
            "",
        ]
    return "\n".join(lines)


def main() -> None:
    root, legacy, category, second, primary = sys.argv[1:6]
    for path, body in (
        (legacy, legacy_sql(root)),
        (category, category_sql(root)),
        (second, second_sql(root)),
        (primary, primary_sql(root)),
    ):
        with open(path, "w", encoding="utf-8") as f:
            f.write(body)
        print(path, body.count(";"))


if __name__ == "__main__":
    main()
