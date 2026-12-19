#!/usr/bin/env bash
# 수상 기록 감사 migration(202612180001·202612180002) 시험.
# 임시 MySQL 에 운영과 같은 artist_awards 표와 감사 때 내보낸 311줄(awards.jsonl)을 올리고
# 두 migration 을 차례로 넣어 문장마다 영향 행 수가 1 인지, 남은 줄 수, 다시 넣으면 바뀌는 게 없는지 본다.
# 운영·홈서버 DB 에는 쓰지 않는다.
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
audit_dir="$repo_root/seed_pipeline/curation/award-audit-2026-12-17"
container_name="classicmap-award-audit-${$}"
database_password=${TEST_DB_PASSWORD:-$(openssl rand -hex 16)}
work_dir=$(mktemp -d)

cleanup() {
  docker rm -f -v "$container_name" >/dev/null 2>&1 || true
  rm -rf "$work_dir"
}
trap cleanup EXIT

docker run --detach --rm \
  --name "$container_name" \
  --env MYSQL_ROOT_PASSWORD="$database_password" \
  --env MYSQL_DATABASE=classicmap \
  mysql:8.0 >/dev/null

# 초기화 중 임시 서버는 소켓으로만 받는다. TCP 로 붙어야 본 서버가 뜬 것이다
for _ in $(seq 1 90); do
  if docker exec --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --protocol=tcp --host=127.0.0.1 --user=root --execute="SELECT 1" >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

db() {
  docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --default-character-set=utf8mb4 --user=root --batch --skip-column-names classicmap "$@"
}

# 표(운영 SHOW CREATE TABLE 과 같은 칸)와 감사 때 내보낸 줄, 문장마다 영향 행 수를 찍는 시험 SQL 을 만든다
python3 -I - "$audit_dir/awards.jsonl" \
  "$repo_root/migrations/202612180002_fix_artist_awards_audit.sql" "$work_dir" <<'PY'
import json
import re
import sys

awards_path, migration_path, out_dir = sys.argv[1:4]
rows = [json.loads(line) for line in open(awards_path, encoding="utf-8")]


def lit(v):
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("\\", "\\\\").replace("'", "''") + "'"


cols = ["id", "artist_id", "year", "award_name", "award_type", "organization", "category",
        "ranking", "source", "notes", "display_order", "created_at", "award_name_en"]
fixture = [
    "CREATE TABLE artists (id INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;",
    """CREATE TABLE artist_awards (
  id int NOT NULL AUTO_INCREMENT,
  artist_id int NOT NULL,
  year varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  award_name varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  award_type varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  organization varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  category varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  ranking varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  source varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT 'Manual Entry',
  notes text COLLATE utf8mb4_unicode_ci,
  display_order int DEFAULT '0',
  created_at timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  award_name_en varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (id),
  KEY idx_artist_id (artist_id),
  CONSTRAINT artist_awards_ibfk_1 FOREIGN KEY (artist_id) REFERENCES artists (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
    "INSERT INTO artists (id) VALUES "
    + ",".join(f"({i})" for i in sorted({r["artist_id"] for r in rows})) + ";",
    f"INSERT INTO artist_awards ({', '.join(cols)}) VALUES\n"
    + ",\n".join("(" + ", ".join(lit(r[c]) for c in cols) + ")" for r in rows) + ";",
]
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")

stepwise, statement = [], []
for line in open(migration_path, encoding="utf-8"):
    if line.startswith("--") or not line.strip():
        continue
    statement.append(line.rstrip("\n"))
    if line.rstrip().endswith(";"):
        sql = "\n".join(statement)
        statement = []
        row_id = re.search(r"WHERE id = (\d+)", sql).group(1)
        stepwise += [sql, f"SELECT {row_id}, ROW_COUNT();"]
assert not statement
open(f"{out_dir}/stepwise.sql", "w", encoding="utf-8").write("\n".join(stepwise) + "\n")
print(f"줄 {len(rows)}, 문장 {len(stepwise) // 2}")
PY

checksum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, year, award_name,
  award_type, organization, category, ranking, source, notes, display_order, award_name_en,
  evidence_url, verified_at))) FROM artist_awards"

db < "$work_dir/fixture.sql"
db < "$repo_root/migrations/202612180001_add_artist_award_evidence.sql"
db < "$work_dir/stepwise.sql" > "$work_dir/first.tsv"
first=$(db --execute="$checksum")
db < "$repo_root/migrations/202612180002_fix_artist_awards_audit.sql"
second=$(db --execute="$checksum")

statements=$(wc -l < "$work_dir/first.tsv" | tr -d ' ')
not_one=$(awk -F'\t' '$2 != 1' "$work_dir/first.tsv" | wc -l | tr -d ' ')
remaining=$(db --execute="SELECT COUNT(*) FROM artist_awards")
with_evidence=$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE evidence_url IS NOT NULL")

echo "문장 ${statements}개, 영향 행 수가 1 이 아닌 문장 ${not_one}개"
echo "남은 줄 ${remaining}, 근거 있는 줄 ${with_evidence}"
echo "처음 적용 뒤: ${first}"
echo "다시 적용 뒤: ${second}"

if [[ "$not_one" != 0 || "$first" != "$second" || "$remaining" != 262 || "$with_evidence" != 213 ]]; then
  echo "수상 기록 감사 migration 시험 실패" >&2
  exit 1
fi
echo "수상 기록 감사 migration 검증 완료"
