#!/usr/bin/env bash
set -euo pipefail
lab="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "$lab/../../tools/check.sh" "$lab" "$@"
