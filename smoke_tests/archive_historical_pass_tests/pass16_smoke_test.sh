#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
fail=0
check_file(){ if [ -f "$1" ]; then echo "PASS $1 exists"; else echo "FAIL $1 missing"; fail=1; fi; }
check_text(){ if grep -q "$2" "$1"; then echo "PASS $3"; else echo "FAIL $3"; fail=1; fi; }

echo "Running Pass 16 smoke test..."
check_file index.html
check_file js/app.js
check_file css/styles.css
check_file assets/hero_outcome.png
check_file assets/hero_imagery.png
check_file assets/hero_hydrology.png
check_file assets/hero_terrain.png
check_file assets/hero_ndvi.png
check_file assets/hero_annotations.png
check_file case-study.html
check_file docs/PASS16_NOTES.md
check_text index.html "Pass 16" "Pass 16 label visible"
check_text index.html "heroSurfaceImage" "mode-specific hero image element wired"
check_text js/app.js "const heroImages" "hero image map exists"
check_text js/app.js "hero.src = heroImages" "button click swaps hero source"
check_text index.html "Mode-specific composite" "truth tag visible"
check_text index.html "lens buttons swap mode-specific" "interaction truth updated"
check_text css/styles.css "Pass 16" "Pass 16 CSS exists"
check_text index.html "Open one-evening case study" "case study link exists"
check_text index.html "No ecological certainty claimed" "boundary language remains visible"
if [ "$fail" -eq 0 ]; then echo "OVERALL RESULT: PASS"; else echo "OVERALL RESULT: FAIL"; exit 1; fi
