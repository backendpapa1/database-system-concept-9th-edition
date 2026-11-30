#!/usr/bin/env bash
# Open an interactive psql session with search_path set to the lab schema.
# Usage: tools/psql-lab.sh chapter3/lab03-joins
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib.sh
source "$here/lib.sh"

lab="${1:-}"
if [[ -z "$lab" ]]; then
  echo "usage: $0 <lab-directory>" >&2
  exit 2
fi
lab="$(cd "$lab" && pwd)"
load_conf "$lab"

echo "database: $DB_NAME    schema: $SCHEMA"
echo "Try:  \\dt   to list tables;   \\d tablename   to describe one."
echo
PGOPTIONS="-c search_path=$SCHEMA" psql -X -d "$DB_NAME"
