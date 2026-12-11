"""notes.jsonl 의 한국어와 notes-en.json 의 영어로 영어 마이그레이션 SQL 을 만든다.

쓰는 법: python3 make_english_migration.py notes.jsonl notes-en.json <출력 .sql>
한국어를 고치면 SHA-256 가드가 바뀌므로 이 스크립트로 SQL 을 다시 만든다.
"""

import hashlib
import json
import sys
from typing import Any

NAMES = {
    "DPJL488cfRw": "임윤찬",
    "5bX_yRzCuM4": "유자 왕",
    "v7QALY4aBK4": "루간스키",
    "TLpufG9s0QY": "부니아티슈빌리",
    "1TJvJXyWDYw": "페도로바",
    "D2XmAkB8mk0": "안스네스",
}

HEADER = """-- 라흐마니노프 피아노 협주곡 3번(작품 226) 전체 연주 시범의 듣기 노트 영어.
-- 한국어는 #122 의 fullperf-2026-12-05-226/notes.jsonl 을 노트 적재기로 넣는다.
-- 적재기는 *_en 칸을 쓰지 않는다.
-- 이 마이그레이션은 그 노트 적재 직후에 배포한다. 한국어가 그 34줄과 똑같을 때만 영어를 넣으므로,
-- 노트를 적재하기 전에 돌거나 나중에 한국어를 고치면 그 줄은 바뀌지 않는다. 두 번 돌려도 같다.
-- 새 구간·새 연주는 발행 뒤에야 id 가 생겨서, id 대신 작품·구간 키·영상 id 로 찾는다.
-- 처음 #122 에 있던 9003(구간 80~83·노트 224·225·구간 80 추천 비교 영어)은 여기에 합쳤다.
"""


def sha(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def quote(text: str) -> str:
    return "'" + text.replace("\\", "\\\\").replace("'", "''") + "'"


def statement(row: dict[str, Any], en: dict[str, Any]) -> str:
    key = row["sectorKey"]
    if row["kind"] == "sector":
        return f"""UPDATE performance_sectors
SET description_en = {quote(en["sector"][key])}
WHERE piece_id = 226 AND sector_key = {quote(key)}
  AND origin = 'seed' AND editor_locked = FALSE
  AND SHA2(description, 256) = '{sha(row["description"])}';
"""
    if row["kind"] == "performance":
        headline, note = en["performance"][f"{key}|{row['videoId']}"]
        sets = [f"n.headline_en = {quote(headline)}", f"n.note_en = {quote(note)}"]
        if row.get("facts"):
            facts = json.dumps([en["facts"][fact] for fact in row["facts"]], ensure_ascii=False)
            sets.append(f"n.facts_en = {quote(facts)}")
        joined = ",\n    ".join(sets)
        return f"""-- {key} {NAMES[row["videoId"]]}
UPDATE performance_listening_notes n
JOIN performances p ON p.id = n.performance_id
JOIN performance_sectors s ON s.id = p.sector_id
JOIN performance_sources ps ON ps.id = p.performance_source_id
SET {joined}
WHERE s.piece_id = 226 AND s.sector_key = {quote(key)}
  AND ps.provider = 'youtube' AND ps.provider_video_id = {quote(row["videoId"])}
  AND p.retired_at IS NULL
  AND SHA2(n.headline, 256) = '{sha(row["headline"])}'
  AND SHA2(n.note, 256) = '{sha(row["note"])}';
"""
    title, note = en["pair"][key]
    return f"""-- {key} 추천 비교
UPDATE sector_featured_pairs fp
JOIN performance_sectors s ON s.id = fp.sector_id
SET fp.title_en = {quote(title)},
    fp.note_en = {quote(note)}
WHERE s.piece_id = 226 AND s.sector_key = {quote(key)}
  AND SHA2(fp.title, 256) = '{sha(row["title"])}'
  AND SHA2(fp.note, 256) = '{sha(row["note"])}';
"""


def main() -> None:
    notes_path, en_path, out_path = sys.argv[1:4]
    with open(notes_path, encoding="utf-8") as f:
        rows: list[dict[str, Any]] = [json.loads(line) for line in f]
    with open(en_path, encoding="utf-8") as f:
        en: dict[str, Any] = json.load(f)
    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join([HEADER] + [statement(row, en) for row in rows]))


if __name__ == "__main__":
    main()
