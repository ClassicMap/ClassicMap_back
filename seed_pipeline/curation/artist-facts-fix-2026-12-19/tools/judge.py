"""8명의 생년·국적을 위키데이터와 위키백과 문서(en·ko)에 대조해 판정하고 migration 을 만든다.

사용: python3 -I tools/judge.py <이 폴더> <migration 경로>
규칙: 위키데이터 값과 위키백과 문서(en·ko) 하나 이상이 같은 값이면(근거 둘 이상) 그 값으로 고친다.
근거가 갈리거나 하나뿐이면 보류한다. 소개 글(bio·bio_en) 속 연도는 고치지 않고 목록에만 적는다.
"""

import json
import re
import sys
from pathlib import Path
from typing import Any

PEOPLE: dict[int, str] = {
    192: "Q23829586",
    193: "Q9298953",
    195: "Q113490321",
    221: "Q1659273",
    229: "Q17160446",
    230: "Q108915116",
    244: "Q85984134",
    313: "Q20635115",
}

# 문서 첫 문장의 국적 표현 → 운영 nationality 칸의 영어 표기
# (이 8명이 쓰는 South Korea·Russia 와 같은 꼴)
EN_DEMONYMS = {
    "South Korean": "South Korea",
    "Russian": "Russia",
    "Japanese": "Japan",
    "Spanish": "Spain",
    "American": "United States",
}
KO_COUNTRIES = {
    "대한민국": "South Korea",
    "러시아": "Russia",
    "일본": "Japan",
    "스페인": "Spain",
    "미국": "United States",
}
WD_COUNTRIES = {
    "Q884": "South Korea",
    "Q159": "Russia",
    "Q17": "Japan",
    "Q29": "Spain",
    "Q30": "United States",
}


def load_pages(root: Path, wiki: str) -> dict[str, dict[str, Any]]:
    data = json.loads((root / "raw" / "wiki" / f"{wiki}.json").read_text(encoding="utf-8"))
    return {page["title"]: page for page in data["query"]["pages"]}


def article_facts(wiki: str, page: dict[str, Any]) -> dict[str, Any]:
    revision = page["revisions"][0]
    text: str = revision["slots"]["main"]["content"]
    birth: str | None = None
    template = re.search(
        r"\{\{\s*(?:[Bb]irth date(?: and age)?|출생일과 나이)\s*\|\s*(\d{4})", text
    )
    if template:
        birth = template.group(1)
    else:
        plain = re.search(r"\|\s*출생일\s*=\s*(\d{4})년", text) or re.search(
            r"'''\s*\((\d{4})년", text
        )
        if plain:
            birth = plain.group(1)
    nationality: str | None = None
    quote: str | None = None
    if wiki == "en":
        lead = re.search(
            r"is an? ((?:South )?[A-Z][a-z]+) (?:\[\[)?(?:classical|pianist|violinist|\[\[)", text
        )
        if lead and lead.group(1) in EN_DEMONYMS:
            nationality, quote = EN_DEMONYMS[lead.group(1)], lead.group(0)
    else:
        lead = re.search(r"\)\s*(?:은|는|이|가) \[\[([^\]|]+)\]\]의 ", text) or re.search(
            r"\|\s*국적\s*=\s*\[*([^\]|\n]+?)\]*\s*\n", text
        )
        if lead and lead.group(1).strip() in KO_COUNTRIES:
            nationality, quote = KO_COUNTRIES[lead.group(1).strip()], lead.group(0).strip()
    return {
        "wiki": wiki,
        "title": page["title"],
        "url": f"https://{wiki}.wikipedia.org/w/index.php?oldid={revision['revid']}",
        "birth_year": birth,
        "nationality": nationality,
        "nationality_quote": quote,
    }


def decide(
    current: str, wd_values: list[str], articles: list[dict[str, Any]], key: str
) -> dict[str, Any]:
    article_values = [a[key] for a in articles if a[key]]
    agreed = sorted({v for v in wd_values if v in article_values})
    if len(set(wd_values)) > 1:
        # 위키데이터 값이 여럿이면 고치지 않는다.
        # 지금 값이 그중 하나이고 문서와도 같으면 그대로 둔다
        supported = current in wd_values and current in article_values
        verdict, value = ("keep_wikidata_multiple" if supported else "hold_conflict"), None
    elif agreed and len(set(article_values)) == 1:
        value = agreed[0]
        verdict = "keep" if value == current else "fix"
    elif not wd_values or not article_values:
        verdict, value = (
            "keep" if current in wd_values + article_values else "hold_single_source",
            None,
        )
    else:
        verdict, value = "hold_conflict", None
    return {
        "current": current,
        "wikidata": wd_values,
        "articles": article_values,
        "verdict": verdict,
        "value": value,
    }


