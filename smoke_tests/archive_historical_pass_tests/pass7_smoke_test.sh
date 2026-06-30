#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check_file(){ if [ -f "$1" ]; then echo "PASS $1 exists"; else echo "FAIL $1 missing"; fail=1; fi; }
check_text(){ file="$1"; text="$2"; label="$3"; if grep -q "$text" "$file"; then echo "PASS $label"; else echo "FAIL $label"; fail=1; fi; }

echo "Running Pass 7 smoke test..."
check_file index.html
check_file css/styles.css
check_file js/app.js
check_file docs/PASS7_NOTES.md
check_file package.json
check_file server.js
check_file render.yaml
check_text index.html "Evidence & guardrails" "details button exists"
check_text index.html "Before / After Review Surface" "controlled before after surface exists"
check_text index.html "Claim under review" "claim panel exists"
check_text index.html "Former reservoir footprint" "supported verdict exists"
check_text index.html "River channel review" "partial verdict exists"
check_text index.html "Early vegetation signal" "needs-evidence verdict exists"
check_text index.html "Next human action" "human action exists"
check_text index.html "Source intake" "orchestration mini row exists"
check_text index.html "dialog" "hidden details dialog exists"
check_text css/styles.css "review-graphic" "controlled graphic css exists"
check_text css/styles.css "body\[data-mode=\"hydrology\"\]" "hydrology visual focus exists"
check_text css/styles.css "body\[data-mode=\"terrain\"\]" "terrain visual focus exists"
check_text css/styles.css "body\[data-mode=\"ndvi\"\]" "NDVI visual focus exists"
check_text js/app.js "modeContent" "mode content exists"
check_text js/app.js "showModal" "details modal opens"

if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; exit 0; else echo "OVERALL RESULT: FAIL"; exit 1; fi
