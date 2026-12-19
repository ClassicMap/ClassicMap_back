"""운영에서 대상 8명의 생년·국적·소개 글 속 연도와 국적 칸 값 분포를 읽기 전용으로 내보낸다.

사용: python3 -I tools/export.py <qp.sh 경로> <이 폴더>
qp.sh 는 READ ONLY 트랜잭션으로 묻는다. 결과: targets.jsonl, nationality_values.json
"""

import json
import re
import subprocess
import sys
from pathlib import Path

TARGET_IDS = [192, 193, 195, 221, 229, 230, 244, 313]


def query(qp: str, sql: str) -> list[str]:
    out = subprocess.run([qp, sql], check=True, capture_output=True, text=True).stdout
    return [line for line in out.splitlines() if line]


def unescape(value: str) -> str:
    """mysql -B 출력의 \\n·\\t·\\\\ 를 되돌린다."""
    return re.sub(
        r"\\([nt\\0])", lambda m: {"n": "\n", "t": "\t", "\\": "\\", "0": "\0"}[m.group(1)], value
    )


def main() -> None:
    qp, root = sys.argv[1], Path(sys.argv[2])
    ids = ",".join(str(i) for i in TARGET_IDS)
    rows = query(
        qp,
        "SELECT JSON_OBJECT('id', id, 'name', name, 'english_name', english_name,"
        " 'birth_year', birth_year,"
        " 'nationality', nationality, 'bio', bio, 'bio_en', bio_en)"
        f" FROM artists WHERE id IN ({ids}) ORDER BY id",
    )
    with (root / "targets.jsonl").open("w", encoding="utf-8") as out:
        for line in rows:
            row = json.loads(unescape(line))
            years = {
                "bio_years": sorted(
                    set(re.findall(r"(\d{4})년 (?:\S+ ){0,2}출생", row.pop("bio") or ""))
                ),
                "bio_en_years": sorted(
                    set(re.findall(r"born[^.]*?(\d{4})", row.pop("bio_en") or ""))
                ),
            }
            out.write(json.dumps(row | years, ensure_ascii=False) + "\n")

    counts = query(
        qp, "SELECT nationality, COUNT(*) FROM artists GROUP BY nationality ORDER BY 2 DESC, 1"
    )
    values = {line.split("\t")[0]: int(line.split("\t")[1]) for line in counts}
    (root / "nationality_values.json").write_text(
        json.dumps(values, ensure_ascii=False, indent=1) + "\n", encoding="utf-8"
    )
    print(f"대상 {len(rows)}명, 국적 값 {len(values)}가지")


if __name__ == "__main__":
    main()
