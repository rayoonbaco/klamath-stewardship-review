# Pass 17 Notes — Expert Layer Team + Technical Layer Engine

## Why this pass exists
The prior lens states were clearer, but they still felt cosmetic. Pass 17 introduces the expert team model, layer math specifications, and implementation scaffold needed to replace controlled composites with real public data exports.

## Key changes
- Regenerated all six hero surfaces from the same realistic imagery base:
  - outcome
  - imagery
  - hydrology
  - terrain / 3DEP
  - NDVI
  - annotations
- Added `data/layer_math_specs.json`.
- Added `scripts/layer_pipeline_plan.py`.
- Added `data/computed_layer_manifest.json`.
- Added `docs/EXPERT_LAYER_TEAM.md`.
- Added `docs/REAL_LAYER_INTEGRATION_PLAN.md`.
- Updated dashboard language to describe the layer engine honestly.

## What this proves
Ray can move from visual concept to implementation architecture: data lanes, math, confidence roles, control gates, and replacement paths.

## What remains bounded
This is still a controlled static proof. Real source exports must be added before making stronger claims.
