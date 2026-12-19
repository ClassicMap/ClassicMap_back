#!/usr/bin/env bash
# 산타 체칠리아 두 행 합치기(202612190004)·8명 생년·국적 바로잡기(202612190005)·
# 기호뿐인 수상 notes 비우기(202612190006) migration 시험.
#
# 운영에서 artists 와 artists 를 참조하는 8개 표(artist_awards·artist_specialties·concert_artists·
# performance_credits·performances·recording_contributors·recordings·user_favorite_artists)를
# 읽기 전용으로 내보내 임시 MySQL 8.0 에 올린다. 표는 운영 SHOW CREATE TABLE 그대로 만들고,
# 올리지 않은 표를 가리키는 외래 키만 뺀다(artists 를 가리키는 CASCADE 외래 키와 유일 키는 그대로).
# 내보낸 값은 임시 폴더에만 두고 끝나면 지운다. 운영·홈서버 DB 에는 쓰지 않는다.
#
# 시험 두 가지:
#   1. 운영 사본: 문장마다 영향 행 수가 기대값과 같은지, 다시 넣으면 0 인지, 347 참조 0·고아 0·
#      표별 줄 수가 (347 + 680 − 지운 줄) 인지, 다른 줄은 그대로인지(체크섬) 본다.
#   2. 합성: 운영 사본에 8개 표마다 347 쪽 가짜 줄(680 과 겹치는 줄 하나, 안 겹치는 줄 하나)을 더해
#      겹치는 줄은 지워지고 안 겹치는 줄은 680 으로 옮겨지는지 본다.
#
# 사용: QP=<qp.sh 경로> bash scripts/test_artist_facts_fix.sh
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
merge_sql="$repo_root/migrations/202612190004_merge_santa_cecilia_orchestra.sql"
facts_sql="$repo_root/migrations/202612190005_fix_linked_artist_birth_nationality.sql"
notes_sql="$repo_root/migrations/202612190006_clear_symbol_only_award_notes.sql"
facts_json="$repo_root/seed_pipeline/curation/artist-facts-fix-2026-12-19/decisions/facts.jsonl"
qp=${QP:?QP 에 운영 읽기 전용 질의 도구(qp.sh) 경로를 넣어 주세요}
container_name="classicmap-artist-facts-${$}"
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

# 운영에서 표 정의와 줄을 내보내 fixture.sql 을 만든다
python3 -I - "$qp" "$work_dir" <<'PY'
import json
import re
import subprocess
import sys

qp, out_dir = sys.argv[1:3]
tables = ["artists", "recordings", "artist_awards", "artist_specialties", "concert_artists",
          "performance_credits", "performances", "recording_contributors", "user_favorite_artists"]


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
    ddl = "\n".join(kept)
    ddl = re.sub(r",\n\)", "\n)", ddl)
    fixture.append(ddl + ";")
    columns = [c for c in query(
        "SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE()"
        f" AND TABLE_NAME = '{table}' AND GENERATION_EXPRESSION = '' ORDER BY ORDINAL_POSITION")]
    column_count = int(query(
        "SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE()"
        f" AND TABLE_NAME = '{table}' AND GENERATION_EXPRESSION = ''")[0])
    if len(columns) != column_count:
        raise SystemExit(f"{table} 칸 목록이 어긋났습니다: {len(columns)}/{column_count}")
    body = ", ".join(f"'{c}', `{c}`" for c in columns)
    expected = int(query(f"SELECT COUNT(*) FROM {table}")[0])
    rows = []
    if expected:
        rows = [json.loads(unescape(x))
                for x in query(f"SELECT JSON_OBJECT({body}) FROM {table} ORDER BY id")]
    if len(rows) != expected or "id" not in columns or (table != "artists" and "artist_id" not in columns):
        raise SystemExit(f"{table} 내보내기가 어긋났습니다: 줄 {len(rows)}/{expected}, 칸 {columns}")
    counts[table] = len(rows)
    cols = ", ".join(f"`{c}`" for c in columns)
    for start in range(0, len(rows), 500):
        chunk = rows[start:start + 500]
        fixture.append(f"INSERT INTO {table} ({cols}) VALUES\n"
                       + ",\n".join("(" + ", ".join(lit(r[c]) for c in columns) + ")" for r in chunk) + ";")
