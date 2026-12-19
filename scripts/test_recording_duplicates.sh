#!/usr/bin/env bash
# 중복 음반 표시 migration(202612190030) 과 앨범 목록 필터 시험.
#
# 운영에서 artists·recordings·recording_contributors 와 review_queue 중
# APPLE_ALBUM_DUPLICATE_RECORDING 줄(과 숫자 아닌 target_id 표본)만 읽기 전용으로 내보내 임시 MySQL 8.0 에 올린다.
# 표는 운영 SHOW CREATE TABLE 그대로 만들고, 올리지 않은 표를 가리키는 외래 키만 뺀다.
# user_favorite_artists 는 정의만 올리고 줄은 내보내지 않는다. 내보낸 값은 임시 폴더에만 두고 끝나면 지운다.
#
# 보는 것:
#   - 넣은 중복 줄 수, 다시 넣으면 0, recordings 는 그대로.
#   - 남은 앨범 수, 같은 Apple 앨범이 두 번 남지 않음, 8086 → 6178.
#   - winner 를 지우면 표시도 사라짐(트랜잭션 안에서 보고 되돌림).
#   - 큐 줄이 없는 DB(빈 표)에서도 0 줄로 끝남.
#   - 저장소(browse 페이지 끝까지·검색·연주자·레이블·GET /recordings·/me/recordings/new·직접 조회) 통합 테스트.
#   - 서버가 쓰는 sqlx MIGRATOR 로 넣어도(두 번) 같은 결과.
# 기대값은 12/19 운영 상태로 박혀 있어 운영에 넣은 뒤에는 그대로 다시 돌릴 수 없다.
#
# 사용: QP=<qp.sh 경로> bash scripts/test_recording_duplicates.sh
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
migration="$repo_root/migrations/202612190030_add_recording_duplicates.sql"
qp=${QP:?QP 에 운영 읽기 전용 질의 도구(qp.sh) 경로를 넣어 주세요}
container_name="classicmap-recording-dupes-${$}"
database_password=${TEST_DB_PASSWORD:-$(openssl rand -hex 16)}
work_dir=$(mktemp -d)

cleanup() {
  docker rm -f -v "$container_name" >/dev/null 2>&1 || true
  rm -rf "$work_dir"
}
trap cleanup EXIT

docker run --detach --rm \
  --name "$container_name" \
  --publish 127.0.0.1::3306 \
  --env MYSQL_ROOT_PASSWORD="$database_password" \
  --env MYSQL_DATABASE=classicmap \
  mysql:8.0 >/dev/null

python3 -I - "$qp" "$work_dir" <<'PY'
import json
import re
import subprocess
import sys

qp, out_dir = sys.argv[1:3]
# 표 이름 → 내보낼 줄 조건
tables = {
    "artists": "1=1",
    "recordings": "1=1",
    "recording_contributors": "1=1",
    # 숫자가 아닌 target_id 줄도 조금 섞어 CAST 가 그 줄에서 오류를 내지 않는지 본다
    "review_queue": "reason_code = 'APPLE_ALBUM_DUPLICATE_RECORDING'"
                    " OR (NOT REGEXP_LIKE(target_id, '^[0-9]+$') AND id % 25 = 0)",
    # 정의만 올린다(사용자 줄은 내보내지 않는다). /me/recordings/new 시험에서 가짜 줄을 넣는다.
    "user_favorite_artists": None,
}


def query(sql):
    # ssh 너머 질의가 가끔 빈 출력으로 끝나므로, 비면 다시 묻는다(빈 결과가 맞는 질의에는 쓰지 않는다)
    for _ in range(3):
        lines = subprocess.run([qp, sql], check=True, capture_output=True, text=True).stdout.splitlines()
        if lines:
            return lines
    raise SystemExit(f"운영 질의 결과가 비었습니다: {sql[:80]}")


