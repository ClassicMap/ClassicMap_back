"""운영 DB 에서 수상 기록 전부를 읽기 전용으로 뽑아 awards.jsonl 로 쓴다.

qp.sh(READ ONLY 트랜잭션) 를 부르고,
mysql -B 출력의 이스케이프(\\, \n, \t, \0)를 풀어 JSON 으로 읽는다.
사용: python3 -I tools/export_awards.py <qp.sh 경로> <출력 awards.jsonl>
"""

import json
import re
import subprocess
import sys

SQL = """
SELECT JSON_OBJECT(
  'id', a.id, 'artist_id', a.artist_id, 'artist_name', r.name, 'artist_name_en', r.english_name,
  'artist_hidden', r.hidden_reason, 'artist_category', r.category,
  'wikidata', (SELECT MIN(ei.external_id) FROM external_identifiers ei
               WHERE ei.authority_entity_id = r.authority_entity_id AND ei.namespace = 'wikidata'),
  'year', a.year, 'award_name', a.award_name, 'award_name_en', a.award_name_en,
  'award_type', a.award_type, 'organization', a.organization, 'category', a.category,
  'ranking', a.ranking, 'source', a.source, 'notes', a.notes, 'display_order', a.display_order,
  'created_at', a.created_at)
FROM artist_awards a JOIN artists r ON r.id = a.artist_id ORDER BY a.id
"""
ESC = {"\\\\": "\\", "\\n": "\n", "\\t": "\t", "\\0": "\0"}


def unescape(m: re.Match[str]) -> str:
    return ESC[m.group(0)]


def main() -> None:
    qp, out_path = sys.argv[1], sys.argv[2]
    raw = subprocess.run([qp, SQL], check=True, capture_output=True, text=True).stdout
    rows = []
    for line in raw.splitlines():
        if not line.strip():
            continue
        rows.append(json.loads(re.sub(r"\\[\\nt0]", unescape, line)))
    with open(out_path, "w", encoding="utf-8") as f:
        for row in rows:
            f.write(json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n")
    print(len(rows))


if __name__ == "__main__":
    main()