fixture.append("SET FOREIGN_KEY_CHECKS = 1;")
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")
print("운영 사본: " + ", ".join(f"{t} {n}" for t, n in counts.items()))
PY

# 문장마다 ROW_COUNT 를 찍는 판을 만든다
python3 -I - "$merge_sql" "$facts_sql" "$notes_sql" "$work_dir" <<'PY'
import sys

out_dir = sys.argv[4]
for name, path in (("merge", sys.argv[1]), ("facts", sys.argv[2]), ("notes", sys.argv[3])):
    stepwise, statement, n = [], [], 0
    for line in open(path, encoding="utf-8"):
        if line.lstrip().startswith("--") or not line.strip():
            continue
        statement.append(line.rstrip("\n"))
        if line.rstrip().endswith(";"):
            n += 1
            stepwise += ["\n".join(statement), f"SELECT {n}, ROW_COUNT();"]
            statement = []
    assert not statement, path
    open(f"{out_dir}/{name}_stepwise.sql", "w", encoding="utf-8").write("\n".join(stepwise) + "\n")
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

ref_tables="artist_awards artist_specialties concert_artists performance_credits performances recording_contributors recordings user_favorite_artists"

# 표마다 "347 줄 수/680 줄 수/전체 줄 수/347·680 밖 줄의 체크섬"(8086 은 286 으로 옮겨지므로 체크섬에서 뺀다)
snapshot() {
  local sql="" t
  for t in $ref_tables; do
    sql+="SELECT '$t', COALESCE(SUM(artist_id = 347), 0), COALESCE(SUM(artist_id = 680), 0), COUNT(*),
      (SELECT COALESCE(BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id))), 0) FROM $t WHERE artist_id NOT IN (347, 680)
      AND ('$t' <> 'recordings' OR id <> 8086)) FROM $t;"
  done
  db --execute="$sql"
}

orphans() {
  local sql="SELECT 0" t
  for t in $ref_tables; do
    sql+=" + (SELECT COUNT(*) FROM $t x WHERE NOT EXISTS (SELECT 1 FROM artists a WHERE a.id = x.artist_id))"
  done
  db --execute="$sql"
}

artist_checksum="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, name, english_name, birth_year, nationality,
  MD5(COALESCE(bio, '')), MD5(COALESCE(bio_en, '')), image_url))) FROM artists"