def unescape(value):
    out, i = [], 0
    while i < len(value):
        if value[i] == "\\" and i + 1 < len(value):
            out.append({"n": "\n", "t": "\t", "0": "\0", "\\": "\\"}.get(value[i + 1], value[i + 1]))
            i += 2
        else:
            out.append(value[i])
            i += 1
    return "".join(out)


def lit(v):
    if v is None:
        return "NULL"
    if isinstance(v, bool):
        return "1" if v else "0"
    if isinstance(v, (int, float)):
        return repr(v)
    if isinstance(v, (dict, list)):
        v = json.dumps(v, ensure_ascii=False)
    return "'" + str(v).replace("\\", "\\\\").replace("'", "''") + "'"


ddl_only = ["SET FOREIGN_KEY_CHECKS = 0;"]
fixture = ["SET FOREIGN_KEY_CHECKS = 0;"]
counts = {}
for table, where in tables.items():
    ddl = unescape(query(f"SHOW CREATE TABLE {table}")[0].split("\t", 1)[1])
    kept = []
    for line in ddl.split("\n"):
        ref = re.search(r"REFERENCES `(\w+)`", line)
        if ref and ref.group(1) not in tables:
            continue
        kept.append(line)
    ddl = re.sub(r",\n\)", "\n)", "\n".join(kept))
    fixture.append(ddl + ";")
    ddl_only.append(ddl + ";")
    if where is None:
        continue
    columns = query(
        "SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE()"
        f" AND TABLE_NAME = '{table}' AND GENERATION_EXPRESSION = '' ORDER BY ORDINAL_POSITION")
    column_count = int(query(
        "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE()"
        f" AND TABLE_NAME = '{table}' AND GENERATION_EXPRESSION = ''")[0])
    if len(columns) != column_count:
        raise SystemExit(f"{table} 칸 목록이 어긋났습니다: {len(columns)}/{column_count}")
    body = ", ".join(f"'{c}', `{c}`" for c in columns)
    order = ", ".join(f"`{c}`" for c in columns[:3])
    expected = int(query(f"SELECT COUNT(*) FROM {table} WHERE {where}")[0])
    rows = [json.loads(unescape(x))
            for x in query(f"SELECT JSON_OBJECT({body}) FROM {table} WHERE {where} ORDER BY {order}")]
    if len(rows) != expected:
        raise SystemExit(f"{table} 내보내기가 어긋났습니다: 줄 {len(rows)}/{expected}")
    counts[table] = len(rows)
    cols = ", ".join(f"`{c}`" for c in columns)
    for start in range(0, len(rows), 500):
        chunk = rows[start:start + 500]
        fixture.append(f"INSERT INTO {table} ({cols}) VALUES\n"
                       + ",\n".join("(" + ", ".join(lit(r[c]) for c in columns) + ")" for r in chunk) + ";")
fixture.append("SET FOREIGN_KEY_CHECKS = 1;")
ddl_only.append("SET FOREIGN_KEY_CHECKS = 1;")
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")
open(f"{out_dir}/ddl.sql", "w", encoding="utf-8").write("\n".join(ddl_only) + "\n")
print("운영 사본: " + ", ".join(f"{t} {n}" for t, n in counts.items()))
PY

# 데이터 문장(INSERT)만 떼어 ROW_COUNT 를 찍는 판
python3 -I - "$migration" "$work_dir" <<'PY'
import sys

path, out_dir = sys.argv[1:3]
statements, statement = [], []
for line in open(path, encoding="utf-8"):
    if line.lstrip().startswith("--") or not line.strip():
        continue
    statement.append(line.rstrip("\n"))
    if line.rstrip().endswith(";"):
        statements.append("\n".join(statement))
        statement = []
assert not statement and len(statements) == 2, len(statements)
assert statements[0].startswith("CREATE TABLE") and statements[1].startswith("INSERT INTO")
open(f"{out_dir}/insert.sql", "w", encoding="utf-8").write(statements[1] + "\nSELECT ROW_COUNT();\n")
PY

