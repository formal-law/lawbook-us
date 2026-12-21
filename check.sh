#!/usr/bin/env bash
# Both readers build offline from the checked transcription.
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in
  ""|--reader) ;;
  *) echo "usage: bash check.sh [--reader]" >&2; exit 2 ;;
esac
framework=$(cd constitution && python3 -B -c 'from provisions import FRAMEWORK; print(FRAMEWORK)')
(cd "$framework" && lake build law)
python3 -B constitution/edition.py
python3 -B checks/check.py
python3 -B checks/challenges.py
if [[ "${1:-}" == --reader ]]; then
  python3 -B reader/build.py
  node reader/check.cjs
  python3 -B checks/view.py
  node checks/browser.cjs
fi
