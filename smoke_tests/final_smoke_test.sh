#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
check_file(){ [[ -f "$1" ]] && echo "PASS $1 exists" || { echo "FAIL missing $1"; fail=1; }; }
check_contains(){ grep -qi "$2" "$1" && echo "PASS $3" || { echo "FAIL $3"; fail=1; }; }
check_not_contains(){ if grep -qi "$2" "$1"; then echo "FAIL $3"; fail=1; else echo "PASS $3"; fi; }

echo "Running FINAL Pass 18 smoke test..."
check_file index.html
check_file case-study.html
check_file docs/OUTREACH_NOTE.md
check_file docs/PASS18_NOTES.md
check_file docs/PASS18B_NOTES.md
check_file data/layer_math_specs.json
check_file data/computed_layer_manifest.json
check_file scripts/layer_pipeline_plan.py
check_file docs/EXPERT_LAYER_TEAM.md
check_file docs/REAL_LAYER_INTEGRATION_PLAN.md
for f in hero_outcome.png hero_imagery.png hero_hydrology.png hero_terrain.png hero_ndvi.png hero_annotations.png; do check_file "assets/$f"; done
check_contains index.html "Pass 18" "Pass 18 label visible"
check_contains index.html "Review surface" "review surface label visible"
check_contains index.html "Real Landsat" "real export path language visible"
check_not_contains index.html "not live map controls" "old map-control apology removed"
check_not_contains index.html "Layer-engine composite" "old layer-engine tag removed"
check_contains index.html "No ecological certainty claimed" "boundary language visible"
check_contains data/layer_math_specs.json "NDVI" "NDVI math spec visible"
check_contains data/layer_math_specs.json "hillshade" "hillshade terrain math visible"
check_contains data/layer_math_specs.json "channel_alignment" "hydrography alignment math visible"
python scripts/layer_pipeline_plan.py >/dev/null
echo "PASS Python layer pipeline validates"
if [[ "$fail" -eq 0 ]]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
