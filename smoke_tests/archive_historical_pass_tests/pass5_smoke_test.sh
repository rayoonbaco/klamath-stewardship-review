#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check(){
  if eval "$2"; then echo "PASS - $1"; else echo "FAIL - $1"; fail=1; fi
}
check "index exists" "test -f index.html"
check "Leaflet CSS included" "grep -q 'leaflet.css' index.html"
check "Leaflet JS included" "grep -q 'leaflet.js' index.html"
check "live map container exists" "grep -q 'id=\"liveMap\"' index.html"
check "USGS Topo layer exists" "grep -q 'USGSTopo' js/app.js"
check "USGS Imagery layer exists" "grep -q 'USGSImageryOnly' js/app.js"
check "Esri imagery layer exists" "grep -q 'World_Imagery' js/app.js"
check "former reservoir overlay exists" "grep -q 'formerReservoir' js/app.js"
check "hydrology/channel overlay exists" "grep -q 'channelLine' js/app.js"
check "NDVI boundary exists" "grep -q 'NDVI' index.html && grep -q 'No vegetation recovery claim' js/app.js"
check "Render server exists" "test -f server.js && grep -q 'process.env.PORT' server.js"
check "package exists" "test -f package.json"
check "render yaml exists" "test -f render.yaml"
check "outreach note exists" "test -f docs/OUTREACH_NOTE.md"
check "boundary language visible" "grep -q 'No ecological certainty claimed' index.html"
if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; fi
exit "$fail"