def main() -> None:
    root, migration = Path(sys.argv[1]), Path(sys.argv[2])
    entities = json.loads((root / "raw" / "wd" / "entities.json").read_text(encoding="utf-8"))
    pages = {wiki: load_pages(root, wiki) for wiki in ("en", "ko")}
    targets = {
        row["id"]: row
        for row in (
            json.loads(x) for x in (root / "targets.jsonl").read_text(encoding="utf-8").splitlines()
        )
    }

    decisions: list[dict[str, Any]] = []
    for artist_id, qid in PEOPLE.items():
        target, entity = targets[artist_id], entities[qid]
        claims = entity["claims"]
        wd_birth = sorted(
            {
                c["mainsnak"]["datavalue"]["value"]["time"][1:5]
                for c in claims.get("P569", [])
                if c["rank"] != "deprecated"
            }
        )
        wd_country = sorted(
            {
                WD_COUNTRIES.get(
                    c["mainsnak"]["datavalue"]["value"]["id"],
                    c["mainsnak"]["datavalue"]["value"]["id"],
                )
                for c in claims.get("P27", [])
                if c["rank"] != "deprecated"
            }
        )
        articles = [
            article_facts(wiki, pages[wiki][entity["sitelinks"][f"{wiki}wiki"]["title"]])
            for wiki in ("en", "ko")
            if f"{wiki}wiki" in entity["sitelinks"]
        ]
        birth = decide(target["birth_year"], wd_birth, articles, "birth_year")
        country = decide(target["nationality"], wd_country, articles, "nationality")
        decisions.append(
            {
                "artist_id": artist_id,
                "name": target["name"],
                "qid": qid,
                "birth_year": birth,
                "nationality": country,
                "bio_years": target["bio_years"],
                "bio_en_years": target["bio_en_years"],
                "articles": articles,
            }
        )

    with (root / "decisions" / "facts.jsonl").open("w", encoding="utf-8") as out:
        for row in decisions:
            out.write(json.dumps(row, ensure_ascii=False) + "\n")

    lines = [
        "-- 위키데이터와 이은 연주자 8명(202612190002)의 생년·국적을 바로잡는다.",
        "--",
        "-- 위키데이터(P569 생년·P27 국적)와 위키백과 문서(en·ko) 하나 이상이",
        "-- 같은 값일 때만 고친다.",
        "-- 근거: seed_pipeline/curation/artist-facts-fix-2026-12-19/decisions/facts.jsonl",
        "-- 국적은 이 8명이 이미 쓰는 영어 국가명 표기(South Korea·Russia)와 같은 꼴로 쓴다.",
        "-- 소개 글(bio·bio_en) 속 연도는 따로 다시 쓰는 중이라 건드리지 않는다.",
        "-- id 와 옛 값이 같을 때만 바꾸므로 다시 넣어도 바뀌는 줄이 없다.",
    ]
    for row in decisions:
        for column in ("birth_year", "nationality"):
            fact = row[column]
            if fact["verdict"] != "fix":
                continue
            sources = ["wikidata " + row["qid"]] + [
                a["url"] for a in row["articles"] if a[column] == fact["value"]
            ]
            lines += [
                "",
                f"-- {row['artist_id']} {row['name']}: {column}"
                f" {fact['current']} → {fact['value']}",
                *(f"--   {s}" for s in sources),
                f"UPDATE artists SET {column} = '{fact['value']}'",
                f"WHERE id = {row['artist_id']} AND {column} <=> '{fact['current']}';",
            ]
    migration.write_text("\n".join(lines) + "\n", encoding="utf-8")
    for row in decisions:
        print(
            row["artist_id"],
            row["name"],
            "생년",
            row["birth_year"]["verdict"],
            row["birth_year"]["current"],
            row["birth_year"]["value"],
            row["birth_year"]["wikidata"],
            row["birth_year"]["articles"],
            "| 국적",
            row["nationality"]["verdict"],
            row["nationality"]["current"],
            row["nationality"]["value"],
            row["nationality"]["wikidata"],
            row["nationality"]["articles"],
        )


if __name__ == "__main__":
    main()
