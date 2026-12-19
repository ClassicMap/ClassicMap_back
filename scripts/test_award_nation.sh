#!/usr/bin/env bash
# 수상 부문 영어·연주자 국적 여러 개 migration(202612190007~202612190012) 시험.
#
# 운영에서 artists·artist_awards 를 읽기 전용으로 내보내 임시 MySQL 8.0 에 올린다.
# 표는 운영 SHOW CREATE TABLE 그대로 만들고, 올리지 않은 표를 가리키는 외래 키만 뺀다.
# entity_images 는 정의만(줄 없음), v_artists_full 은 운영 뷰 정의로 만든다(API 저장소 시험용).
# 내보낸 값은 임시 폴더에만 두고 끝나면 지운다. 운영·홈서버 DB 에는 쓰지 않는다.
#
# 보는 것:
#   - 데이터 문장마다 영향 행 수(국적 1단계 한 문장, 부문 영어·국적 2단계는 문장마다 1), 다시 넣으면 0.
#   - 부문 영어 값이 decisions/category_en.jsonl 과 같고, 수상 줄의 다른 칸·artists 는 그대로.
#   - 국적 줄 수·대표 국적 없는 연주자 수, 연주자마다 display_order 가 겹치지 않음.
#   - 저장소(목록·상세·검색) 통합 테스트: tests/artist_nationalities_integration.rs
#   - 서버가 쓰는 sqlx MIGRATOR 로 넣어도(두 번) 같은 결과.
# 기대값은 12/19 운영 상태로 박혀 있어 운영에 넣은 뒤에는 그대로 다시 돌릴 수 없다.
#
# 사용: QP=<qp.sh 경로> bash scripts/test_award_nation.sh
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
curation="$repo_root/seed_pipeline/curation/award-nation-2026-12-19"
qp=${QP:?QP 에 운영 읽기 전용 질의 도구(qp.sh) 경로를 넣어 주세요}
container_name="classicmap-award-nation-${$}"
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
tables = ["artists", "artist_awards", "entity_images"]
with_rows = {"artists", "artist_awards"}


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
    rows = [json.loads(unescape(x)) for x in query(f"SELECT JSON_OBJECT({body}) FROM {table} ORDER BY id")]
    if len(rows) != expected:
        raise SystemExit(f"{table} 내보내기가 어긋났습니다: 줄 {len(rows)}/{expected}")
    counts[table] = len(rows)
    cols = ", ".join(f"`{c}`" for c in columns)
    for start in range(0, len(rows), 500):
        chunk = rows[start:start + 500]
        fixture.append(f"INSERT INTO {table} ({cols}) VALUES\n"
                       + ",\n".join("(" + ", ".join(lit(r[c]) for c in columns) + ")" for r in chunk) + ";")
fixture.append("SET FOREIGN_KEY_CHECKS = 1;")
view = unescape(query("SHOW CREATE VIEW v_artists_full")[0].split("\t")[1])
view = re.sub(r"DEFINER=`[^`]*`@`[^`]*` ", "", view)
fixture.append(view + ";")
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")
print("운영 사본: " + ", ".join(f"{t} {n}" for t, n in counts.items()))
PY

# 데이터 문장마다 ROW_COUNT 를 찍는 판
python3 -I - "$repo_root/migrations" "$work_dir" <<'PY'
import sys

mig, out_dir = sys.argv[1:3]
for name in ("202612190009_fill_artist_nationalities_from_legacy",
             "202612190010_fill_artist_award_category_en",
             "202612190011_add_second_artist_nationalities",
             "202612190012_set_primary_nationality_for_international_artists"):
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

artists_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, name, english_name, nationality, birth_year,
  MD5(COALESCE(bio, '')), updated_at))) FROM artists WHERE id NOT IN (228, 232)"
awards_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, year, award_name, award_name_en,
  award_type, organization, category, ranking, source, MD5(COALESCE(notes, '')), display_order,
  evidence_url, verified_at))) FROM artist_awards"
artists_full_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, name, nationality))) FROM artists"
category_en_sum="SELECT COUNT(category_en), BIT_XOR(CRC32(CONCAT_WS('|', id, category_en))) FROM artist_awards"
nation_sum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', artist_id, country_code, display_order, source,
  COALESCE(evidence_url, '')))) FROM artist_nationalities"

db < "$work_dir/fixture.sql"
artists_before=$(db --execute="$artists_sum")
awards_before=$(db --execute="$awards_sum")

# DDL
db < "$repo_root/migrations/202612190007_add_artist_award_category_en.sql"
db < "$repo_root/migrations/202612190008_add_artist_nationalities.sql"
check "category_en 칸 생김" "1" "$(db --execute="SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'artist_awards' AND COLUMN_NAME = 'category_en'")"

