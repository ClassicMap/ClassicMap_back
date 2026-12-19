#!/usr/bin/env bash
# 수상 기록 다시 세우기 migration(202612190001) 시험.
# 임시 MySQL 에 운영과 같은 artist_awards 표와 운영에서 내보낸 연주자 id·수상 줄
# (seed_pipeline/curation/award-rebuild-2026-12-19/artists.jsonl·awards.jsonl)을 올리고
# migration 을 문장마다 넣어 영향 행 수가 모두 1 인지, 다시 넣으면 0 인지, 불변식이 지켜지는지 본다.
# migration 파일 하나를 통째로 넣는 시간(처음·두 번째)도 잰다(문장마다 docker exec 하는 시간이 아님).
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
  KEY idx_award_type (award_type),
  KEY idx_year (year),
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

now_ms() { python3 -I -c 'import time; print(int(time.time() * 1000))'; }

# 시간 재기: 새로 올린 표에 migration 파일을 통째로 두 번 넣는다
db < "$work_dir/fixture.sql"
start=$(now_ms)
db < "$migration"
first_ms=$(( $(now_ms) - start ))
start=$(now_ms)
db < "$migration"
second_ms=$(( $(now_ms) - start ))
timed=$(db --execute="$checksum")

# 문장마다 영향 행 수: 표를 다시 올리고 문장 사이에 ROW_COUNT 를 찍는다
db --execute="DROP TABLE artist_awards; DROP TABLE artists;"
db < "$work_dir/fixture.sql"
before=$(db --execute="SELECT COUNT(*) FROM artist_awards")
deletes=$(grep -c '^DELETE ' "$migration" || true)
updates=$(grep -c '^UPDATE ' "$migration" || true)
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
dup=$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id, award_name, year, category, notes, COUNT(*) c
  FROM artist_awards GROUP BY artist_id, award_name, year, category, notes HAVING c > 1) d")
expected=$((before - deletes + inserts))
# 같은 상 이름이면 영어 이름·종류·주최·display_order 가 하나씩이어야 화면에서 묶인다
mixed=$(db --execute="SELECT COUNT(*) FROM (SELECT award_name FROM artist_awards GROUP BY award_name
  HAVING COUNT(DISTINCT COALESCE(award_name_en, '')) > 1 OR COUNT(DISTINCT COALESCE(award_type, '')) > 1
  OR COUNT(DISTINCT COALESCE(organization, '')) > 1 OR COUNT(DISTINCT display_order) > 1) m")
shared_order=$(db --execute="SELECT COUNT(*) FROM (SELECT display_order FROM artist_awards
  GROUP BY display_order HAVING COUNT(DISTINCT award_name) > 1) s")
size=$(wc -c < "$migration" | tr -d ' ')
# notes 에 위키 문법·HTML 글자 이름·칸 안 가로줄·목록 머리·감싼 따옴표·「– solo」 꼬리가 없어야 한다
# (tools/build.py NOTE_JUNK 와 같은 규칙)
read -r -d '' note_junk <<'SQL' || true
'\\{\\{|\\}\\}|\\[\\[|\\]\\]|''''|<[a-zA-Z/]|&[a-zA-Z]+;|&#[0-9]+;|----|^[[:space:]]*\\*|^"[^"]*"$|^“[^“”]*”$|[–-][[:space:]]*solo(ists?)?[[:space:]]*$'
SQL
junk_notes=$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE notes REGEXP $note_junk")
# 규칙 자체 확인: 걸러야 할 예 9개는 걸리고, 깨끗한 예 3개는 안 걸린다
junk_rule=$(db --execute="SELECT SUM(t REGEXP $note_junk) = 9 AND SUM(c REGEXP $note_junk) = 0 FROM (
  SELECT 'Rhapsodies {{abbr|Nos.|Numbers}} 1' t, 'Brahms: Symphony No. 4' c
  UNION ALL SELECT 'L.&nbsp;v. Beethoven', 'Beethoven: String Quartets (\"Razumovsky\"; \"Harp\")'
  UNION ALL SELECT '* Verdi: La traviata ---- * Mozart', 'Mahler: Symphony No. 10 in F♯ major'
  UNION ALL SELECT 'Brahms: Piano Quintet; Quartetto Italiano – solo', NULL
  UNION ALL SELECT '\"Transcendental\"', NULL
  UNION ALL SELECT '“Für Elise”', NULL
  UNION ALL SELECT '[[Mozart]]: Requiem', NULL
  UNION ALL SELECT '''''Requiem''''', NULL
  UNION ALL SELECT 'Requiem<br>Mass', NULL) x")
# notes 를 빼고 묶었을 때 겹치는 줄: 같은 해 같은 부문의 다른 음반(REPORT 에 적은 세 묶음)만 나와야 한다
same_cat=$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id, award_name, year, category, COUNT(*) c
  FROM artist_awards GROUP BY artist_id, award_name, year, category HAVING c > 1) d")

echo "migration 파일 ${size}바이트, 통째로 넣는 데 처음 ${first_ms}ms, 두 번째 ${second_ms}ms"
echo "문장 ${statements}개(지우기 ${deletes}, 고치기 ${updates}, 넣기 ${inserts}), 영향 행 수가 1 이 아닌 문장 ${not_one}개"
echo "다시 넣었을 때 바뀐 문장 ${again_changed}개"
echo "줄 수 ${before} → ${after} (기대 ${expected}), 근거 없는 줄 ${no_evidence}, 후보 줄 ${nominee}, 겹친 줄 ${dup}"
echo "처음 적용 뒤: ${first}"
echo "다시 적용 뒤: ${second}"
echo "통째로 넣은 표: ${timed}"
echo "notes 를 빼면 겹치는 묶음 ${same_cat}개(기대 3: 펄만 1981·호로비츠 1979 그래미, 베를린 방송 합창단 2009 에코)"
echo "상 이름은 같은데 표기·순서가 갈린 상 ${mixed}개, 여러 상이 같은 display_order 를 쓰는 값 ${shared_order}개"
echo "notes 찌꺼기 ${junk_notes}줄, 찌꺼기 규칙 자체 확인 ${junk_rule}(1 이어야 함)"

if [[ "$not_one" != 0 || "$again_changed" != 0 || "$first" != "$second" || "$after" != "$expected" \
  || "$no_evidence" != 0 || "$nominee" != 0 || "$dup" != 0 || "$timed" != "$first" \
  || "$mixed" != 0 || "$shared_order" != 0 || "$same_cat" != 3 \
  || "$junk_notes" != 0 || "$junk_rule" != 1 ]]; then
  echo "수상 기록 다시 세우기 migration 시험 실패" >&2
  exit 1
fi
echo "수상 기록 다시 세우기 migration 검증 완료"
