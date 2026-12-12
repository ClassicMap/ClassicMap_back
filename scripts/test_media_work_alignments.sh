#!/usr/bin/env bash
# 단악장 곡 작품 단위 정렬 지도(media_work_alignments) 적재기·읽기 통합 테스트.
# 임시 MySQL 에 최소 표와 원본 파일·원본 구간 migration(202612049001·9002)과 정렬 지도 migration(202612100801·202612122301·202612122302)만 올려 돌린다. 운영·홈서버 DB 에는 쓰지 않는다.
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
container_name="classicmap-media-work-alignments-${$}"
database_password=${TEST_DB_PASSWORD:-$(openssl rand -hex 16)}

cleanup() {
  docker rm -f -v "$container_name" >/dev/null 2>&1 || true
}
trap cleanup EXIT

docker run --detach --rm \
  --name "$container_name" \
  --publish 127.0.0.1::3306 \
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

for file in scripts/fixtures/source_media_minimal_schema.sql \
  migrations/202612049001_add_media_files.sql \
  migrations/202612049002_add_source_segments.sql \
  migrations/202612100801_add_media_alignments.sql \
  migrations/202612122301_add_media_work_alignments.sql \
  migrations/202612122302_allow_track_segment_method.sql; do
  docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --default-character-set=utf8mb4 --user=root classicmap < "$repo_root/$file"
done

host_port=$(docker port "$container_name" 3306/tcp | awk -F: 'NR == 1 { print $NF }')
export DATABASE_URL="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap"

cargo test --quiet --manifest-path "$repo_root/Cargo.toml" \
  --test media_work_alignments_integration -- --ignored --test-threads=1

echo "작품 단위 정렬 지도 검증 완료"
