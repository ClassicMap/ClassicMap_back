"""운영 DB 에서 연주자(국적·위키데이터 QID)와 지금 수상 줄을 읽기 전용으로 뽑는다.

qp.sh(READ ONLY 트랜잭션)를 부르고 mysql -B 출력의 이스케이프를 풀어 JSON 으로 읽는다.
사용: python3 -I tools/export.py <qp.sh 경로> <출력 폴더>
  → artists.jsonl, awards.jsonl
"""

import json
import re
import subprocess
import sys
from pathlib import Path
from typing import Any

ARTISTS = """
SELECT JSON_OBJECT(
  'id', r.id, 'name', r.name, 'english_name', r.english_name, 'category', r.category,
  'nationality', r.nationality, 'birth_year', r.birth_year, 'hidden_reason', r.hidden_reason,
  'wikidata', (SELECT JSON_ARRAYAGG(ei.external_id) FROM external_identifiers ei
               WHERE ei.authority_entity_id = r.authority_entity_id
                 AND ei.namespace = 'wikidata'))
FROM artists r ORDER BY r.id
"""
AWARDS = """
SELECT JSON_OBJECT(
  'id', a.id, 'artist_id', a.artist_id, 'year', a.year, 'award_name', a.award_name,
  'award_name_en', a.award_name_en, 'award_type', a.award_type,
  'organization', a.organization, 'category', a.category, 'ranking', a.ranking,
  'source', a.source, 'notes', a.notes, 'display_order', a.display_order,
  'evidence_url', a.evidence_url, 'verified_at', a.verified_at)
FROM artist_awards a ORDER BY a.id
"""
COUNTS = {"artists": "SELECT COUNT(*) FROM artists", "awards": "SELECT COUNT(*) FROM artist_awards"}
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
    for name, sql in (("artists", ARTISTS), ("awards", AWARDS)):
        rows = query(qp, sql)
        # 운영 질의가 가끔 빈 출력으로 끝난다. 줄 수를 다시 물어 맞을 때만 쓴다.
        want = int(run(qp, COUNTS[name]).strip())
        if len(rows) != want:
            raise SystemExit(f"{name}: {len(rows)} != {want}")
        with open(out / f"{name}.jsonl", "w", encoding="utf-8") as f:
            for row in rows:
                f.write(json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n")
        print(name, len(rows))


if __name__ == "__main__":
    main()
