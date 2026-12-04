#!/bin/bash
# Uses fake Docker commands and disposable data; never connects to a database.
set -euo pipefail

SCRIPT=$(cd "$(dirname "$0")" && pwd)/backup-all.sh
TEST_ROOT=$(mktemp -d "${TMPDIR:-/tmp}/homespace-backup-test.XXXXXX")
trap 'case "$TEST_ROOT" in */homespace-backup-test.*) rm -rf -- "$TEST_ROOT" ;; esac' EXIT
mkdir -p "$TEST_ROOT/bin" "$TEST_ROOT/home"
export HOME="$TEST_ROOT/home"
export PATH="$TEST_ROOT/bin:$PATH"

cat > "$TEST_ROOT/bin/date" <<'MOCK'
#!/bin/bash
printf '20261204-120000\n'
MOCK
cat > "$TEST_ROOT/bin/docker" <<'MOCK'
#!/bin/bash
set -euo pipefail
case "$1" in
  ps)
    service=${*: -1}
    if [[ ${BACKUP_TEST_MODE:-} == missing ]]; then exit 0; fi
    printf '%s\n' "${service##*=}"
    ;;
  inspect) printf '/fake-%s\n' "${*: -1}" ;;
  exec)
    case "$2" in postgres|postgres-ai|mongodb) ;; *) exit 125 ;; esac
    if [[ $2 == mongodb ]]; then seq 1 4000 | gzip; else seq 1 4000; fi
    if [[ ${BACKUP_TEST_MODE:-} == "$2" ]]; then exit 7; fi
    ;;
  *) exit 99 ;;
esac
MOCK
chmod +x "$TEST_ROOT/bin/date" "$TEST_ROOT/bin/docker"

for mode in postgres postgres-ai mongodb missing; do
  export BACKUP_TEST_MODE="$mode"
  if bash "$SCRIPT" > "$TEST_ROOT/run.log" 2>&1; then
    echo "FAIL: $mode failure was reported as success" >&2
    exit 1
  fi
  if compgen -G "$HOME/*.tar" > /dev/null; then
    echo "FAIL: archive published after $mode failure" >&2
    exit 1
  fi
done

unset BACKUP_TEST_MODE
# Same timestamp, with the caller's usual permissive umask.
umask 022
bash "$SCRIPT" > "$TEST_ROOT/run.log" 2>&1
bash "$SCRIPT" >> "$TEST_ROOT/run.log" 2>&1
archives=("$HOME"/*.tar)
[[ ${#archives[@]} == 2 ]] || { echo 'FAIL: backups overwrote each other' >&2; exit 1; }
for archive in "${archives[@]}"; do
  sha256sum -c "$archive.sha256"
  [[ $(tar -tf "$archive" | wc -l) == 4 ]] || { echo 'FAIL: missing dump files' >&2; exit 1; }
  for entry in $(tar -tf "$archive"); do
    case "$entry" in
      */) ;;
      *) tar -xOf "$archive" "$entry" | gzip -t ;;
    esac
  done
  if [[ $(uname -s) == Linux ]]; then
    [[ $(stat -c '%a' "$archive") == 600 ]]
    [[ $(stat -c '%a' "$archive.sha256") == 600 ]]
    [[ $(tar -tvf "$archive" | head -n1) == drwx------* ]]
    if tar -tvf "$archive" | tail -n +2 | grep -v '^-rw-------'; then
      echo 'FAIL: dump permissions are not private' >&2
      exit 1
    fi
  else
    echo 'NOTE: Unix permission assertions require Linux; skipped on this host.'
  fi
done
echo 'PASS: dump failures, missing containers, unique archives, contents and checksums.'
