#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check(){ if grep -q "$2" "$1"; then echo "PASS $3"; else echo "FAIL $3"; fail=1; fi }
echo "Running Pass 8 smoke test..."
[ -f index.html ] && echo "PASS index.html exists" || { echo "FAIL index.html exists"; fail=1; }
[ -f css/styles.css ] && echo "PASS styles.css exists" || { echo "FAIL styles.css exists"; fail=1; }
[ -f js/app.js ] && echo "PASS app.js exists" || { echo "FAIL app.js exists"; fail=1; }
check index.html "source-lane-rail" "visible source lane rail exists"
check index.html "Landsat" "Landsat lane visible"
check index.html "NAIP" "NAIP lane visible"
check index.html "LiDAR / 3DEP" "LiDAR / 3DEP lane visible"
check index.html "NDVI" "NDVI lane visible"
check index.html "Hydrology" "Hydrology lane visible"
check css/styles.css "source-lane-rail" "source lane rail CSS exists"
check css/styles.css "data-lane" "mode highlighting for lanes exists"
check index.html "Evidence, guardrails & source lanes" "details dialog updated"
check index.html "No ecological" "boundary language visible"
check index.html "Before / After Review Surface" "controlled hero surface exists"
if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
