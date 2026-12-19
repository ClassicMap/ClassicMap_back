#!/usr/bin/env bash
# 작곡가 국적 여러 개·연주자 대표 국적 바로잡기 migration(202612190013~202612190016) 시험.
#
# 운영에서 artists·artist_awards·artist_nationalities·composers·pieces·piece_parts·composer_major_pieces 를 읽기 전용으로
# 내보내 임시 MySQL 8.0 에 올린다. 표는 운영 SHOW CREATE TABLE 그대로 만들고, 올리지 않은 표를 가리키는
# 외래 키만 뺀다. entity_images 는 정의만(줄 없음), v_artists_full·v_composers_full 은 운영 뷰 정의로 만든다.
# 내보낸 값은 임시 폴더에만 두고 끝나면 지운다. 운영·홈서버 DB 에는 쓰지 않는다.
#
# 보는 것:
#   - 데이터 문장마다 영향 행 수(작곡가 1단계 한 문장, 2단계·연주자 대표 국적은 문장마다 1), 다시 넣으면 0.
#   - 연주자는 대표를 바꾼 3명(201·270·367)과 둘째를 더한 4명(191·213·284·739)만 바뀜.
#   - 작곡가 국적 값이 대응표·판정 파일과 같고, composers 는 그대로.
#   - 연주자 국적이 판정 파일대로 바뀌고, 다른 연주자·다른 국적 줄은 그대로.
#   - 저장소(목록·상세·검색·관리자) 통합 테스트: tests/composer_nationalities_integration.rs,
#     tests/artist_nationalities_integration.rs(연주자 관리자 경로가 공용 함수로 바뀌어서)
#   - 서버가 쓰는 sqlx MIGRATOR 로 넣어도(두 번) 같은 결과.
# 기대값은 12/19 운영 상태로 박혀 있어 운영에 넣은 뒤에는 그대로 다시 돌릴 수 없다.
# 도구는 python 3.10 이상이 필요하다(PYTHON 으로 바꿀 수 있음, 기본 python3).
#
# 사용: QP=<qp.sh 경로> [PYTHON=python3.12] bash scripts/test_composer_nation.sh
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
curation="$repo_root/seed_pipeline/curation/composer-nation-2026-12-19"
qp=${QP:?QP 에 운영 읽기 전용 질의 도구(qp.sh) 경로를 넣어 주세요}
py=${PYTHON:-python3}
container_name="classicmap-composer-nation-${$}"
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

"$py" -I - "$qp" "$work_dir" <<'PY'
import json
import re
import subprocess
import sys

qp, out_dir = sys.argv[1:3]
tables = ["artists", "artist_awards", "artist_nationalities", "composers", "pieces", "piece_parts", "composer_major_pieces", "entity_images"]
with_rows = {"artists", "artist_awards", "artist_nationalities", "composers", "pieces", "piece_parts", "composer_major_pieces"}
no_id = {"artist_nationalities": "artist_id, country_code", "composer_major_pieces": "composer_id, piece_id"}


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


fixture = ["SET FOREIGN_KEY_CHECKS = 0;"]
counts = {}
for table in tables:
    ddl = unescape(query(f"SHOW CREATE TABLE {table}")[0].split("\t", 1)[1])
    kept = []
    for line in ddl.split("\n"):
        ref = re.search(r"REFERENCES `(\w+)`", line)
        if ref and ref.group(1) not in tables:
            continue
        kept.append(line)
    ddl = re.sub(r",\n\)", "\n)", "\n".join(kept))
    fixture.append(ddl + ";")
    if table not in with_rows:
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
    expected = int(query(f"SELECT COUNT(*) FROM {table}")[0])
    order = no_id.get(table, "id")
    rows = [json.loads(unescape(x)) for x in query(f"SELECT JSON_OBJECT({body}) FROM {table} ORDER BY {order}")] if expected else []
    if len(rows) != expected:
        raise SystemExit(f"{table} 내보내기가 어긋났습니다: 줄 {len(rows)}/{expected}")
    counts[table] = len(rows)
    cols = ", ".join(f"`{c}`" for c in columns)
    for start in range(0, len(rows), 500):
        chunk = rows[start:start + 500]
        fixture.append(f"INSERT INTO {table} ({cols}) VALUES\n"
                       + ",\n".join("(" + ", ".join(lit(r[c]) for c in columns) + ")" for r in chunk) + ";")
fixture.append("SET FOREIGN_KEY_CHECKS = 1;")
for name in ("v_artists_full", "v_composers_full"):
    view = unescape(query(f"SHOW CREATE VIEW {name}")[0].split("\t")[1])
    view = re.sub(r"DEFINER=`[^`]*`@`[^`]*` ", "", view)
    fixture.append(view + ";")
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")
print("운영 사본: " + ", ".join(f"{t} {n}" for t, n in counts.items()))
PY

