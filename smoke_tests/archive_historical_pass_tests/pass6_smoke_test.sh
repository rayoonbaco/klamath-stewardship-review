#!/usr/bin/env bash
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
INDEX="$ROOT/index.html"
APP="$ROOT/js/app.js"
CSS="$ROOT/css/styles.css"
README="$ROOT/README.md"
NOTES="$ROOT/docs/PASS6_NOTES.md"
fail=0
check_file(){ if [ -f "$1" ]; then echo "PASS file exists: $1"; else echo "FAIL missing file: $1"; fail=1; fi; }
check_text(){ file="$1"; text="$2"; label="$3"; if grep -q "$text" "$file"; then echo "PASS $label"; else echo "FAIL $label"; fail=1; fi; }
check_file "$INDEX"
check_file "$APP"
check_file "$CSS"
check_file "$README"
check_file "$NOTES"
check_text "$INDEX" "executive-grid" "one-screen executive grid exists"
check_text "$INDEX" "Geospatial Review Surface" "map panel exists"
check_text "$INDEX" "Claim under review" "claim card exists"
check_text "$INDEX" "orchestration-row" "orchestration row exists"
check_text "$APP" "fitBounds" "map fit bounds logic exists"
check_text "$APP" "invalidateSize" "leaflet stabilization exists"
check_text "$APP" "setLayerMode" "layer mode switching exists"
check_text "$APP" "hydrology" "hydrology mode exists"
check_text "$APP" "terrain" "terrain / 3DEP mode exists"
check_text "$APP" "ndvi" "NDVI mode exists"
check_text "$APP" "naip" "NAIP mode exists"
check_text "$CSS" "map-wrap" "compressed map shell CSS exists"
check_text "$CSS" "executive-grid" "presentation grid CSS exists"
check_text "$INDEX" "No ecological certainty claimed" "boundary language visible"
if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
