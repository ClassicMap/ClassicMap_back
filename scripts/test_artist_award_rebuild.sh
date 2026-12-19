#!/usr/bin/env bash
# 수상 기록 다시 세우기 migration(202612190001) 시험.
# 임시 MySQL 에 운영과 같은 artist_awards 표와 운영에서 내보낸 연주자 id·수상 줄
# (seed_pipeline/curation/award-rebuild-2026-12-19/artists.jsonl·awards.jsonl)을 올리고
# migration 을 문장마다 넣어 영향 행 수가 모두 1 인지, 다시 넣으면 0 인지, 불변식이 지켜지는지 본다.
# 운영·홈서버 DB 에는 쓰지 않는다.
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
data_dir="$repo_root/seed_pipeline/curation/award-rebuild-2026-12-19"
migration="$repo_root/migrations/202612190001_rebuild_artist_awards.sql"
container_name="classicmap-award-rebuild-${$}"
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

# 표(운영 SHOW CREATE TABLE 과 같은 칸)·내보낸 줄·문장마다 영향 행 수를 찍는 시험 SQL 을 만든다
python3 -I - "$data_dir" "$migration" "$work_dir" <<'PY'
import json
import sys

data_dir, migration_path, out_dir = sys.argv[1:4]
artists = [json.loads(x) for x in open(f"{data_dir}/artists.jsonl", encoding="utf-8")]
rows = [json.loads(x) for x in open(f"{data_dir}/awards.jsonl", encoding="utf-8")]


def lit(v):
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("\\", "\\\\").replace("'", "''") + "'"


cols = ["id", "artist_id", "year", "award_name", "award_type", "organization", "category",
        "ranking", "source", "notes", "display_order", "award_name_en", "evidence_url",
        "verified_at"]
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
  evidence_url varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '수상 근거 URL',
  verified_at date DEFAULT NULL COMMENT '근거로 확인한 날',
  PRIMARY KEY (id),
  KEY idx_artist_id (artist_id),
  CONSTRAINT artist_awards_ibfk_1 FOREIGN KEY (artist_id) REFERENCES artists (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
    "INSERT INTO artists (id) VALUES " + ",".join(f"({a['id']})" for a in artists) + ";",
    f"INSERT INTO artist_awards ({', '.join(cols)}) VALUES\n"
    + ",\n".join("(" + ", ".join(lit(r[c]) for c in cols) + ")" for r in rows) + ";",
]
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")

stepwise, statement, n = [], [], 0
for line in open(migration_path, encoding="utf-8"):
    if line.startswith("--") or not line.strip():
        continue
    statement.append(line.rstrip("\n"))
    if line.rstrip().endswith(";"):
        n += 1
        stepwise += ["\n".join(statement), f"SELECT {n}, ROW_COUNT();"]
        statement = []
assert not statement
open(f"{out_dir}/stepwise.sql", "w", encoding="utf-8").write("\n".join(stepwise) + "\n")
print(f"연주자 {len(artists)}, 수상 줄 {len(rows)}, 문장 {n}")
PY

checksum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, year, award_name,
  award_type, organization, category, ranking, source, notes, display_order, award_name_en,
  evidence_url, verified_at))) FROM artist_awards"

db < "$work_dir/fixture.sql"
before=$(db --execute="SELECT COUNT(*) FROM artist_awards")
deletes=$(grep -c '^DELETE ' "$migration" || true)
inserts=$(grep -c '^INSERT ' "$migration" || true)
db < "$work_dir/stepwise.sql" > "$work_dir/first.tsv"
first=$(db --execute="$checksum")
db < "$migration"
second=$(db --execute="$checksum")
db < "$work_dir/stepwise.sql" > "$work_dir/again.tsv"

statements=$(wc -l < "$work_dir/first.tsv" | tr -d ' ')
not_one=$(awk -F'\t' '$2 != 1' "$work_dir/first.tsv" | wc -l | tr -d ' ')
again_changed=$(awk -F'\t' '$2 != 0' "$work_dir/again.tsv" | wc -l | tr -d ' ')
after=$(db --execute="SELECT COUNT(*) FROM artist_awards")
no_evidence=$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE evidence_url IS NULL")
nominee=$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE ranking LIKE '%Nominee%' OR ranking LIKE '%후보%'")
dup=$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id, award_name, year, category, COUNT(*) c
  FROM artist_awards GROUP BY artist_id, award_name, year, category HAVING c > 1) d")
expected=$((before - deletes + inserts))

echo "문장 ${statements}개(지우기 ${deletes}, 넣기 ${inserts}), 영향 행 수가 1 이 아닌 문장 ${not_one}개"
echo "다시 넣었을 때 바뀐 문장 ${again_changed}개"
echo "줄 수 ${before} → ${after} (기대 ${expected}), 근거 없는 줄 ${no_evidence}, 후보 줄 ${nominee}, 겹친 줄 ${dup}"
echo "처음 적용 뒤: ${first}"
echo "다시 적용 뒤: ${second}"

if [[ "$not_one" != 0 || "$again_changed" != 0 || "$first" != "$second" || "$after" != "$expected" \
  || "$no_evidence" != 0 || "$nominee" != 0 || "$dup" != 0 ]]; then
  echo "수상 기록 다시 세우기 migration 시험 실패" >&2
  exit 1
fi
echo "수상 기록 다시 세우기 migration 검증 완료"
