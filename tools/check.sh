#!/usr/bin/env bash
# Generic lab checker. Usage: tools/check.sh <lab-directory>
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "$here/lib.sh"

lab="${1:-}"
only="${2:-}"
if [[ -z "$lab" ]]; then
  echo "usage: $0 <lab-directory> [task-number]" >&2
  echo "  e.g. $0 chapter3/lab02-single-table 08" >&2
  exit 2
fi
lab="$(cd "$lab" && pwd)"
load_conf "$lab"

fail=0
SKIPPED=0
case "$MODE" in
  query)
    reset_schema
    load_dataset "$lab"
    run_query_dir "$lab/tasks" "$lab/expected" "$only" || fail=1
    ;;
  ddl)
    if [[ -n "$only" ]]; then
      echo "note: single-task checking is for query labs; checking the whole DDL lab." >&2
    fi
    reset_schema
    for task in "$lab"/tasks/*.sql; do
      [[ -e "$task" ]] || continue
      if ! psql_lab -f "$task" >/dev/null; then
        echo "FAIL $(basename "$task") (DDL error)"
        fail=1
        break
      fi
    done
    if [[ "$fail" -eq 0 ]]; then
      if psql_lab -f "$lab/data/seed.sql" >/dev/null; then
        echo "PASS schema accepts the seed data"
      else
        echo "FAIL seed load (a column, type, or constraint is wrong)"
        fail=1
      fi
    fi
    if [[ "$fail" -eq 0 ]]; then
      run_verify "$lab" || fail=1
    fi
    ;;
  hybrid)
    reset_schema
    load_dataset "$lab"
    run_query_dir "$lab/tasks/query" "$lab/expected/query" "$only" || fail=1

    # If the caller asked for one of the read-only query tasks, that is all
    # they wanted; do not run the data-modification half.
    if [[ -n "$only" && -f "$lab/tasks/query/$only.sql" ]]; then
      :
    else
      reset_schema
      load_dataset "$lab"
      run_script_dir "$lab/tasks/modify" || fail=1
      if [[ "$fail" -eq 0 ]]; then
        run_verify "$lab" || fail=1
      fi
      # Leave the lab in its starting state so it can be re-run.
      reset_schema
      load_dataset "$lab"
    fi
    ;;
  *)
    echo "unknown MODE in lab.conf: $MODE" >&2
    exit 2
    ;;
esac

if [[ "$fail" -eq 0 ]]; then
  echo
  if [[ "$SKIPPED" -gt 0 ]]; then
    echo "All attempted checks passed. $SKIPPED task(s) not attempted."
  else
    echo "All checks passed."
  fi
else
  echo
  echo "Some checks failed."
fi
exit "$fail"