# 데이터 문장마다 ROW_COUNT 를 찍는 판
"$py" -I - "$repo_root/migrations" "$work_dir" <<'PY'
import sys

mig, out_dir = sys.argv[1:3]
for name in ("202612190014_fill_composer_nationalities_from_legacy",
             "202612190015_add_second_composer_nationalities",
             "202612190016_fix_artist_primary_nationalities"):
    stepwise, statement, n = [], [], 0
    for line in open(f"{mig}/{name}.sql", encoding="utf-8"):
        if line.lstrip().startswith("--") or not line.strip():
            continue
        statement.append(line.rstrip("\n"))
        if line.rstrip().endswith(";"):
            n += 1
            stepwise += ["\n".join(statement), f"SELECT {n}, ROW_COUNT();"]
            statement = []
    assert not statement, name
    open(f"{out_dir}/{name[:12]}_stepwise.sql", "w", encoding="utf-8").write("\n".join(stepwise) + "\n")
PY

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

fail=0
check() { # 이름 기대 실제
  if [[ "$2" != "$3" ]]; then
    echo "실패: $1 (기대 $2, 실제 $3)" >&2
    fail=1
  else
    echo "통과: $1 = $3"
  fi
}
ones() { awk -F'\t' '$2 != 1' "$1" | wc -l | tr -d ' '; }
zeros() { awk -F'\t' '$2 != 0' "$1" | wc -l | tr -d ' '; }

fixed_artists="191, 201, 213, 270, 284, 367, 739"
composers_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, name, full_name, english_name, nationality,
  birth_year, death_year, MD5(COALESCE(bio, '')), hidden_reason, editor_locked, updated_at))) FROM composers"
artists_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, name, english_name, nationality, birth_year,
  MD5(COALESCE(bio, '')), updated_at))) FROM artists WHERE id NOT IN ($fixed_artists)"
artist_nation_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', artist_id, country_code, display_order, source,
  COALESCE(evidence_url, ''), updated_at))) FROM artist_nationalities WHERE artist_id NOT IN ($fixed_artists)"
artist_nation_all="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', artist_id, country_code, display_order, source,
  COALESCE(evidence_url, '')))) FROM artist_nationalities"
artists_full_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, name, nationality))) FROM artists"
nation_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', composer_id, country_code, display_order, source,
  COALESCE(evidence_url, '')))) FROM composer_nationalities"

db < "$work_dir/fixture.sql"
composers_before=$(db --execute="$composers_sum")
artists_before=$(db --execute="$artists_sum")
artist_nation_before=$(db --execute="$artist_nation_sum")

# DDL
db < "$repo_root/migrations/202612190013_add_composer_nationalities.sql"
check "composer_nationalities 표 생김" "1" "$(db --execute="SELECT COUNT(*) FROM information_schema.TABLES
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'composer_nationalities'")"

