# Backup tu may cua ban (Git Bash): make backup SERVER=root@<ip>
# File backup chua du lieu ca nhan: giu ngoai repo, khong gui cho ai.
DIR ?= $(HOME)/hs-backups

.PHONY: help backup backup-here test need-server

help:
	@echo "make backup SERVER=user@ip [DIR=thu-muc]  dump tren server, tai ve may, doi chieu sha256"
	@echo "make backup-here                          chay tren server, file nam o ~/"
	@echo "make test                                 thu script backup voi docker gia"

need-server:
	@test -n "$(SERVER)" || { echo "Thieu SERVER, vd: make backup SERVER=root@1.2.3.4"; exit 1; }

backup: need-server
	@mkdir -p "$(DIR)"
	@set -e; log=$$(mktemp); trap 'rm -f "$$log"' EXIT; \
	tr -d '\r' < scripts/backup-all.sh | ssh "$(SERVER)" "bash -s" > "$$log" || { cat "$$log"; exit 1; }; \
	cat "$$log"; \
	remote=$$(sed -n 's/.* \(\/[^ ]*hs-backup-[^ ]*\.tar\)$$/\1/p' "$$log" | head -n1); \
	test -n "$$remote" || { echo "Khong thay ten file backup"; exit 1; }; \
	scp "$(SERVER):$$remote" "$(SERVER):$$remote.sha256" "$(DIR)/"; \
	f="$(DIR)/$${remote##*/}"; \
	test "$$(sha256sum < "$$f" | cut -d' ' -f1)" = "$$(cut -d' ' -f1 "$$f.sha256" | tr -d '\\')" || { echo "SHA256 KHONG KHOP: $$f"; exit 1; }; \
	echo; echo "OK, da tai ve va khop sha256: $$f"

backup-here:
	@bash scripts/backup-all.sh

test:
	@bash scripts/test-backup-all.sh
