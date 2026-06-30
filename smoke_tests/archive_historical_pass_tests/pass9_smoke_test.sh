#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."
echo "Running Pass 9 smoke test..."
checks=(
  "index.html:Klamath Restoration Change Review"
  "index.html:Review objective"
  "index.html:review-surface"
  "index.html:terrainNoise"
  "index.html:before-water"
  "index.html:after-river-fill"
  "index.html:source-lanes"
  "index.html:Evidence & guardrails"
  "index.html:No ecological"
  "js/app.js:modeContent"
)
for item in "${checks[@]}"; do
  file="${item%%:*}"; needle="${item#*:}"
  if grep -q "$needle" "$file"; then
    echo "PASS $needle"
  else
    echo "FAIL $needle"; exit 1
  fi
done
echo "OVERALL RESULT: PASS"
