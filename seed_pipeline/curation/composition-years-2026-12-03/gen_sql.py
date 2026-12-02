"""years.tsv 로 작곡 연도 빈칸 채우기 마이그레이션을 만든다.

python3 gen_sql.py \
    > ../../../migrations/202612031002_fill_composition_years_for_period_composers.sql
"""

import csv
import sys
from pathlib import Path

HERE = Path(__file__).parent


def main() -> None:
    rows = list(csv.DictReader((HERE / "years.tsv").open(encoding="utf-8"), delimiter="\t"))
    out = sys.stdout
    out.write(
        "-- 생애 시기 정설이 있는 작곡가(periods.tsv)의 빈 작곡 연도를 근거 있는 것만 채운다.\n"
        "-- 원본: seed_pipeline/curation/composition-years-2026-12-03/\n"
        "-- (years.tsv 근거, skipped.tsv 뺀 까닭).\n"
        "-- 범위면 끝 해, c.·이전·논쟁·진위 의심·시기 경계를 넘는 범위는 비워 둔다.\n"
        "-- 이미 연도가 있으면 건드리지 않는다.\n"
    )
    for r in rows:
        year = int(r["year"])
        piece_id = int(r["piece_id"])
        composer_id = int(r["composer_id"])
        out.write(f"-- {r['composer']} {r['catalogue']}: {r['source_url']}\n")
        out.write(
            f"UPDATE pieces SET composition_year = {year} "
            f"WHERE id = {piece_id} AND composer_id = {composer_id} AND composition_year IS NULL;\n"
        )


if __name__ == "__main__":
    main()
