#!/usr/bin/env bash
# QID 채우기(202612190002)와 그 연주자 수상 줄(202612190003) migration 시험.
# 임시 MySQL 에 운영과 같은 칸·유일 키의 authority_entities·entity_names·external_identifiers·artist_awards 와
# 운영에서 내보낸 연주자·엔티티 전부·외부 식별자 전부·수상 줄
# (seed_pipeline/curation/award-qid-fill-2026-12-19/artists.jsonl·entities.jsonl·awards.jsonl)을 올리고
# 두 migration 을 문장마다 넣어 영향 행 수가 모두 1 인지, 다시 넣으면 0 인지, 불변식이 지켜지는지 본다.
# 운영·홈서버 DB 에는 쓰지 않는다.
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
data_dir="$repo_root/seed_pipeline/curation/award-qid-fill-2026-12-19"
link_sql="$repo_root/migrations/202612190002_link_artist_wikidata_qids.sql"
award_sql="$repo_root/migrations/202612190003_add_awards_for_linked_artists.sql"
container_name="classicmap-award-qid-${$}"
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

python3 -I - "$data_dir" "$link_sql" "$award_sql" "$work_dir" <<'PY'
import json
import sys

data_dir, link_sql, award_sql, out_dir = sys.argv[1:5]


def load(name):
    return [json.loads(x) for x in open(f"{data_dir}/{name}", encoding="utf-8")]


def lit(v):
    if v is None:
        return "NULL"
    if isinstance(v, int):
        return str(v)
    return "'" + str(v).replace("\\", "\\\\").replace("'", "''") + "'"


