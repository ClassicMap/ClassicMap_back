"""life-periods.tsv 로 작곡가 생애 시기 표를 채우는 마이그레이션을 만든다.

uv run python gen_sql.py \
    > ../../../migrations/202612048002_fill_composer_life_periods.sql

작곡가마다 시기가 1부터 빈틈없이 이어지고 연도가 겹치지 않는지 먼저 본다.
작품은 composition_year 가 들어가는 시기 하나에만 속해야 하기 때문이다.
"""

import csv
import sys
from dataclasses import dataclass
from itertools import pairwise
from pathlib import Path

HERE = Path(__file__).parent

BASIS = {
    "시기 명시": "explicit",
    "절 제목": "section",
    "생애 전환점": "turning_point",
}
NAME_MAX = 64
SUMMARY_MAX = 255


@dataclass(frozen=True)
class Period:
    composer_id: int
    composer: str
    ordinal: int
    start_year: int
    end_year: int
    name_ko: str
    name_en: str
    summary_ko: str
    summary_en: str
    basis: str
    source_url: str


def read_periods() -> list[Period]:
    with (HERE / "life-periods.tsv").open(encoding="utf-8") as handle:
        rows = list(csv.DictReader(handle, delimiter="\t", quoting=csv.QUOTE_NONE))
    return [
        Period(
            composer_id=int(row["composer_id"]),
            composer=row["composer"],
            ordinal=int(row["ordinal"]),
            start_year=int(row["start_year"]),
            end_year=int(row["end_year"]),
            name_ko=row["name_ko"],
            name_en=row["name_en"],
            summary_ko=row["summary_ko"],
            summary_en=row["summary_en"],
            basis=BASIS[row["basis"]],
            source_url=row["source_url"],
        )
        for row in rows
    ]


def check(periods: list[Period]) -> None:
    by_composer: dict[int, list[Period]] = {}
    for period in periods:
        by_composer.setdefault(period.composer_id, []).append(period)
        if period.start_year > period.end_year:
            raise ValueError(f"{period.composer} {period.ordinal}: 시작이 끝보다 늦어요")
        for text in (period.name_ko, period.name_en):
            if not text or len(text) > NAME_MAX:
                raise ValueError(f"{period.composer} {period.ordinal}: 이름 길이 {len(text)}")
        for text in (period.summary_ko, period.summary_en):
            if not text or len(text) > SUMMARY_MAX:
                raise ValueError(f"{period.composer} {period.ordinal}: 설명 길이 {len(text)}")
        if not period.summary_ko.endswith("요."):
            raise ValueError(f"{period.composer} {period.ordinal}: 설명은 해요체 한 문장이에요")
    for items in by_composer.values():
        items.sort(key=lambda period: period.ordinal)
        if [period.ordinal for period in items] != list(range(1, len(items) + 1)):
            raise ValueError(f"{items[0].composer}: 순서가 1부터 이어지지 않아요")
        for before, after in pairwise(items):
            if after.start_year != before.end_year + 1:
                raise ValueError(
                    f"{before.composer}: {before.ordinal}·{after.ordinal} 시기가 겹치거나 비어요"
                )


def sql_text(value: str) -> str:
    return "'" + value.replace("\\", "\\\\").replace("'", "''") + "'"


def main() -> None:
    periods = read_periods()
    check(periods)
    out = sys.stdout
    composers = len({period.composer_id for period in periods})
    out.write(
        f"-- 작곡가 생애 시기 {composers}명 {len(periods)}개. 원본과 근거 문장: "
        "seed_pipeline/curation/composer-life-periods-2026-12-04/\n"
        "-- (life-periods.tsv, 경계 연도는 composition-years-2026-12-03/periods.tsv 그대로).\n"
        "-- 설명은 위키백과 문장에 있는 사실만 한 문장으로 적었다.\n"
        "INSERT INTO composer_life_periods\n"
        "    (composer_id, ordinal, start_year, end_year, name_ko, name_en,\n"
        "     summary_ko, summary_en, basis, source_url)\n"
        "VALUES\n"
    )
    values = [
        "    ("
        + ", ".join(
            [
                str(period.composer_id),
                str(period.ordinal),
                str(period.start_year),
                str(period.end_year),
                sql_text(period.name_ko),
                sql_text(period.name_en),
                sql_text(period.summary_ko),
                sql_text(period.summary_en),
                sql_text(period.basis),
                sql_text(period.source_url),
            ]
        )
        + ")"
        for period in periods
    ]
    out.write(",\n".join(values) + ";\n")


if __name__ == "__main__":
    main()