all_checksum() {
  local sql="" t
  for t in $ref_tables; do
    sql+="SELECT '$t', COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id))) FROM $t;"
  done
  db --execute="$sql$artist_checksum"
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

# ---------- 1. 운영 사본 ----------
db < "$work_dir/fixture.sql"
before=$(snapshot)
echo "--- 합치기 전 (표, 347, 680, 전체)"
echo "$before" | cut -f1-4

db < "$work_dir/merge_stepwise.sql" > "$work_dir/merge_first.tsv"
after=$(snapshot)
first_state=$(all_checksum)
db < "$work_dir/merge_stepwise.sql" > "$work_dir/merge_again.tsv"
second_state=$(all_checksum)

echo "--- 합친 뒤 (표, 347, 680, 전체)"
echo "$after" | cut -f1-4
echo "--- 문장별 영향 행 수 (처음)"
tr '\n' ' ' < "$work_dir/merge_first.tsv"; echo

# 기대: 소개 글 1, 8555 지움 1, recordings 8086→286 1, 마지막 artists 1, 나머지 0 (문장 18개)
expected_merge="1 1 0 0 1 0 0 0 0 0 0 0 0 0 0 0 0 1"
check "합치기 문장별 영향 행 수" "$expected_merge" "$(cut -f2 "$work_dir/merge_first.tsv" | tr '\n' ' ' | sed 's/ $//')"
check "합치기 다시 넣었을 때 바뀐 문장" "0" "$(awk -F'\t' '$2 != 0' "$work_dir/merge_again.tsv" | wc -l | tr -d ' ')"
check "합치기 다시 넣은 뒤 상태 같음" "$first_state" "$second_state"
check "347 행" "0" "$(db --execute='SELECT COUNT(*) FROM artists WHERE id = 347')"
check "347 참조 (8개 표 합)" "0" "$(echo "$after" | awk -F'\t' '{s += $2} END {print s + 0}')"
check "고아 참조 (8개 표 합)" "0" "$(orphans)"
check "347·680 밖 줄 그대로" "$(echo "$before" | cut -f1,5)" "$(echo "$after" | cut -f1,5)"
check "recordings 전체 줄 수 그대로" "$(echo "$before" | awk -F'\t' '$1 == "recordings" {print $4}')" \
  "$(echo "$after" | awk -F'\t' '$1 == "recordings" {print $4}')"
check "recording_contributors 는 8555 하나만 줄어듦" \
  "$(( $(echo "$before" | awk -F'\t' '$1 == "recording_contributors" {print $4}') - 1 ))" \
  "$(echo "$after" | awk -F'\t' '$1 == "recording_contributors" {print $4}')"
check "8555 없음" "0" "$(db --execute='SELECT COUNT(*) FROM recording_contributors WHERE id = 8555')"
check "8086 은 파파노(286)로" "286" "$(db --execute='SELECT artist_id FROM recordings WHERE id = 8086')"
for t in artist_awards artist_specialties concert_artists performance_credits performances user_favorite_artists; do
  check "$t 680 줄 수 = 347 + 680" \
    "$(echo "$before" | awk -F'\t' -v t="$t" '$1 == t {print $2 + $3}')" \
    "$(echo "$after" | awk -F'\t' -v t="$t" '$1 == t {print $3}')"
done
check "680 소개 글이 347 의 것과 같음" "1" "$(db --execute="SELECT COUNT(*) FROM artists WHERE id = 680
  AND bio LIKE '산타 체칠리아 국립 아카데미 오케스트라%' AND bio_en LIKE 'The Orchestra of the Accademia%'
  AND style IS NOT NULL AND style_en IS NOT NULL
  AND image_url LIKE 'https://is1-ssl.mzstatic.com/%' AND cover_image_url IS NULL")"

# 생년·국적
db < "$work_dir/facts_stepwise.sql" > "$work_dir/facts_first.tsv"
facts_state=$(db --execute="$artist_checksum")
db < "$work_dir/facts_stepwise.sql" > "$work_dir/facts_again.tsv"
facts_statements=$(wc -l < "$work_dir/facts_first.tsv" | tr -d ' ')
check "생년·국적 문장 수" "7" "$facts_statements"
check "생년·국적 영향 행 수가 1 이 아닌 문장" "0" "$(awk -F'\t' '$2 != 1' "$work_dir/facts_first.tsv" | wc -l | tr -d ' ')"
check "생년·국적 다시 넣었을 때 바뀐 문장" "0" "$(awk -F'\t' '$2 != 0' "$work_dir/facts_again.tsv" | wc -l | tr -d ' ')"
check "생년·국적 다시 넣은 뒤 상태 같음" "$facts_state" "$(db --execute="$artist_checksum")"
expected_facts=$(python3 -I -c "
import json, sys
out = []
for line in open(sys.argv[1], encoding='utf-8'):
    r = json.loads(line)
    b = r['birth_year']['value'] if r['birth_year']['verdict'] == 'fix' else r['birth_year']['current']
    n = r['nationality']['value'] if r['nationality']['verdict'] == 'fix' else r['nationality']['current']
    out.append(f\"{r['artist_id']}:{b}:{n}\")
print(','.join(sorted(out)))
" "$facts_json")
check "8명 생년·국적" "$expected_facts" "$(db --execute="SELECT GROUP_CONCAT(CONCAT(id, ':', birth_year, ':', nationality)
  ORDER BY CAST(id AS CHAR)) FROM artists WHERE id IN (192, 193, 195, 221, 229, 230, 244, 313)")"

# 기호뿐인 수상 notes
symbol_notes="SELECT COUNT(*) FROM artist_awards WHERE notes IS NOT NULL AND notes NOT REGEXP '[[:alnum:]]'"
notes_before=$(db --execute="$symbol_notes")
null_before=$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE notes IS NULL")
db < "$work_dir/notes_stepwise.sql" > "$work_dir/notes_first.tsv"
awards_state=$(db --execute="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, COALESCE(notes, '<null>')))) FROM artist_awards")
db < "$work_dir/notes_stepwise.sql" > "$work_dir/notes_again.tsv"
check "기호뿐인 notes (전)" "3" "$notes_before"
check "기호 notes 문장 영향 행 수" "1 1 1" "$(cut -f2 "$work_dir/notes_first.tsv" | tr '\n' ' ' | sed 's/ $//')"
check "기호 notes 다시 넣었을 때 바뀐 문장" "0" "$(awk -F'\t' '$2 != 0' "$work_dir/notes_again.tsv" | wc -l | tr -d ' ')"
check "기호뿐인 notes (후)" "0" "$(db --execute="$symbol_notes")"
check "NULL notes 가 3 늘어남" "$((null_before + 3))" "$(db --execute="SELECT COUNT(*) FROM artist_awards WHERE notes IS NULL")"
check "기호 notes 다시 넣은 뒤 상태 같음" "$awards_state" "$(db --execute="SELECT COUNT(*), BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, COALESCE(notes, '<null>')))) FROM artist_awards")"

