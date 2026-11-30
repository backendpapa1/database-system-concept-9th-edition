#!/usr/bin/env bash
# Shared helpers for the DSC lab runner. Sourced by tools/check.sh.
set -euo pipefail

DB_NAME="${DB_NAME:-dsc}"
TAB=$'\t'

psql_base() {
  psql -X -q -v ON_ERROR_STOP=1 -d "$DB_NAME" -P pager=off "$@"
}

# Run psql with search_path pinned to the lab schema.
psql_lab() {
  PGOPTIONS="-c search_path=$SCHEMA -c datestyle=ISO" psql_base "$@"
}

load_conf() {
  local dir="$1"
  # shellcheck disable=SC1091
  source "$dir/lab.conf"
  : "${SCHEMA:?lab.conf must set SCHEMA}"
  : "${MODE:?lab.conf must set MODE}"
}

reset_schema() {
  PGOPTIONS="-c client_min_messages=warning" \
    psql_base -c "DROP SCHEMA IF EXISTS \"$SCHEMA\" CASCADE; CREATE SCHEMA \"$SCHEMA\";" >/dev/null
}

load_dataset() {
  local dir="$1"
  if [[ -f "$dir/dataset/schema.sql" ]]; then
    psql_lab -f "$dir/dataset/schema.sql" >/dev/null
  fi
  if [[ -f "$dir/dataset/seed.sql" ]]; then
    psql_lab -f "$dir/dataset/seed.sql" >/dev/null
  fi
}

# Print expected/actual side by side as a table. Inputs are tab-separated files.
# A * marks a row that differs.
show_diff_table() {
  local expected="$1" actual="$2"
  local -a exp=() act=()
  mapfile -t exp < "$expected" 2>/dev/null || true
  mapfile -t act < "$actual" 2>/dev/null || true

  local n=${#exp[@]}
  if (( ${#act[@]} > n )); then n=${#act[@]}; fi
  if (( n == 0 )); then
    printf '     (no rows)\n'
    return
  fi

  local w1=8 w2=6 i a b
  for ((i = 0; i < n; i++)); do
    a="${exp[i]:-}"
    b="${act[i]:-}"
    a="${a//$'\t'/ | }"
    b="${b//$'\t'/ | }"
    if (( ${#a} > w1 )); then w1=${#a}; fi
    if (( ${#b} > w2 )); then w2=${#b}; fi
  done

  printf '     %-*s | %s\n' "$w1" "expected" "actual"
  printf '     %s-+-%s\n' \
    "$(printf '%*s' "$w1" '' | tr ' ' '-')" \
    "$(printf '%*s' "$w2" '' | tr ' ' '-')"

  local marker
  for ((i = 0; i < n; i++)); do
    a="${exp[i]:-}"
    b="${act[i]:-}"
    a="${a//$'\t'/ | }"
    b="${b//$'\t'/ | }"
    if [[ "${exp[i]:-}" == "${act[i]:-}" ]]; then
      marker=" "
    else
      marker="*"
    fi
    if (( i < ${#exp[@]} && i < ${#act[@]} )); then
      printf '   %s %-*s | %s\n' "$marker" "$w1" "$a" "$b"
    elif (( i < ${#exp[@]} )); then
      printf '   %s %-*s | %s\n' "$marker" "$w1" "$a" "(missing)"
    else
      printf '   %s %-*s | %s\n' "$marker" "$w1" "(missing)" "$b"
    fi
  done
}

# Run a single query file in a transaction that is always rolled back.
run_one_query() {
  local task="$1" out="$2" err="$3" content
  content="$(cat "$task")"
  if [[ "$content" != *";" ]]; then
    content+=$'\n;'
  fi
  {
    printf 'BEGIN;\n'
    printf '%s\n' "$content"
    printf 'ROLLBACK;\n'
  } | PGOPTIONS="-c search_path=$SCHEMA -c datestyle=ISO" psql -X -q -v ON_ERROR_STOP=1 -d "$DB_NAME" \
        -P pager=off -t -A -F "$TAB" >"$out" 2>"$err"
}

# Compare every tasks/NN.sql against expected/NN.out. Returns 1 on any failure.
# Optional third argument: run only that task number (e.g. "08").
run_query_dir() {
  local tasks="$1" expected="$2" only="${3:-}"
  local failed=0 task out err n
  for task in "$tasks"/*.sql; do
    [[ -e "$task" ]] || continue
    n="$(basename "$task" .sql)"
    if [[ -n "$only" && "$n" != "$only" ]]; then
      continue
    fi
    # No line that is anything other than blank or a -- comment: not attempted.
    if ! grep -qEv '^[[:space:]]*(--.*)?$' "$task"; then
      printf 'SKIP %s (not attempted)\n' "$n"
      SKIPPED=$(( ${SKIPPED:-0} + 1 ))
      continue
    fi
    out="$(mktemp)"
    err="$(mktemp)"
    if ! run_one_query "$task" "$out" "$err"; then
      printf 'FAIL %s (SQL error)\n' "$n"
      sed 's/^/     /' "$err"
      failed=1
    elif cmp -s "$expected/$n.out" "$out"; then
      printf 'PASS %s\n' "$n"
    else
      printf 'FAIL %s\n' "$n"
      show_diff_table "$expected/$n.out" "$out"
      failed=1
    fi
    rm -f "$out" "$err"
  done
  return "$failed"
}

# Run all task files in one session, in filename order (for DML labs).
run_script_dir() {
  local tasks="$1"
  local combined task
  combined="$(mktemp)"
  for task in "$tasks"/*.sql; do
    [[ -e "$task" ]] || continue
    cat "$task" >>"$combined"
    printf '\n' >>"$combined"
  done
  if ! psql_lab -f "$combined" >/dev/null; then
    rm -f "$combined"
    printf 'FAIL modification script (SQL error)\n'
    return 1
  fi
  rm -f "$combined"
  return 0
}

# Run check/verify.sql (which rolls itself back) and diff against expected/verify.out.
run_verify() {
  local dir="$1"
  local out err
  out="$(mktemp)"
  err="$(mktemp)"
  if ! psql_lab -t -A -F "$TAB" -f "$dir/check/verify.sql" >"$out" 2>"$err"; then
    printf 'FAIL verify (SQL error)\n'
    if [[ -s "$out" ]]; then
      printf '     checks completed before the error:\n'
      sed 's/^/     /' "$out"
    fi
    sed 's/^/     /' "$err"
    rm -f "$out" "$err"
    return 1
  fi
  if cmp -s "$dir/expected/verify.out" "$out"; then
    printf 'PASS verify\n'
    rm -f "$out" "$err"
    return 0
  fi
  printf 'FAIL verify\n'
  show_diff_table "$dir/expected/verify.out" "$out"
  rm -f "$out" "$err"
  return 1
}