# 국적 1단계
db < "$work_dir/202612190009_stepwise.sql" > "$work_dir/n1_first.tsv"
n1_state=$(db --execute="$nation_sum")
db < "$work_dir/202612190009_stepwise.sql" > "$work_dir/n1_again.tsv"
check "국적 1단계 넣은 줄" "729" "$(cut -f2 "$work_dir/n1_first.tsv")"
check "국적 1단계 다시 넣은 줄" "0" "$(cut -f2 "$work_dir/n1_again.tsv")"
check "국적 1단계 다시 넣은 뒤 상태 같음" "$n1_state" "$(db --execute="$nation_sum")"
check "국적 줄 없는 연주자(International 4·소련 6·유고슬라비아 1)" "11" \
  "$(db --execute="SELECT COUNT(*) FROM artists a WHERE NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id)")"
check "국적 줄 없는 연주자의 값" "International 4|소련 6|유고슬라비아 1" \
  "$(db --execute="SELECT CONCAT(nationality, ' ', COUNT(*)) FROM artists a WHERE NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id) GROUP BY nationality ORDER BY nationality" | paste -sd '|' -)"
expected_legacy=$(python3 -I -c "
import json, sys
m = json.load(open(sys.argv[1], encoding='utf-8'))['map']
rows = sorted((json.loads(l)['id'], m[json.loads(l)['nationality']]) for l in open(sys.argv[2], encoding='utf-8') if json.loads(l)['nationality'] in m)
print('\n'.join(f'{i}:{c}' for i, c in rows))
" "$curation/nationality_map.json" "$curation/artists.jsonl" | cksum)
check "국적 1단계 값이 대응표와 같음" "$expected_legacy" \
  "$(db --execute="SELECT CONCAT(artist_id, ':', country_code) FROM artist_nationalities ORDER BY artist_id" | cksum)"

# 부문 영어
db < "$work_dir/202612190010_stepwise.sql" > "$work_dir/c_first.tsv"
c_state=$(db --execute="$category_en_sum")
db < "$work_dir/202612190010_stepwise.sql" > "$work_dir/c_again.tsv"
check "부문 영어 문장 수" "1638" "$(wc -l < "$work_dir/c_first.tsv" | tr -d ' ')"
check "부문 영어 영향 행 수가 1 이 아닌 문장" "0" "$(awk -F'\t' '$2 != 1' "$work_dir/c_first.tsv" | wc -l | tr -d ' ')"
check "부문 영어 다시 넣었을 때 바뀐 문장" "0" "$(awk -F'\t' '$2 != 0' "$work_dir/c_again.tsv" | wc -l | tr -d ' ')"
check "부문 영어 다시 넣은 뒤 상태 같음" "$c_state" "$(db --execute="$category_en_sum")"
expected_c=$(python3 -I -c "
import json, sys
rows = [json.loads(l) for l in open(sys.argv[1], encoding='utf-8')]
print('\n'.join(f\"{r['id']}\t{r['category_en']}\" for r in sorted(rows, key=lambda r: r['id']) if r['category_en']))
" "$curation/decisions/category_en.jsonl" | cksum)
check "부문 영어 값이 판정 파일과 같음" "$expected_c" \
  "$(db --execute="SELECT id, category_en FROM artist_awards WHERE category_en IS NOT NULL ORDER BY id" | cksum)"
check "수상 줄 다른 칸 그대로" "$awards_before" "$(db --execute="$awards_sum")"
check "부문 없는 줄에 영어 없음" "0" "$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE category IS NULL AND category_en IS NOT NULL")"
check "부문 영어에 한글 없음" "0" "$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE category_en REGEXP '[가-힣]'")"

# 국적 2단계
db < "$work_dir/202612190011_stepwise.sql" > "$work_dir/n2_first.tsv"
n2_state=$(db --execute="$nation_sum")
db < "$work_dir/202612190011_stepwise.sql" > "$work_dir/n2_again.tsv"
check "국적 2단계 문장 수" "31" "$(wc -l < "$work_dir/n2_first.tsv" | tr -d ' ')"
check "국적 2단계 영향 행 수가 1 이 아닌 문장" "0" "$(awk -F'\t' '$2 != 1' "$work_dir/n2_first.tsv" | wc -l | tr -d ' ')"
check "국적 2단계 다시 넣었을 때 바뀐 문장" "0" "$(awk -F'\t' '$2 != 0' "$work_dir/n2_again.tsv" | wc -l | tr -d ' ')"
check "국적 2단계 다시 넣은 뒤 상태 같음" "$n2_state" "$(db --execute="$nation_sum")"
# 대표 국적(International 이던 228·232)
db < "$work_dir/202612190012_stepwise.sql" > "$work_dir/p_first.tsv"
p_state=$(db --execute="$nation_sum")
db < "$work_dir/202612190012_stepwise.sql" > "$work_dir/p_again.tsv"
check "대표 국적 문장마다 영향 행 수" "1 1 1 1" "$(cut -f2 "$work_dir/p_first.tsv" | tr '\n' ' ' | sed 's/ $//')"
check "대표 국적 다시 넣은 줄" "0 0 0 0" "$(cut -f2 "$work_dir/p_again.tsv" | tr '\n' ' ' | sed 's/ $//')"
check "대표 국적 다시 넣은 뒤 상태 같음" "$p_state" "$(db --execute="$nation_sum")"
check "228·232 nationality 칸과 국적 줄" "228 Canada CA 0 wikidata+wikipedia|232 Italy IT 0 wikidata+wikipedia" \
  "$(db --execute="SELECT CONCAT_WS(' ', a.id, a.nationality, n.country_code, n.display_order, n.source) FROM artists a JOIN artist_nationalities n ON n.artist_id = a.id WHERE a.id IN (228, 232) ORDER BY a.id" | paste -sd '|' -)"
check "국적 줄 없는 연주자(International 2·소련 6·유고슬라비아 1)" "International 2|소련 6|유고슬라비아 1" \
  "$(db --execute="SELECT CONCAT(nationality, ' ', COUNT(*)) FROM artists a WHERE NOT EXISTS (SELECT 1 FROM artist_nationalities n WHERE n.artist_id = a.id) GROUP BY nationality ORDER BY nationality" | paste -sd '|' -)"
check "국적 줄 전체" "762" "$(db --execute="SELECT COUNT(*) FROM artist_nationalities")"
check "국적이 둘 이상인 연주자" "28" "$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id FROM artist_nationalities GROUP BY artist_id HAVING COUNT(*) > 1) x")"
check "연주자 안 display_order 겹침" "0" "$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id, display_order FROM artist_nationalities GROUP BY artist_id, display_order HAVING COUNT(*) > 1) x")"
check "대표 국적 없이 들어간 줄" "0" "$(db --execute="SELECT COUNT(*) FROM artist_nationalities n WHERE NOT EXISTS (SELECT 1 FROM artist_nationalities z WHERE z.artist_id = n.artist_id AND z.display_order = 0)")"
check "artists 그대로(228·232 빼고)" "$artists_before" "$(db --execute="$artists_sum")"
check "조성진(186)·이지윤(244)·아르헤리치(204)·키신(206)" "186:KR 204:AR,CH 206:RU,IL,GB 244:KR" \
  "$(db --execute="SELECT CONCAT(artist_id, ':', GROUP_CONCAT(country_code ORDER BY display_order)) FROM artist_nationalities WHERE artist_id IN (186, 204, 206, 244) GROUP BY artist_id ORDER BY artist_id" | tr '\n' ' ' | sed 's/ $//')"

