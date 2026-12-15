#!/usr/bin/env bash
set -euo pipefail
script="$1"; shift
python3 -c '
import runpy, sys
sys.tracebacklimit = 0
script = sys.argv[1]
sys.argv = sys.argv[1:]
runpy.run_path(script, run_name="__main__")
' "$script" "$@"
