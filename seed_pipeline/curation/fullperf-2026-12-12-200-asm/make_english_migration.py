"""notes.jsonl 의 한국어와 notes-en.json 의 영어로 영어 마이그레이션 SQL 을 만든다.

쓰는 법: python3 make_english_migration.py notes.jsonl notes-en.json <출력 .sql>
연주 노트만 만든다. 추천 비교는 같은 줄을 고쳐 쓰므로 운영의 영어가 그대로 남는다.
영어는 옮기기 전 운영 노트(연주 598·599·604)의 영어 그대로다. facts 는 셋 다 비어 있어 facts_en 도 넣지 않는다.
"""

import hashlib
import json
import sys
from typing import Any

NAMES = {"__a91737a8d": "에머슨", "__aa1b64b4e": "타카치", "__a6807441f": "알반 베르크"}

HEADER = """-- 드보르자크 현악 사중주 12번 「아메리카」(작품 200) 이어 붙인 원본의 듣기 노트 영어.
-- 한국어는 짝 PR 의 fullperf-2026-12-12-200-asm/notes.jsonl 을 노트 적재기로 넣는다.
-- 그 노트 적재 직후에 배포한다. 한국어가 같을 때만 영어를 넣으므로 두 번 돌려도 같다.
-- 새 연주는 발행 뒤에야 id 가 생겨서, 작품·구간 키·이은 원본 id 로 찾는다.
"""


def sha(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def quote(text: str) -> str:
    return "'" + text.replace("\\", "\\\\").replace("'", "''") + "'"


def statement(row: dict[str, Any], en: dict[str, Any]) -> str:
    key = row["sectorKey"]
    headline, note = en["performance"][f"{key}|{row['videoId']}"]
    return f"""-- {key} {NAMES[row["videoId"]]}
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET n.headline_en = {quote(headline)},
    n.note_en = {quote(note)}
WHERE s.piece_id = 200 AND s.sector_key = {quote(key)}
  AND ps.provider = 'classicmap_assembled' AND ps.provider_video_id = {quote(row["videoId"])}
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '{sha(row["headline"])}'
  AND SHA2(n.note, 256) = '{sha(row["note"])}';
"""


def main() -> None:
    notes_path, en_path, out_path = sys.argv[1:4]
    with open(notes_path, encoding="utf-8") as f:
        rows: list[dict[str, Any]] = [json.loads(line) for line in f]
    with open(en_path, encoding="utf-8") as f:
        en: dict[str, Any] = json.load(f)
    performances = [row for row in rows if row["kind"] == "performance"]
    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join([HEADER] + [statement(row, en) for row in performances]))


if __name__ == "__main__":
    main()