artists, entities, rows = load("artists.jsonl"), load("entities.jsonl"), load("awards.jsonl")
# artists.jsonl 은 prepare.py 가 확정 QID 를 채운 뒤라, 운영 상태(엔티티 없음)로 되돌려 올린다
fixture = [
    """CREATE TABLE authority_entities (
  id char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  entity_kind varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  editorial_status varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DISCOVERED',
  origin varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'seed',
  editor_locked tinyint(1) NOT NULL DEFAULT '0',
  canonical_source_record_id bigint unsigned DEFAULT NULL,
  created_at timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  CONSTRAINT chk_authority_entities_kind CHECK (entity_kind in ('person','ensemble','orchestra','choir','organization')),
  CONSTRAINT chk_authority_entities_origin CHECK (origin in ('manual','seed')),
  CONSTRAINT chk_authority_entities_status CHECK (editorial_status in ('DISCOVERED','IDENTIFIERS_MATCHED','FACTS_VERIFIED','EDITOR_REVIEWED','PUBLISHED','REVIEW_REQUIRED'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
    """CREATE TABLE entity_names (
  id bigint unsigned NOT NULL AUTO_INCREMENT,
  authority_entity_id char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  locale varchar(35) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  name_kind varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  name_value varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  normalized_value varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  is_preferred tinyint(1) NOT NULL DEFAULT '0',
  transliteration_status varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  origin varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'seed',
  editor_locked tinyint(1) NOT NULL DEFAULT '0',
  source_record_id bigint unsigned DEFAULT NULL,
  created_at timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  updated_at timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_entity_names_identity (authority_entity_id,locale,name_kind,normalized_value),
  CONSTRAINT fk_entity_names_authority FOREIGN KEY (authority_entity_id) REFERENCES authority_entities (id) ON DELETE CASCADE,
  CONSTRAINT chk_entity_names_kind CHECK (name_kind in ('canonical','alias','transliteration','former')),
  CONSTRAINT chk_entity_names_origin CHECK (origin in ('manual','seed'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
    """CREATE TABLE external_identifiers (
  id bigint unsigned NOT NULL AUTO_INCREMENT,
  authority_entity_id char(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  namespace varchar(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  external_id varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  source_record_id bigint unsigned DEFAULT NULL,
  verified_at timestamp(6) NULL DEFAULT NULL,
  created_at timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (id),
  UNIQUE KEY uq_external_identifiers_namespace_value (namespace,external_id),
  KEY idx_external_identifiers_entity (authority_entity_id),
  CONSTRAINT fk_external_identifiers_authority FOREIGN KEY (authority_entity_id) REFERENCES authority_entities (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
    """CREATE TABLE artists (
  id int NOT NULL PRIMARY KEY,
  name varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  english_name varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  authority_entity_id char(36) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  origin varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'manual',
  UNIQUE KEY uq_artists_authority (authority_entity_id),
  CONSTRAINT fk_artists_authority FOREIGN KEY (authority_entity_id) REFERENCES authority_entities (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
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
  evidence_url varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  verified_at date DEFAULT NULL,
  PRIMARY KEY (id),
  KEY idx_artist_id (artist_id),
  CONSTRAINT artist_awards_ibfk_1 FOREIGN KEY (artist_id) REFERENCES artists (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;""",
    "INSERT INTO authority_entities (id, entity_kind) VALUES\n"
    + ",\n".join(f"({lit(e['id'])}, {lit(e['entity_kind'])})" for e in entities) + ";",
    "INSERT INTO external_identifiers (authority_entity_id, namespace, external_id) VALUES\n"
    + ",\n".join(
        f"({lit(e['id'])}, {lit(ns)}, {lit(v)})" for e in entities for ns, v in e["identifiers"] or []
    )
    + ";",
    "INSERT INTO artists (id, name, english_name, authority_entity_id, origin) VALUES\n"
    + ",\n".join(
        f"({a['id']}, {lit(a['name'])}, {lit(a['english_name'])}, {lit(a['authority_entity_id'])},"
        f" {lit(a['origin'])})"
        for a in artists
    )
    + ";",
]
cols = ["id", "artist_id", "year", "award_name", "award_type", "organization", "category",
        "ranking", "source", "notes", "display_order", "award_name_en", "evidence_url",
        "verified_at"]
fixture.append(
    f"INSERT INTO artist_awards ({', '.join(cols)}) VALUES\n"
    + ",\n".join("(" + ", ".join(lit(r[c]) for c in cols) + ")" for r in rows) + ";"
)
open(f"{out_dir}/fixture.sql", "w", encoding="utf-8").write("\n".join(fixture) + "\n")

stepwise, n = [], 0
for path in (link_sql, award_sql):
    statement = []
    for line in open(path, encoding="utf-8"):
        if line.startswith("--") or not line.strip():
            continue
        statement.append(line.rstrip("\n"))
        if line.rstrip().endswith(";"):
            n += 1
            stepwise += ["\n".join(statement), f"SELECT {n}, ROW_COUNT();"]
            statement = []
    assert not statement
open(f"{out_dir}/stepwise.sql", "w", encoding="utf-8").write("\n".join(stepwise) + "\n")
print(f"연주자 {len(artists)}, 엔티티 {len(entities)}, 수상 줄 {len(rows)}, 문장 {n}")
PY

checksum="SELECT
  (SELECT CONCAT(COUNT(*), ':', BIT_XOR(CRC32(CONCAT_WS('|', id, authority_entity_id)))) FROM artists),
  (SELECT COUNT(*) FROM authority_entities), (SELECT COUNT(*) FROM entity_names),
  (SELECT COUNT(*) FROM external_identifiers),
  (SELECT CONCAT(COUNT(*), ':', BIT_XOR(CRC32(CONCAT_WS('|', id, artist_id, year, award_name,
    category, ranking, notes, evidence_url))) ) FROM artist_awards)"

now_ms() { python3 -I -c 'import time; print(int(time.time() * 1000))'; }

db < "$work_dir/fixture.sql"
start=$(now_ms)
db < "$link_sql"
db < "$award_sql"
first_ms=$(( $(now_ms) - start ))
start=$(now_ms)
db < "$link_sql"
db < "$award_sql"
second_ms=$(( $(now_ms) - start ))
timed=$(db --execute="$checksum")

db --execute="DROP TABLE artist_awards; DROP TABLE artists; DROP TABLE external_identifiers;
  DROP TABLE entity_names; DROP TABLE authority_entities;"
db < "$work_dir/fixture.sql"
awards_before=$(db --execute="SELECT COUNT(*) FROM artist_awards")
db < "$work_dir/stepwise.sql" > "$work_dir/first.tsv"
first=$(db --execute="$checksum")
db < "$work_dir/stepwise.sql" > "$work_dir/again.tsv"
second=$(db --execute="$checksum")

statements=$(wc -l < "$work_dir/first.tsv" | tr -d ' ')
not_one=$(awk -F'\t' '$2 != 1' "$work_dir/first.tsv" | wc -l | tr -d ' ')
again_changed=$(awk -F'\t' '$2 != 0' "$work_dir/again.tsv" | wc -l | tr -d ' ')
award_inserts=$(grep -c '^INSERT ' "$award_sql" || true)
awards_after=$(db --execute="SELECT COUNT(*) FROM artist_awards")
# 이은 연주자마다 위키데이터 식별자가 decisions/qid.jsonl 의 확정 QID 하나뿐이어야 한다
expected_links=$(python3 -I -c "
import json, sys
rows = [json.loads(x) for x in open(sys.argv[1], encoding='utf-8')]
print(','.join(f\"{r['artist_id']}={r['qid']}\" for r in sorted(rows, key=lambda r: r['artist_id']) if r['verdict'] == 'confirm'))
" "$data_dir/decisions/qid.jsonl")
links=$(db --execute="SELECT GROUP_CONCAT(CONCAT(a.id, '=', e.external_id) ORDER BY a.id)
  FROM artists a JOIN external_identifiers e ON e.authority_entity_id = a.authority_entity_id
  AND e.namespace = 'wikidata' WHERE a.id IN (SELECT artist_id FROM (SELECT DISTINCT a2.id artist_id
  FROM artists a2 JOIN entity_names n ON n.authority_entity_id = a2.authority_entity_id
  WHERE n.origin = 'manual') s)")
dup=$(db --execute="SELECT COUNT(*) FROM (SELECT artist_id, award_name, year, category, COUNT(*) c
  FROM artist_awards GROUP BY artist_id, award_name, year, category, notes HAVING c > 1) d")
shared_qid=$(db --execute="SELECT COUNT(*) FROM (SELECT e.external_id FROM artists a
  JOIN external_identifiers e ON e.authority_entity_id = a.authority_entity_id AND e.namespace = 'wikidata'
  GROUP BY e.external_id HAVING COUNT(DISTINCT a.id) > 1) s")

echo "문장 ${statements}개, 영향 행 수가 1 이 아닌 문장 ${not_one}개, 다시 넣었을 때 바뀐 문장 ${again_changed}개"
echo "두 파일을 통째로 넣는 데 처음 ${first_ms}ms, 두 번째 ${second_ms}ms"
echo "수상 줄 ${awards_before} → ${awards_after} (넣기 ${award_inserts}), 겹친 줄 ${dup}, 여러 연주자가 같은 QID ${shared_qid}"
echo "이은 연주자: ${links}"
echo "처음 적용 뒤: ${first}"
echo "다시 적용 뒤: ${second}"
echo "통째로 넣은 표: ${timed}"

if [[ "$not_one" != 0 || "$again_changed" != 0 || "$first" != "$second" || "$timed" != "$first" \
  || "$awards_after" != $((awards_before + award_inserts)) || "$dup" != 0 || "$shared_qid" != 0 \
  || "$links" != "$expected_links" ]]; then
  echo "QID 채우기 migration 시험 실패 (기대 링크: ${expected_links})" >&2
  exit 1
fi
echo "QID 채우기 migration 검증 완료"