# ---------- 2. 합성: 표마다 347 쪽 겹치는 줄·안 겹치는 줄 ----------
db --execute="DROP DATABASE classicmap; CREATE DATABASE classicmap;"
db < "$work_dir/fixture.sql"
db --execute="SET FOREIGN_KEY_CHECKS = 0;
INSERT INTO artist_awards (artist_id, year, award_name, category, ranking)
  SELECT 347, year, award_name, category, ranking FROM artist_awards WHERE artist_id = 680 ORDER BY id LIMIT 1;
INSERT INTO artist_awards (artist_id, year, award_name, category, ranking) VALUES (347, '2099', '시험 상', NULL, 'Winner');
INSERT INTO artist_specialties (artist_id, specialty) VALUES (680, '시험 겹침'), (347, '시험 겹침'), (347, '시험 단독');
INSERT INTO concert_artists (concert_id, artist_id, role) VALUES (990001, 680, 'orchestra'), (990001, 347, 'orchestra'), (990002, 347, 'orchestra');
INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary, display_order)
  SELECT performance_source_id, 347, role_code, 0, 9 FROM performance_credits WHERE artist_id = 680 ORDER BY id LIMIT 1;
INSERT INTO performance_credits (performance_source_id, artist_id, role_code, is_primary, display_order)
  SELECT performance_source_id, 347, 'chorus', 0, 9 FROM performance_credits WHERE artist_id = 680 ORDER BY id LIMIT 1;
CREATE TEMPORARY TABLE synth_performance AS SELECT * FROM performances ORDER BY id LIMIT 1;
UPDATE synth_performance SET id = (SELECT MAX(id) + 1 FROM performances), artist_id = 347,
  superseded_by_performance_id = NULL;
INSERT INTO performances SELECT * FROM synth_performance;
CREATE TEMPORARY TABLE synth_recording AS SELECT * FROM recordings WHERE id = 8086;
UPDATE synth_recording SET id = (SELECT MAX(id) + 1 FROM recordings);
INSERT INTO recordings SELECT * FROM synth_recording;
INSERT INTO recording_contributors (recording_id, track_id, artist_id, role_code, is_primary, display_order)
  SELECT recording_id, track_id, 347, role_code, 0, 9 FROM recording_contributors WHERE artist_id = 680 ORDER BY id LIMIT 1;
INSERT INTO recording_contributors (recording_id, track_id, artist_id, role_code, is_primary, display_order)
  SELECT recording_id, track_id, 347, 'chorus', 0, 9 FROM recording_contributors WHERE artist_id = 680 ORDER BY id LIMIT 1;
