#!/usr/bin/env bash
# 연주 담기(user_favorite_performances) 통합 테스트.
# 임시 MySQL 에 최소 표와 새 migration(202612100001)만 올려 돌린다. 운영·홈서버 DB 에는 쓰지 않는다.
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
container_name="classicmap-favorite-performances-${$}"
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

for file in scripts/fixtures/user_favorite_performances_minimal_schema.sql \
  migrations/202612100001_add_user_favorite_performances.sql; do
  docker exec --interactive --env MYSQL_PWD="$database_password" "$container_name" \
    mysql --default-character-set=utf8mb4 --user=root classicmap < "$repo_root/$file"
done

host_port=$(docker port "$container_name" 3306/tcp | awk -F: 'NR == 1 { print $NF }')
export DATABASE_URL="mysql://root:${database_password}@127.0.0.1:${host_port}/classicmap"

cargo test --quiet --manifest-path "$repo_root/Cargo.toml" \
  --test favorite_performances_integration -- --ignored --test-threads=1

echo "연주 담기 검증 완료"
