#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check_file(){ if [ -f "$1" ]; then echo "PASS file: $1"; else echo "FAIL missing: $1"; fail=1; fi; }
check_text(){ if grep -qi "$2" "$1"; then echo "PASS text: $2 in $1"; else echo "FAIL text: $2 not found in $1"; fail=1; fi; }
check_file index.html
check_file css/styles.css
check_file js/app.js
check_file data/geospatial_layers.json
check_file data/layer_readiness.json
check_file data/pass_meta.json
check_file package.json
check_file server.js
check_file render.yaml
check_text index.html "Launch-ready layer slots"
check_text index.html "Landsat"
check_text index.html "NAIP"
check_text index.html "LiDAR / 3DEP"
check_text index.html "NDVI"
check_text index.html "Hydrology"
check_text index.html "Demo only"
check_text js/app.js "replacement"
check_text data/geospatial_layers.json "overclaim_boundary"
check_text data/layer_readiness.json "Replacement"
check_text package.json "start"
check_text server.js "process.env.PORT"
if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
