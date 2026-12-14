#!/usr/bin/env bash
# Executa un script de Python privat. Si falla, només es veu el missatge d'error,
# no les línies de codi (el registre d'aquest repositori és públic).
set -euo pipefail
script="$1"; shift
python3 -c '
import runpy, sys
sys.tracebacklimit = 0
script = sys.argv[1]
sys.argv = sys.argv[1:]
runpy.run_path(script, run_name="__main__")
' "$script" "$@"
