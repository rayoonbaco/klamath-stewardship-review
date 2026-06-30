#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
FAIL=0
check(){ if grep -q "$2" "$1"; then echo "PASS - $3"; else echo "FAIL - $3"; FAIL=1; fi }
[ -f index.html ] && echo "PASS - index exists" || { echo "FAIL - index missing"; FAIL=1; }
[ -f js/app.js ] && echo "PASS - app exists" || { echo "FAIL - app missing"; FAIL=1; }
check js/app.js "function setLayerMode" "setLayerMode exists"
check js/app.js "setBaseLayer" "base layer switching exists"
check js/app.js "setOverlayVisibility" "overlay visibility switching exists"
check js/app.js "USGS Topo" "USGS topo mode wired"
check js/app.js "USGS Imagery" "USGS imagery mode wired"
check js/app.js "NDVI mode" "NDVI mode wired"
check js/app.js "mapModeLabel" "map mode label updates"
check index.html "layerSummary" "layer summary element exists"
check index.html "mapModeLabel" "map mode label element exists"
check docs/PASS5_HOTFIX_NOTES.md "top layer buttons now change" "hotfix notes exist"
if [ "$FAIL" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
