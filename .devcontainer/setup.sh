#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
python3 scripts/validate-data.py
bash scripts/check-environment.sh
printf '\nReady. Open README.md for your next steps.\n'
printf 'No assignment tables or rows have been created for you.\n'
