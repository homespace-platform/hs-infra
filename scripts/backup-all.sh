#!/bin/sh
# Full HomeSpace data backup, run ON the server: sh backup-all.sh
# Output: ~/hs-backup-<date>.tar (Postgres x2, MongoDB; Redis is only counters and cache) + .sha256
# Read-only for running services: dumps use the credentials already inside each container.
set -eu

STAMP=$(date +%Y%m%d-%H%M)
OUT="$HOME/hs-backup-$STAMP"
mkdir -p "$OUT"

# Finds the container of an hs-infra service (docker compose or swarm naming).
find_ct() {
  id=$(docker ps -q --filter "label=com.docker.compose.service=$1" | head -n1)
  [ -n "$id" ] || id=$(docker ps --filter "label=com.docker.swarm.service.name" --format '{{.ID}} {{.Label "com.docker.swarm.service.name"}}' | awk -v s="$1" '$2 ~ ("_" s "$") {print $1; exit}')
  [ -n "$id" ] || { echo "Khong tim thay container: $1" >&2; exit 1; }
  echo "   -> $(docker inspect -f '{{.Name}}' "$id")" >&2
  echo "$id"
}

echo "== Postgres (keycloak + homespace_core)"
docker exec "$(find_ct postgres)" sh -c 'pg_dumpall -U "$POSTGRES_USER"' | gzip > "$OUT/postgres.sql.gz"

echo "== Postgres AI (homespace_ai, pgvector)"
docker exec "$(find_ct postgres-ai)" sh -c 'pg_dumpall -U "$POSTGRES_USER"' | gzip > "$OUT/postgres-ai.sql.gz"

echo "== MongoDB (chat, news, notification)"
docker exec "$(find_ct mongodb)" sh -c 'mongodump --quiet --username "$MONGO_INITDB_ROOT_USERNAME" --password "$MONGO_INITDB_ROOT_PASSWORD" --authenticationDatabase admin --archive --gzip' > "$OUT/mongodb.archive.gz"

# An empty or tiny dump means the command failed silently.
for f in "$OUT"/*; do
  [ "$(wc -c < "$f")" -gt 1000 ] || { echo "LOI: $f qua nho, backup hong" >&2; exit 1; }
done
gzip -t "$OUT/postgres.sql.gz" "$OUT/postgres-ai.sql.gz"

tar -cf "$OUT.tar" -C "$HOME" "hs-backup-$STAMP"
rm -rf "$OUT"
sha256sum "$OUT.tar" > "$OUT.tar.sha256"
ls -lh "$OUT.tar"
echo
echo "Xong. Tren may Windows chay (PowerShell):"
echo "  scp <user>@<server>:$OUT.tar* D:\\Backups\\"
