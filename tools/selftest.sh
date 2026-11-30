#!/usr/bin/env bash
# Run the checker against every lab's reference solutions.
# This proves the expected/ files and the harness agree.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/.." && pwd)"
pass=0
fail=0

for lab in "$root"/chapter3/lab*; do
  [[ -d "$lab" ]] || continue
  key="$(basename "$lab" | grep -oE '^lab[0-9]+')"
  sol="$root/solutions/$key"
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT

  cp "$lab/lab.conf" "$tmp/lab.conf"
  [[ -d "$lab/dataset" ]] && ln -s "$lab/dataset" "$tmp/dataset"
  ln -s "$lab/expected" "$tmp/expected"
  [[ -d "$lab/data" ]] && ln -s "$lab/data" "$tmp/data"
  [[ -d "$lab/check" ]] && ln -s "$lab/check" "$tmp/check"

  mode="$(grep -E '^MODE=' "$lab/lab.conf" | cut -d= -f2)"
  case "$mode" in
    query)
      ln -s "$sol" "$tmp/tasks"
      ;;
    ddl)
      ln -s "$sol" "$tmp/tasks"
      ;;
    hybrid)
      mkdir -p "$tmp/tasks"
      ln -s "$sol" "$tmp/tasks/query"
      ln -s "$sol/modify" "$tmp/tasks/modify"
      ;;
  esac

  echo "===== $(basename "$lab") ====="
  if "$root/tools/check.sh" "$tmp"; then
    pass=$((pass + 1))
  else
    fail=$((fail + 1))
  fi
  echo
  rm -rf "$tmp"
  trap - EXIT
done

# The ddl lab's checker leaves its schema populated. Restore the starting state.
"$root/setup/install.sh" >/dev/null

echo "labs passed: $pass, failed: $fail"
[[ "$fail" -eq 0 ]]
