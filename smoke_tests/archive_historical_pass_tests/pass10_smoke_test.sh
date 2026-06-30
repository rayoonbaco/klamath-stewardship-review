#!/usr/bin/env bash
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
fail=0
check_file(){ if [ -f "$1" ]; then echo "PASS $1 exists"; else echo "FAIL $1 missing"; fail=1; fi; }
check_text(){ local file="$1"; local text="$2"; local label="$3"; if grep -q "$text" "$file"; then echo "PASS $label"; else echo "FAIL $label"; fail=1; fi; }

echo "Running Pass 10 smoke test..."
check_file index.html
check_file css/styles.css
check_file js/app.js
check_file README.md
check_file docs/PASS10_NOTES.md
check_file package.json
check_file server.js
check_file render.yaml
check_text index.html "Pass 10" "pass label visible"
check_text index.html "Reservoir-era condition" "clean before label"
check_text index.html "Post-removal review condition" "clean after label"
check_text index.html "source-lanes visible-rail" "visible source lanes rail exists"
check_text index.html "Landsat" "Landsat lane visible"
check_text index.html "NAIP" "NAIP lane visible"
check_text index.html "3DEP / LiDAR" "3DEP/LiDAR lane visible"
check_text index.html "NDVI" "NDVI lane visible"
check_text index.html "Hydrology" "Hydrology lane visible"
check_text index.html "Evidence & guardrails" "evidence guardrails available"
check_text index.html "No ecological certainty claimed" "boundary chip visible"
if grep -q "tool-stack" css/styles.css; then echo "FAIL legacy fake map controls still present"; fail=1; else echo "PASS legacy fake map controls removed"; fi
check_text css/styles.css "visible-rail" "visible rail CSS exists"
check_text js/app.js "modeContent" "layer focus logic exists"

if [ "$fail" -eq 0 ]; then
  echo "OVERALL RESULT: PASS"
else
  echo "OVERALL RESULT: FAIL"
  exit 1
fi
