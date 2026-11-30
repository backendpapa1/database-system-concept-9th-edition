#!/usr/bin/env bash
# Reset one lab schema to its starting state.
# Usage: ./setup/reset.sh chapter3/lab03-joins
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB_NAME="${DB_NAME:-dsc}"

lab="${1:-}"
if [[ -z "$lab" ]]; then
  echo "usage: $0 <lab-directory>" >&2
  exit 2
fi
if [[ -d "$root/$lab" ]]; then
  lab="$(cd "$root/$lab" && pwd)"
elif [[ -d "$lab" ]]; then
  lab="$(cd "$lab" && pwd)"
else
  echo "no such lab: $1" >&2
  exit 2
fi
conf="$lab/lab.conf"
[[ -f "$conf" ]] || { echo "no lab.conf in $lab" >&2; exit 2; }

# shellcheck disable=SC1090
source "$conf"
PGOPTIONS="-c client_min_messages=warning" \
  psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 \
    -c "DROP SCHEMA IF EXISTS \"$SCHEMA\" CASCADE; CREATE SCHEMA \"$SCHEMA\";" >/dev/null

if [[ -f "$lab/dataset/schema.sql" ]]; then
  PGOPTIONS="-c search_path=$SCHEMA" psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 \
    -f "$lab/dataset/schema.sql" >/dev/null
fi
if [[ -f "$lab/dataset/seed.sql" ]]; then
  PGOPTIONS="-c search_path=$SCHEMA" psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 \
    -f "$lab/dataset/seed.sql" >/dev/null
fi

echo "reset $SCHEMA"
