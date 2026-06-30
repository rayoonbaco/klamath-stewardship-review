# Pass 17 Expert Layer Team

## Mission
Replace vague layer claims with a technical geospatial layer engine: what data is needed, what math is used, what confidence it supports, and what the system must not claim.

## Research / specification team

### 1. Remote Sensing Lead
- Defines Landsat/NAIP imagery lanes.
- Uses RGB/NIR/SWIR-derived indices only when date, QA, and season are suitable.
- Core outputs: before RGB, after RGB, NDVI, NDWI/MNDWI, water-mask delta.

### 2. Terrain / 3DEP Lead
- Defines DEM, LiDAR, slope, hillshade, and local-relief outputs.
- Keeps terrain output as prioritization context, not safety/erosion proof.
- Core outputs: hillshade, slope degrees, local relief, bank/exposed-bed review zones.

### 3. Hydrography Lead
- Defines NHD/3DHP/official restoration geometry lane.
- Separates visible channel context from official channel reoccupation claims.
- Core outputs: flowline overlay, channel buffer, channel-alignment score.

### 4. Vegetation Index Lead
- Defines NDVI/EVI-style vegetation support rules.
- Keeps vegetation recovery low/medium until time-series and monitoring support it.
- Core outputs: NDVI surface, NDVI delta, vegetation confidence gate.

### 5. Confidence / Controls Lead
- Converts source strength, signal visibility, date quality, and expert-required topics into verdicts.
- Prevents false certainty.
- Core outputs: supported, partially supported, needs evidence, expert-source required.

## Implementation team

### 1. Data Pipeline Builder
Builds scripts to accept exported rasters/GeoJSON and produce review-ready PNG/GeoJSON artifacts.

### 2. Dashboard Integrator
Connects computed outputs to lens views without pretending unsupported layers are live.

### 3. QA / Smoke Test Lead
Checks each lens has unique image surface, evidence logic, source lane, control gate, and human action.

### 4. Outreach Product Lead
Keeps the dashboard clear enough to be understood in 90 seconds.

## Pass 17 rule
No layer is allowed on the screen unless it answers one of these:
1. What changed?
2. How confident are we?
3. What source supports it?
4. What is the human next action?
5. What must not be claimed yet?
