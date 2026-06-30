#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check(){ if grep -q "$2" "$1"; then echo "PASS $3"; else echo "FAIL $3"; fail=1; fi }
filecheck(){ if [ -f "$1" ]; then echo "PASS $2"; else echo "FAIL $2"; fail=1; fi }
echo "Running Pass 13 smoke test..."
filecheck index.html "index.html exists"
filecheck css/styles.css "styles.css exists"
filecheck js/app.js "app.js exists"
filecheck assets/hero_surface_pass11.png "hero asset exists"
filecheck docs/PASS13_NOTES.md "Pass 13 notes exist"
check index.html "Pass 13" "Pass 13 label exists"
check index.html "pass13-compressed" "compressed proof row class exists"
check css/styles.css "Pass 13" "Pass 13 CSS block exists"
check css/styles.css "compact-flow" "compact orchestration flow exists"
check css/styles.css "max-height:380px" "viewport compression rule exists"
check css/styles.css "body\[data-mode=\\\"hydrology\\\"\] .verdict.partial" "hydrology verdict highlight exists"
check css/styles.css "body\[data-mode=\\\"ndvi\\\"\] .verdict.weak" "vegetation verdict highlight exists"
check js/app.js "Outcome mode ties" "updated outcome summary exists"
check js/app.js "work queue" "annotation action language exists"
if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
