#!/usr/bin/env bash
# Create the dsc database and load every lab dataset.
# Safe to re-run: each lab schema is dropped and rebuilt.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB_NAME="${DB_NAME:-dsc}"

if ! command -v psql >/dev/null 2>&1; then
  echo "psql not found. Install PostgreSQL first." >&2
  exit 1
fi

if ! psql -lqt -A -t 2>/dev/null | cut -d'|' -f1 | grep -qx "$DB_NAME"; then
  createdb "$DB_NAME"
  echo "created database $DB_NAME"
fi

psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 -c "SELECT 1" >/dev/null

for conf in "$root"/chapter*/lab*/lab.conf; do
  [[ -e "$conf" ]] || continue
  dir="$(dirname "$conf")"
  # shellcheck disable=SC1090
  source "$conf"

  PGOPTIONS="-c client_min_messages=warning" \
    psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 \
      -c "DROP SCHEMA IF EXISTS \"$SCHEMA\" CASCADE; CREATE SCHEMA \"$SCHEMA\";" >/dev/null

  if [[ -f "$dir/dataset/schema.sql" ]]; then
    PGOPTIONS="-c search_path=$SCHEMA" psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 \
      -f "$dir/dataset/schema.sql" >/dev/null
  fi
  if [[ -f "$dir/dataset/seed.sql" ]]; then
    PGOPTIONS="-c search_path=$SCHEMA" psql -X -q -d "$DB_NAME" -v ON_ERROR_STOP=1 \
      -f "$dir/dataset/seed.sql" >/dev/null
  fi

  if [[ -f "$dir/dataset/schema.sql" ]]; then
    echo "loaded    $SCHEMA"
  else
    echo "prepared  $SCHEMA (you create the tables in lab 01)"
  fi
done

echo
echo "Done. Open a lab with:"
echo "  ./tools/psql-lab.sh chapter3/lab02-single-table"