for _ in $(seq 1 90); do
  if docker exec --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --protocol=tcp --host=127.0.0.1 --user=root --execute="SELECT 1" >/dev/null 2>&1; then
    break
  fi
  sleep 1
done

db_in() { # DB이름, 나머지는 mysql 인자
  local name=$1
  shift
  docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --default-character-set=utf8mb4 --user=root --batch --skip-column-names "$name" "$@"
}
db() { db_in classicmap "$@"; }

fail=0
check() { # 이름 기대 실제
  if [[ "$2" != "$3" ]]; then
    echo "실패: $1 (기대 $2, 실제 $3)" >&2
    fail=1
  else
    echo "통과: $1 = $3"
  fi
}

recordings_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, title, year, release_date, label,
  cover_url, upc, apple_music_id, apple_music_url, updated_at))) FROM recordings"
contributors_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, recording_id, artist_id, is_primary))) FROM recording_contributors"
dupes_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', recording_id, canonical_recording_id, reason_code,
  CAST(evidence AS CHAR)))) FROM recording_duplicates"
visible="SELECT COUNT(*) FROM recordings r WHERE NOT EXISTS (SELECT 1 FROM recording_duplicates d WHERE d.recording_id = r.id)"

db < "$work_dir/fixture.sql"
recordings_before=$(db --execute="$recordings_sum")
contributors_before=$(db --execute="$contributors_sum")
check "운영 사본 recordings" "12691" "$(db --execute="SELECT COUNT(*) FROM recordings")"

# mysql 로 그대로 넣고, INSERT 만 한 번 더
db < "$migration"
dupes_state=$(db --execute="$dupes_sum")
check "넣은 중복 줄" "542" "$(db --execute="SELECT COUNT(*) FROM recording_duplicates")"
check "INSERT 다시 넣은 줄" "0" "$(db < "$work_dir/insert.sql")"
check "다시 넣은 뒤 상태 같음" "$dupes_state" "$(db --execute="$dupes_sum")"
check "recordings 그대로" "$recordings_before" "$(db --execute="$recordings_sum")"
check "recording_contributors 그대로" "$contributors_before" "$(db --execute="$contributors_sum")"
check "남은 앨범" "12149" "$(db --execute="$visible")"
check "8086 → 6178" "6178 same_apple_album" \
  "$(db --execute="SELECT CONCAT_WS(' ', canonical_recording_id, reason_code) FROM recording_duplicates WHERE recording_id = 8086")"
check "숫자 아닌 target_id 표본이 들어 있음" "1" \
  "$(db --execute="SELECT COUNT(*) > 1000 FROM review_queue WHERE NOT REGEXP_LIKE(target_id, '^[0-9]+$')")"
check "큐 줄인데 행이 없어 빠진 수(566-542)" "24" \
  "$(db --execute="SELECT COUNT(*) FROM review_queue q WHERE q.reason_code = 'APPLE_ALBUM_DUPLICATE_RECORDING' AND NOT EXISTS (SELECT 1 FROM recording_duplicates d WHERE d.recording_id = CAST(q.target_id AS UNSIGNED))")"
check "Apple id·UPC 다른 짝" "0" "$(db --execute="SELECT COUNT(*) FROM recording_duplicates d
  JOIN recordings l ON l.id = d.recording_id JOIN recordings w ON w.id = d.canonical_recording_id
  WHERE NOT (l.apple_music_id <=> w.apple_music_id) OR NOT (l.upc <=> w.upc)")"
check "winner 가 또 중복인 줄" "0" "$(db --execute="SELECT COUNT(*) FROM recording_duplicates d
  JOIN recording_duplicates w ON w.recording_id = d.canonical_recording_id")"
check "남은 목록에 같은 Apple 앨범 두 번" "0" "$(db --execute="SELECT COUNT(*) FROM (SELECT apple_music_id FROM recordings r
  WHERE NOT EXISTS (SELECT 1 FROM recording_duplicates d WHERE d.recording_id = r.id)
  GROUP BY apple_music_id HAVING COUNT(*) > 1) x")"