INSERT INTO user_favorite_artists (user_id, artist_id) VALUES (990001, 680), (990001, 347), (990002, 347);
SET FOREIGN_KEY_CHECKS = 1;"
synth_before=$(snapshot)
db < "$work_dir/merge_stepwise.sql" > "$work_dir/synth_first.tsv"
synth_after=$(snapshot)
db < "$work_dir/merge_stepwise.sql" > "$work_dir/synth_again.tsv"
echo "--- 합성: 합치기 전 / 뒤 (표, 347, 680, 전체)"
paste <(echo "$synth_before" | cut -f1-4) <(echo "$synth_after" | cut -f2-4)
echo "--- 합성: 문장별 영향 행 수"
tr '\n' ' ' < "$work_dir/synth_first.tsv"; echo
# 겹치는 줄: awards·specialties·concert·credits·contributors·favorites 에 하나씩(지움). performances 는 겹침 개념이 없어 옮김
check "합성: 문장별 영향 행 수" "1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1" \
  "$(cut -f2 "$work_dir/synth_first.tsv" | tr '\n' ' ' | sed 's/ $//')"
check "합성: 다시 넣었을 때 바뀐 문장" "0" "$(awk -F'\t' '$2 != 0' "$work_dir/synth_again.tsv" | wc -l | tr -d ' ')"
check "합성: 347 참조" "0" "$(echo "$synth_after" | awk -F'\t' '{s += $2} END {print s + 0}')"
check "합성: 고아 참조" "0" "$(orphans)"
check "합성: 347 행" "0" "$(db --execute='SELECT COUNT(*) FROM artists WHERE id = 347')"
for t in artist_awards artist_specialties concert_artists performance_credits user_favorite_artists; do
  check "합성: $t 680 = 680 + 347 − 겹침 1" \
    "$(echo "$synth_before" | awk -F'\t' -v t="$t" '$1 == t {print $2 + $3 - 1}')" \
    "$(echo "$synth_after" | awk -F'\t' -v t="$t" '$1 == t {print $3}')"
done
check "합성: recording_contributors 680 = 680 + 347 − 8555 − 겹침 1" \
  "$(echo "$synth_before" | awk -F'\t' '$1 == "recording_contributors" {print $2 + $3 - 2}')" \
  "$(echo "$synth_after" | awk -F'\t' '$1 == "recording_contributors" {print $3}')"
check "합성: performances 680 = 680 + 347" \
  "$(echo "$synth_before" | awk -F'\t' '$1 == "performances" {print $2 + $3}')" \
  "$(echo "$synth_after" | awk -F'\t' '$1 == "performances" {print $3}')"
check "합성: recordings 680 = 680 + 347 − 8086" \
  "$(echo "$synth_before" | awk -F'\t' '$1 == "recordings" {print $2 + $3 - 1}')" \
  "$(echo "$synth_after" | awk -F'\t' '$1 == "recordings" {print $3}')"
check "합성: 8086 은 파파노(286)로" "286" "$(db --execute='SELECT artist_id FROM recordings WHERE id = 8086')"
check "합성: 347·680 밖 줄 그대로" "$(echo "$synth_before" | cut -f1,5)" "$(echo "$synth_after" | cut -f1,5)"

# ---------- 3. 680 에 이미 소개 글이 있으면 덮지 않음 ----------
db --execute="DROP DATABASE classicmap; CREATE DATABASE classicmap;"
db < "$work_dir/fixture.sql"
db --execute="UPDATE artists SET bio = '기존 소개' WHERE id = 680"
db < "$merge_sql"
check "680 기존 소개 글 유지" "기존 소개:" "$(db --execute="SELECT CONCAT(bio, ':', COALESCE(bio_en, '')) FROM artists WHERE id = 680")"

if [[ "$fail" != 0 ]]; then
  echo "산타 체칠리아 합치기·생년 국적·수상 notes migration 시험 실패" >&2
  exit 1
fi
echo "산타 체칠리아 합치기·생년 국적·수상 notes migration 검증 완료"