# 작곡가 국적 1단계
db < "$work_dir/202612190014_stepwise.sql" > "$work_dir/c1_first.tsv"
c1_state=$(db --execute="$nation_sum")
db < "$work_dir/202612190014_stepwise.sql" > "$work_dir/c1_again.tsv"
expected_c1=$("$py" -I -c "
import json, sys
m = json.load(open(sys.argv[1], encoding='utf-8'))['map']
print(sum(1 for l in open(sys.argv[2], encoding='utf-8') if json.loads(l)['nationality'] in m))
" "$curation/nationality_map.json" "$curation/composers.jsonl")
check "작곡가 1단계 넣은 줄" "$expected_c1" "$(cut -f2 "$work_dir/c1_first.tsv")"
check "작곡가 1단계 다시 넣은 줄" "0" "$(cut -f2 "$work_dir/c1_again.tsv")"
check "작곡가 1단계 다시 넣은 뒤 상태 같음" "$c1_state" "$(db --execute="$nation_sum")"
check "국적 줄 없는 작곡가의 값" "소련 11|체코슬로바키아 4" \
  "$(db --execute="SELECT CONCAT(nationality, ' ', COUNT(*)) FROM composers c WHERE NOT EXISTS (SELECT 1 FROM composer_nationalities n WHERE n.composer_id = c.id) GROUP BY nationality ORDER BY nationality" | paste -sd '|' -)"
expected_legacy=$("$py" -I -c "
import json, sys
m = json.load(open(sys.argv[1], encoding='utf-8'))['map']
rows = sorted((json.loads(l)['id'], m[json.loads(l)['nationality']]) for l in open(sys.argv[2], encoding='utf-8') if json.loads(l)['nationality'] in m)
print('\n'.join(f'{i}:{c}' for i, c in rows))
" "$curation/nationality_map.json" "$curation/composers.jsonl" | cksum)
check "작곡가 1단계 값이 대응표와 같음" "$expected_legacy" \
  "$(db --execute="SELECT CONCAT(composer_id, ':', country_code) FROM composer_nationalities ORDER BY composer_id" | cksum)"

# 작곡가 두 번째 국적
db < "$work_dir/202612190015_stepwise.sql" > "$work_dir/c2_first.tsv"
c2_state=$(db --execute="$nation_sum")
db < "$work_dir/202612190015_stepwise.sql" > "$work_dir/c2_again.tsv"
check "작곡가 2단계 문장 수" "13" "$(wc -l < "$work_dir/c2_first.tsv" | tr -d ' ')"
check "작곡가 2단계 영향 행 수가 1 이 아닌 문장" "0" "$(ones "$work_dir/c2_first.tsv")"
check "작곡가 2단계 다시 넣었을 때 바뀐 문장" "0" "$(zeros "$work_dir/c2_again.tsv")"
check "작곡가 2단계 다시 넣은 뒤 상태 같음" "$c2_state" "$(db --execute="$nation_sum")"
check "국적이 둘 이상인 작곡가" "12" "$(db --execute="SELECT COUNT(*) FROM (SELECT composer_id FROM composer_nationalities GROUP BY composer_id HAVING COUNT(*) > 1) x")"
check "작곡가 안 display_order 겹침" "0" "$(db --execute="SELECT COUNT(*) FROM (SELECT composer_id, display_order FROM composer_nationalities GROUP BY composer_id, display_order HAVING COUNT(*) > 1) x")"
expected_second=$("$py" -I -c "
import json, sys
rows = sorted((r['id'], r['code']) for r in map(json.loads, open(sys.argv[1], encoding='utf-8')) if r['verdict'] == 'add')
print('\n'.join(f'{i}:{c}' for i, c in rows))
" "$curation/decisions/composer_second_nationality.jsonl" | cksum)
check "작곡가 2단계 값이 판정 파일과 같음" "$expected_second" \
  "$(db --execute="SELECT CONCAT(composer_id, ':', country_code) FROM composer_nationalities WHERE display_order > 0 ORDER BY composer_id, country_code" | cksum)"
check "스트라빈스키(81)·쇤베르크(82)·프랑크(40)·윤이상(90)" "40:BE,FR 81:RU,US,FR 82:AT,US 90:KR,DE" \
  "$(db --execute="SELECT CONCAT(composer_id, ':', GROUP_CONCAT(country_code ORDER BY display_order)) FROM composer_nationalities WHERE composer_id IN (40, 81, 82, 90) GROUP BY composer_id ORDER BY composer_id" | tr '\n' ' ' | sed 's/ $//')"
check "composers 그대로" "$composers_before" "$(db --execute="$composers_sum")"

# 연주자 대표 국적
db < "$work_dir/202612190016_stepwise.sql" > "$work_dir/a_first.tsv"
a_state=$(db --execute="$artist_nation_all")
a_full=$(db --execute="$artists_full_sum")
db < "$work_dir/202612190016_stepwise.sql" > "$work_dir/a_again.tsv"
check "연주자 대표 국적 문장 수" "14" "$(wc -l < "$work_dir/a_first.tsv" | tr -d ' ')"
check "연주자 대표 국적 영향 행 수가 1 이 아닌 문장" "0" "$(ones "$work_dir/a_first.tsv")"
check "연주자 대표 국적 다시 넣었을 때 바뀐 문장" "0" "$(zeros "$work_dir/a_again.tsv")"
check "연주자 대표 국적 다시 넣은 뒤 상태 같음" "$a_state $a_full" "$(db --execute="$artist_nation_all") $(db --execute="$artists_full_sum")"
expected_artists=$("$py" -I -c "
import json, sys
rows = [json.loads(l) for l in open(sys.argv[1], encoding='utf-8')]
print('\n'.join(f\"{r['id']}\t{r['value']}\t{','.join(t['code'] for t in r['target'])}\" for r in rows if r['verdict'] in ('change', 'add_second')))
" "$curation/decisions/artist_primary.jsonl")
check "연주자 nationality 칸·국적이 판정 파일과 같음" "$(printf '%s\n' "$expected_artists" | cksum)" \
  "$(db --execute="SELECT a.id, a.nationality, GROUP_CONCAT(n.country_code ORDER BY n.display_order) FROM artists a JOIN artist_nationalities n ON n.artist_id = a.id WHERE a.id IN ($fixed_artists) GROUP BY a.id, a.nationality ORDER BY a.id" | cksum)"
check "고친 연주자 display_order 가 0부터 이어짐" "0" "$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id FROM artist_nationalities WHERE artist_id IN ($fixed_artists) GROUP BY artist_id HAVING MIN(display_order) <> 0 OR MAX(display_order) <> COUNT(*) - 1 OR COUNT(DISTINCT display_order) <> COUNT(*)) x")"
check "그대로 둔 연주자(249·291·306·561·567·585·862)" "249:Russia:RU,DE 291:Russia:RU,AT 306:Israel:IL 561:Austria:AT 567:Ukraine:UA,US 585:United States:US 862:United States:US,GB" \
  "$(db --execute="SELECT CONCAT(a.id, ':', a.nationality, ':', GROUP_CONCAT(n.country_code ORDER BY n.display_order)) FROM artists a JOIN artist_nationalities n ON n.artist_id = a.id WHERE a.id IN (249, 291, 306, 561, 567, 585, 862) GROUP BY a.id, a.nationality ORDER BY a.id" | tr '\n' ' ' | sed 's/ $//')"
check "nationality 칸을 바꾼 연주자는 3명뿐(201·270·367)" "201 270 367" \
  "$(db --execute="SELECT id FROM artists WHERE id IN ($fixed_artists) AND nationality IN ('United States', 'Germany') ORDER BY id" | tr '\n' ' ' | sed 's/ $//')"
check "artists 그대로(고친 7명 빼고)" "$artists_before" "$(db --execute="$artists_sum")"
check "다른 연주자 국적 줄 그대로" "$artist_nation_before" "$(db --execute="$artist_nation_sum")"

# 저장소 통합 테스트(목록·상세·검색·관리자 경로)
host_port=$(docker port "$container_name" 3306/tcp | awk -F: 'NR == 1 { print $NF }')
export DATABASE_URL="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap"
# 연주자 통합 테스트도 돌린다: 연주자 관리자 경로가 공용 set_primary_nationality 로 바뀌었고,
# 그 테스트가 보는 연주자(186·204·206·228·244·495)는 0016 이 건드리지 않는다.
for integration in composer_nationalities_integration artist_nationalities_integration; do
  if ! cargo test --quiet --manifest-path "$repo_root/Cargo.toml" \
    --test "$integration" -- --ignored --test-threads=1 --nocapture; then
    echo "실패: 저장소 통합 테스트 $integration" >&2
    fail=1
  fi
done

# 서버가 넣는 길(sqlx MIGRATOR)로도 넣어 본다. 같은 사본을 새 DB 에 올리고, 0012 까지는 이미 들어간 것으로 적는다.
db --execute="CREATE DATABASE classicmap_sqlx"
docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
  mysql --default-character-set=utf8mb4 --user=root classicmap_sqlx < "$work_dir/fixture.sql"
"$py" -I - "$repo_root/migrations" > "$work_dir/sqlx_applied.sql" <<'PY'
import hashlib
import os
import sys

mig = sys.argv[1]
print("CREATE TABLE _sqlx_migrations (version BIGINT PRIMARY KEY, description TEXT NOT NULL,"
      " installed_on TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, success BOOLEAN NOT NULL,"
      " checksum BLOB NOT NULL, execution_time BIGINT NOT NULL);")
for name in sorted(os.listdir(mig)):
    version, _, rest = name.partition("_")
    if not name.endswith(".sql") or int(version) >= 202612190013:
        continue
    digest = hashlib.sha384(open(os.path.join(mig, name), "rb").read()).hexdigest()
    description = rest[: -len(".sql")].replace("_", " ")
    print(f"INSERT INTO _sqlx_migrations VALUES ({version}, '{description}', NOW(), 1, X'{digest}', 0);")
PY
docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
  mysql --user=root classicmap_sqlx < "$work_dir/sqlx_applied.sql"
sqlx_url="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap_sqlx"
for round in 1 2; do
  if ! DATABASE_URL="$sqlx_url" cargo run --quiet --manifest-path "$repo_root/Cargo.toml" --bin migrate; then
    echo "실패: sqlx migrate ${round}번째" >&2
    fail=1
  fi
done
sqlx_db() {
  docker exec --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --default-character-set=utf8mb4 --user=root --batch --skip-column-names classicmap_sqlx "$@"
}
check "sqlx 가 넣은 migration" "202612190013 202612190014 202612190015 202612190016" \
  "$(sqlx_db --execute="SELECT version FROM _sqlx_migrations WHERE version >= 202612190013 AND success = 1 ORDER BY version" | tr '\n' ' ' | sed 's/ $//')"
check "sqlx 길 작곡가 국적 줄이 mysql 길과 같음" "$c2_state" "$(sqlx_db --execute="$nation_sum")"
check "sqlx 길 연주자 국적 줄이 mysql 길과 같음" "$a_state" "$(sqlx_db --execute="$artist_nation_all")"
check "sqlx 길 artists 가 mysql 길과 같음" "$a_full" "$(sqlx_db --execute="$artists_full_sum")"

if [[ "$fail" != 0 ]]; then
  echo "작곡가 국적·연주자 대표 국적 시험 실패" >&2
  exit 1
fi
echo "작곡가 국적·연주자 대표 국적 시험 통과"