check "근거 칸(reviewQueueId·appleMusicId) 빈 줄" "0" "$(db --execute="SELECT COUNT(*) FROM recording_duplicates
  WHERE JSON_EXTRACT(evidence, '$.reviewQueueId') IS NULL OR JSON_EXTRACT(evidence, '$.appleMusicId') IS NULL")"
check "winner 를 지우면 표시도 사라짐(되돌림)" "0" "$(db --execute="START TRANSACTION;
  DELETE FROM recordings WHERE id = 6178;
  SELECT COUNT(*) FROM recording_duplicates WHERE recording_id = 8086;
  ROLLBACK;")"
check "되돌린 뒤 상태 같음" "$dupes_state" "$(db --execute="$dupes_sum")"

# 큐 줄이 없는 DB(옛 백업·새 로컬)
db --execute="CREATE DATABASE classicmap_empty"
db_in classicmap_empty < "$work_dir/ddl.sql"
db_in classicmap_empty < "$migration"
check "빈 DB 에 넣은 줄" "0" "$(db_in classicmap_empty --execute="SELECT COUNT(*) FROM recording_duplicates")"

# 저장소 통합 테스트(browse·검색·연주자·레이블·GET /recordings·직접 조회)
host_port=$(docker port "$container_name" 3306/tcp | awk -F: 'NR == 1 { print $NF }')
export DATABASE_URL="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap"
if ! cargo test --quiet --manifest-path "$repo_root/Cargo.toml" \
  --test recording_duplicates_integration -- --ignored --test-threads=1 --nocapture; then
  echo "실패: 저장소 통합 테스트" >&2
  fail=1
fi

# 서버가 넣는 길(sqlx MIGRATOR)로도 넣어 본다. 같은 사본을 새 DB 에 올리고, 0030 앞은 이미 들어간 것으로 적는다.
db --execute="CREATE DATABASE classicmap_sqlx"
db_in classicmap_sqlx < "$work_dir/fixture.sql"
python3 -I - "$repo_root/migrations" > "$work_dir/sqlx_applied.sql" <<'PY'
import hashlib
import os
import sys

mig = sys.argv[1]
print("CREATE TABLE _sqlx_migrations (version BIGINT PRIMARY KEY, description TEXT NOT NULL,"
      " installed_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, success BOOLEAN NOT NULL,"
      " checksum BLOB NOT NULL, execution_time BIGINT NOT NULL);")
for name in sorted(os.listdir(mig)):
    version, _, rest = name.partition("_")
    if not name.endswith(".sql") or int(version) >= 202612190030:
        continue
    digest = hashlib.sha384(open(os.path.join(mig, name), "rb").read()).hexdigest()
    description = rest[: -len(".sql")].replace("_", " ")
    print(f"INSERT INTO _sqlx_migrations VALUES ({version}, '{description}', NOW(), 1, X'{digest}', 0);")
PY
db_in classicmap_sqlx < "$work_dir/sqlx_applied.sql"
sqlx_url="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap_sqlx"
for round in 1 2; do
  if ! DATABASE_URL="$sqlx_url" cargo run --quiet --manifest-path "$repo_root/Cargo.toml" --bin migrate; then
    echo "실패: sqlx migrate ${round}번째" >&2
    fail=1
  fi
done
check "sqlx 가 넣은 migration" "202612190030" \
  "$(db_in classicmap_sqlx --execute="SELECT version FROM _sqlx_migrations WHERE version >= 202612190030 AND success = 1 ORDER BY version" | tr '\n' ' ' | sed 's/ $//')"
check "sqlx 길 중복 표가 mysql 길과 같음" "$(db --execute="$dupes_sum")" "$(db_in classicmap_sqlx --execute="$dupes_sum")"

if [[ "$fail" != 0 ]]; then
  echo "중복 음반 시험 실패" >&2
  exit 1
fi
echo "중복 음반 시험 통과"
