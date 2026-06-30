# Real Layer Integration Plan

## What is real in Pass 17
- Mode-specific hero surfaces now share a realistic imagery base.
- The lens buttons swap distinct surfaces instead of blank or abstract placeholders.
- The technical layer engine is specified in `data/layer_math_specs.json`.
- `scripts/layer_pipeline_plan.py` validates layer definitions and produces a computed-layer manifest.

## What is not real yet
- Landsat/NAIP/3DEP/NDVI/Hydrography data are not downloaded or processed inside the static demo.
- The dashboard remains a controlled proof composite, not a live GIS application.

## Production replacement path

### Landsat
1. Export pre-removal and post-removal Landsat Collection 2 Level-2 scenes.
2. Mask clouds/shadows using QA_PIXEL.
3. Render RGB context.
4. Compute NDWI/MNDWI for water mask support.
5. Compute NDVI only for vegetation-control support.

### NAIP
1. Pull the most relevant high-resolution aerial image for the AOI and date.
2. Use as visual confirmation only.
3. Use NIR/NDVI only where 4-band NAIP exists and dates are comparable.

### 3DEP / LiDAR
1. Pull DEM/LiDAR-derived terrain for AOI.
2. Generate hillshade, slope, and local-relief outputs.
3. Use these to prioritize exposed bank/former-reservoir-bed review zones.
4. Do not make erosion/safety claims.

### Hydrography
1. Pull NHD/3DHP flowline/waterbody layers or official restoration geometry.
2. Create channel overlay and channel buffer.
3. Treat channel reoccupation as partial until official geometry validates it.

### Confidence engine
Use source strength, visual signal, date quality, spatial alignment, and expert-required gates.

`score = 0.30*source_strength + 0.25*visual_signal + 0.20*date_quality + 0.15*spatial_alignment - 0.25*expert_required`

## Final product boundary
The system supports review and prioritization. It does not certify restoration success, habitat quality, legal access, water quality, or ecological recovery.
