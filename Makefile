# Backup du lieu HomeSpace (Postgres x2 + MongoDB). Redis chi la cache nen khong luu.
#   Tu may cua ban (Git Bash): make backup SERVER=root@<ip>
# File backup chua du lieu ca nhan: giu ngoai repo, khong gui cho ai.
# KHONG gom file tren S3 va cac khoa trong .env (nhat la HOMESPACE_ENCRYPTION_KEY).
DIR ?= $(HOME)/hs-backups

# Chay tren server. Chi doc: dung mat khau co san ben trong tung container.
define DUMP
set -euo pipefail
umask 077
OUT=$$(mktemp -d "$$HOME/hs-backup-$$(date +%Y%m%d-%H%M%S).XXXXXX")

# Container cua mot service (docker compose hoac swarm).
find_ct() {
  id=$$(docker ps -q --filter "label=com.docker.compose.service=$$1" | head -n1)
  [ -n "$$id" ] || id=$$(docker ps --filter "label=com.docker.swarm.service.name" --format '{{.ID}} {{.Label "com.docker.swarm.service.name"}}' | awk -v s="$$1" '$$2 ~ ("_" s "$$") {print $$1; exit}')
  [ -n "$$id" ] || { echo "Khong tim thay container: $$1" >&2; exit 1; }
  echo "   -> $$(docker inspect -f '{{.Name}}' "$$id")" >&2
  echo "$$id"
}

echo "== Postgres (keycloak + homespace_core)"
docker exec "$$(find_ct postgres)" sh -c 'pg_dumpall -U "$$POSTGRES_USER"' | gzip > "$$OUT/postgres.sql.gz"
echo "== Postgres AI (homespace_ai)"
docker exec "$$(find_ct postgres-ai)" sh -c 'pg_dumpall -U "$$POSTGRES_USER"' | gzip > "$$OUT/postgres-ai.sql.gz"
echo "== MongoDB (chat, news, notification)"
docker exec "$$(find_ct mongodb)" sh -c 'mongodump --quiet --username "$$MONGO_INITDB_ROOT_USERNAME" --password "$$MONGO_INITDB_ROOT_PASSWORD" --authenticationDatabase admin --archive --gzip' > "$$OUT/mongodb.archive.gz"

# Dump qua nho la hong, du lenh bao thanh cong.
for f in "$$OUT"/*; do
  [ "$$(wc -c < "$$f")" -gt 1000 ] || { echo "LOI: $$f qua nho, backup hong" >&2; exit 1; }
done
gzip -t "$$OUT/postgres.sql.gz" "$$OUT/postgres-ai.sql.gz"

tar -cf "$$OUT.tar" -C "$$HOME" "$${OUT##*/}"
sha256sum "$$OUT.tar" > "$$OUT.tar.sha256"
rm -- "$$OUT/postgres.sql.gz" "$$OUT/postgres-ai.sql.gz" "$$OUT/mongodb.archive.gz"
rmdir -- "$$OUT"
ls -lh "$$OUT.tar"
endef
# $(value) giu nguyen $$ de bash nhan dung mot $ sau khi make doi.
export DUMP_SCRIPT = $(subst $$$$,$$,$(value DUMP))

.PHONY: help backup backup-here need-server

help:
	@echo "make backup SERVER=user@ip [DIR=thu-muc]  dump tren server, tai ve may, doi chieu sha256"
	@echo "make backup-here                          chay ngay tren server, file nam o ~/"

need-server:
	@test -n "$(SERVER)" || { echo "Thieu SERVER, vd: make backup SERVER=root@1.2.3.4"; exit 1; }

backup: need-server
	@mkdir -p "$(DIR)"
	@set -e; log=$$(mktemp); trap 'rm -f "$$log"' EXIT; \
	printf '%s\n' "$$DUMP_SCRIPT" | tr -d '\r' | ssh "$(SERVER)" "bash -s" > "$$log" || { cat "$$log"; exit 1; }; \
	cat "$$log"; \
	remote=$$(sed -n 's/.* \(\/[^ ]*hs-backup-[^ ]*\.tar\)$$/\1/p' "$$log" | head -n1); \
	test -n "$$remote" || { echo "Khong thay ten file backup"; exit 1; }; \
	scp "$(SERVER):$$remote" "$(SERVER):$$remote.sha256" "$(DIR)/"; \
	f="$(DIR)/$${remote##*/}"; \
	test "$$(sha256sum < "$$f" | cut -d' ' -f1)" = "$$(cut -d' ' -f1 "$$f.sha256")" || { echo "SHA256 KHONG KHOP: $$f"; exit 1; }; \
	echo; echo "OK, da tai ve va khop sha256: $$f"

backup-here:
	@printf '%s\n' "$$DUMP_SCRIPT" | tr -d '\r' | bash -s
