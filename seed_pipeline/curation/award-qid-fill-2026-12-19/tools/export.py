"""운영 DB 에서 연주자와 수상 줄을 읽기 전용으로 내보낸다(award-rebuild-2026-12-19 와 같은 꼴).

qp.sh(READ ONLY 트랜잭션)를 부르고, mysql -B 출력의 이스케이프를 풀어 JSON 으로 읽는다.
사용: python3 -I tools/export.py <qp.sh 경로> <폴더>  → artists.jsonl, awards.jsonl, entities.jsonl
"""

import json
import os
import re
import subprocess
import sys
from typing import Any

ARTISTS = """
SELECT JSON_OBJECT(
  'id', a.id, 'name', a.name, 'english_name', a.english_name, 'category', a.category,
  'hidden_reason', a.hidden_reason, 'origin', a.origin,
  'authority_entity_id', a.authority_entity_id,
  'wikidata', (SELECT JSON_ARRAYAGG(ei.external_id) FROM external_identifiers ei
               WHERE ei.authority_entity_id = a.authority_entity_id AND ei.namespace = 'wikidata'))
FROM artists a ORDER BY a.id
"""
AWARDS = """
SELECT JSON_OBJECT(
  'id', w.id, 'artist_id', w.artist_id, 'year', w.year, 'award_name', w.award_name,
  'award_name_en', w.award_name_en, 'award_type', w.award_type, 'organization', w.organization,
  'category', w.category, 'ranking', w.ranking, 'source', w.source, 'notes', w.notes,
  'display_order', w.display_order, 'evidence_url', w.evidence_url,
  'verified_at', DATE_FORMAT(w.verified_at, '%Y-%m-%d'))
FROM artist_awards w ORDER BY w.id
"""
# 연주자에 이어진 엔티티와 위키데이터 식별자(시험 표에 올림).
# 새로 넣을 식별자가 운영에 있는지는 check_prod.py 가 따로 묻는다.
ENTITIES = """
SELECT JSON_OBJECT('id', e.id, 'entity_kind', e.entity_kind,
  'wikidata', (SELECT JSON_ARRAYAGG(ei.external_id) FROM external_identifiers ei
               WHERE ei.authority_entity_id = e.id AND ei.namespace = 'wikidata'))
FROM authority_entities e WHERE e.id IN (SELECT authority_entity_id FROM artists) ORDER BY e.id
"""
ESC = {"\\\\": "\\", "\\n": "\n", "\\t": "\t", "\\0": "\0"}


def query(qp: str, sql: str) -> list[dict[str, Any]]:
    raw = subprocess.run([qp, sql], check=True, capture_output=True, text=True).stdout
    rows: list[dict[str, Any]] = []
    for line in raw.splitlines():
        if line.strip():
            rows.append(json.loads(re.sub(r"\\[\\nt0]", lambda m: ESC[m.group(0)], line)))
    if not rows:
        # ssh 가 끊기면 빈 출력이 올 수 있다. 빈 표로 넘어가지 않게 멈춘다.
        raise SystemExit("빈 결과: " + sql.split("FROM")[-1].strip()[:60])
    return rows


def main() -> None:
    qp, root = sys.argv[1], sys.argv[2]
    for name, sql in (
        ("artists.jsonl", ARTISTS),
        ("awards.jsonl", AWARDS),
        ("entities.jsonl", ENTITIES),
    ):
        rows = query(qp, sql)
        with open(os.path.join(root, name), "w", encoding="utf-8") as f:
            for row in rows:
                f.write(json.dumps(row, ensure_ascii=False, sort_keys=True) + "\n")
        print(name, len(rows))


if __name__ == "__main__":
    main()
