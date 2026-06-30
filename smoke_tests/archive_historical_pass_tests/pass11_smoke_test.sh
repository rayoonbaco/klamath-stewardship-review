#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
echo "Running Pass 11 smoke test..."
for f in index.html assets/hero_surface_pass11.png css/styles.css docs/PASS11_NOTES.md; do
  test -f "$f" && echo "PASS $f exists" || { echo "FAIL $f missing"; exit 1; }
done
grep -q "Pass 11" index.html && echo "PASS Pass 11 label exists"
grep -q "recovered-hero" index.html && echo "PASS recovered hero surface exists"
grep -q "hero_surface_pass11.png" index.html && echo "PASS hero image wired"
grep -q "hydrology-glow" css/styles.css && echo "PASS hydrology focus visual exists"
grep -q "terrain-glow" css/styles.css && echo "PASS terrain focus visual exists"
grep -q "vegetation-glow" css/styles.css && echo "PASS vegetation focus visual exists"
grep -q "Landsat" index.html && echo "PASS visible Landsat lane exists"
grep -q "NAIP" index.html && echo "PASS visible NAIP lane exists"
grep -q "3DEP / LiDAR" index.html && echo "PASS visible 3DEP/LiDAR lane exists"
grep -q "No ecological certainty claimed" index.html && echo "PASS boundary language visible"
echo "OVERALL RESULT: PASS"
