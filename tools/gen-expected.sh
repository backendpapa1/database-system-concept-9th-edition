#!/usr/bin/env bash
# Regenerate a lab's expected/ files from solutions/<lab>/.
# Usage: tools/gen-expected.sh chapter3/lab02-single-table
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/.." && pwd)"
# shellcheck source=lib.sh
source "$here/lib.sh"

lab="${1:-}"
[[ -n "$lab" ]] || { echo "usage: $0 <lab-directory>" >&2; exit 2; }
lab="$(cd "$lab" && pwd)"
load_conf "$lab"
lab_key="$(basename "$lab" | grep -oE '^lab[0-9]+')"
sol="$root/solutions/$lab_key"
[[ -d "$sol" ]] || { echo "no solutions at $sol" >&2; exit 2; }

err="$(mktemp)"
trap 'rm -f "$err"' EXIT

generate_queries() {
  local from="$1" to="$2" f n
  mkdir -p "$to"
  for f in "$from"/*.sql; do
    [[ -e "$f" ]] || continue
    n="$(basename "$f" .sql)"
    if ! run_one_query "$f" "$to/$n.out" "$err"; then
      echo "query $n failed:" >&2
      cat "$err" >&2
      return 1
    fi
    echo "  wrote $to/$n.out"
  done
}

case "$MODE" in
  query)
    reset_schema
    load_dataset "$lab"
    generate_queries "$sol" "$lab/expected"
    ;;
  ddl)
    reset_schema
    for f in "$sol"/*.sql; do
      [[ -e "$f" ]] || continue
      psql_lab -f "$f" >/dev/null
    done
    psql_lab -f "$lab/data/seed.sql" >/dev/null
    mkdir -p "$lab/expected"
    psql_lab -t -A -F "$TAB" -f "$lab/check/verify.sql" >"$lab/expected/verify.out"
    echo "  wrote $lab/expected/verify.out"
    ;;
  hybrid)
    reset_schema
    load_dataset "$lab"
    generate_queries "$sol" "$lab/expected/query"

    reset_schema
    load_dataset "$lab"
    for f in "$sol"/modify/*.sql; do
      [[ -e "$f" ]] || continue
      psql_lab -f "$f" >/dev/null
    done
    psql_lab -t -A -F "$TAB" -f "$lab/check/verify.sql" >"$lab/expected/verify.out"
    echo "  wrote $lab/expected/verify.out"
    ;;
  *)
    echo "unknown MODE: $MODE" >&2
    exit 2
    ;;
esac
