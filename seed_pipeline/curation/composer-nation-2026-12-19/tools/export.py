# ruff: noqa: E501  (판정 인용·한국어 설명을 한 줄로 둔다)
"""운영 DB 에서 작곡가(국적·위키데이터 QID)와 대표 국적을 다시 볼 연주자 14명을 읽기 전용으로 뽑는다.

qp.sh(READ ONLY 트랜잭션)를 부르고 mysql -B 출력의 이스케이프를 풀어 JSON 으로 읽는다.
사용: python3 -I tools/export.py <qp.sh 경로> <출력 폴더>
  → composers.jsonl, artists.jsonl(14명과 지금 국적 줄)
"""

import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

# award-nation-2026-12-19/REPORT.md 「대표 국적(지금 값)이 P27 과 어긋나는 사람」
ARTIST_IDS = (191, 201, 213, 249, 270, 284, 291, 306, 367, 561, 567, 585, 739, 862)

COMPOSERS = """
SELECT JSON_OBJECT(
  'id', c.id, 'name', c.name, 'english_name', c.english_name, 'nationality', c.nationality,
  'birth_year', c.birth_year, 'death_year', c.death_year, 'hidden_reason', c.hidden_reason,
  'editor_locked', c.editor_locked, 'origin', c.origin,
  'wikidata', (SELECT JSON_ARRAYAGG(ei.external_id) FROM external_identifiers ei
               WHERE ei.authority_entity_id = c.authority_entity_id
                 AND ei.namespace = 'wikidata'))
FROM composers c ORDER BY c.id
"""
ARTISTS = f"""
SELECT JSON_OBJECT(
  'id', r.id, 'name', r.name, 'english_name', r.english_name, 'nationality', r.nationality,
  'editor_locked', r.editor_locked, 'origin', r.origin, 'hidden_reason', r.hidden_reason,
  'wikidata', (SELECT JSON_ARRAYAGG(ei.external_id) FROM external_identifiers ei
               WHERE ei.authority_entity_id = r.authority_entity_id
                 AND ei.namespace = 'wikidata'),
  'nationalities', (SELECT JSON_ARRAYAGG(JSON_OBJECT(
      'code', CAST(n.country_code AS CHAR CHARACTER SET utf8mb4), 'display_order', n.display_order,
      'source', n.source, 'evidence_url', n.evidence_url))
    FROM artist_nationalities n WHERE n.artist_id = r.id))
FROM artists r WHERE r.id IN ({", ".join(str(i) for i in ARTIST_IDS)}) ORDER BY r.id
"""
COUNTS = {
    "composers": "SELECT COUNT(*) FROM composers",
    "artists": f"SELECT COUNT(*) FROM artists WHERE id IN ({', '.join(str(i) for i in ARTIST_IDS)})",
}
ESC = {"\\\\": "\\", "\\n": "\n", "\\t": "\t", "\\0": "\0"}


def unescape(m: re.Match[str]) -> str:
    return ESC[m.group(0)]


def run(qp: str, sql: str) -> str:
    return subprocess.run([qp, sql], check=True, capture_output=True, text=True).stdout


def query(qp: str, sql: str) -> list[dict[str, Any]]:
    raw = run(qp, sql)
    return [json.loads(re.sub(r"\\[\\nt0]", unescape, x)) for x in raw.splitlines() if x.strip()]


def main() -> None:
    qp, out = sys.argv[1], Path(sys.argv[2])
    for name, sql in (("composers", COMPOSERS), ("artists", ARTISTS)):
        rows = query(qp, sql)
        # 운영 질의가 가끔 빈 출력으로 끝난다. 줄 수를 다시 물어 맞을 때만 쓴다.
        want = int(run(qp, COUNTS[name]).strip())
        if len(rows) != want:
            raise SystemExit(f"{name}: {len(rows)} != {want}")
        for row in rows:
            if isinstance(row.get("nationalities"), list):
                row["nationalities"].sort(key=lambda n: (n["display_order"], n["code"]))
        with open(out / f"{name}.jsonl", "w", encoding="utf-8") as f:
            for row in rows:
                f.write(json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n")
        print(name, len(rows))


if __name__ == "__main__":
    main()