# 저장소 통합 테스트(목록·상세·검색이 내보내는 값)
host_port=$(docker port "$container_name" 3306/tcp | awk -F: 'NR == 1 { print $NF }')
export DATABASE_URL="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap"
if ! cargo test --quiet --manifest-path "$repo_root/Cargo.toml" \
  --test artist_nationalities_integration -- --ignored --test-threads=1 --nocapture; then
  echo "실패: 저장소 통합 테스트" >&2
  fail=1
fi

# 서버가 넣는 길(sqlx MIGRATOR)로도 넣어 본다. 같은 사본을 새 DB 에 올리고, 0006 까지는 이미 들어간 것으로 적는다.
db --execute="CREATE DATABASE classicmap_sqlx"
docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
  mysql --default-character-set=utf8mb4 --user=root classicmap_sqlx < "$work_dir/fixture.sql"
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
    if not name.endswith(".sql") or int(version) >= 202612190007:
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
check "sqlx 가 넣은 migration" "202612190007 202612190008 202612190009 202612190010 202612190011 202612190012" \
  "$(sqlx_db --execute="SELECT version FROM _sqlx_migrations WHERE version >= 202612190007 AND success = 1 ORDER BY version" | tr '\n' ' ' | sed 's/ $//')"
check "sqlx 길 artists 가 mysql 길과 같음" "$(db --execute="$artists_full_sum")" "$(sqlx_db --execute="$artists_full_sum")"
check "sqlx 길 국적 줄이 mysql 길과 같음" "$(db --execute="$nation_sum")" "$(sqlx_db --execute="$nation_sum")"
check "sqlx 길 부문 영어가 mysql 길과 같음" "$(db --execute="$category_en_sum")" "$(sqlx_db --execute="$category_en_sum")"

if [[ "$fail" != 0 ]]; then
  echo "수상 부문 영어·국적 시험 실패" >&2
  exit 1
fi
echo "수상 부문 영어·국적 시험 통과"
