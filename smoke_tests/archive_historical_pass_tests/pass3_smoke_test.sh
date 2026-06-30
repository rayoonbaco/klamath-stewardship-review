#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check_file(){ [[ -f "$1" ]] && echo "PASS file exists: $1" || { echo "FAIL missing file: $1"; fail=1; }; }
check_text(){ grep -q "$2" "$1" && echo "PASS text found '$2' in $1" || { echo "FAIL missing text '$2' in $1"; fail=1; }; }
check_file index.html
check_file css/styles.css
check_file js/app.js
check_file data/review_points.json
check_file data/evidence_sources.json
check_file data/geospatial_layers.json
check_file docs/PASS3_NOTES.md
check_text index.html "Evidence packet"
check_text index.html "Claim under review"
check_text index.html "Terrain / LiDAR"
check_text index.html "Confidence Gate"
check_text index.html "Demo only"
check_text data/geospatial_layers.json "USGS 3DEP"
check_text data/review_points.json "Needs better imagery gate"
if [[ "$fail" -eq 0 ]]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; fi
exit "$fail"
