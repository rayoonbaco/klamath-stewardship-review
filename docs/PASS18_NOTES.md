# Pass 18 Notes — Final Sendability QA + Control Cleanup

## Purpose
Pass 18 makes the package sendable by aligning the UI promise with what the project actually does.

## Fixes
- Replaces apologetic "not live map controls" wording with a positive product framing.
- Changes the hero tag from "Layer-engine composite" to "Review surface".
- Neutralizes baked-in map-control icons in the hero imagery so they do not look clickable.
- Keeps mode-specific hero surfaces from Pass 17.
- Preserves the technical layer engine: NDVI, water index, slope, hillshade, local relief, channel alignment, and confidence scoring.
- Cleans QA so the final smoke test is the primary test.

## Final position
This is a controlled review-surface proof, not a full remote-sensing production pipeline. The artifact demonstrates the workflow now and defines how real Landsat, NAIP, 3DEP/LiDAR, NDVI, and hydrography exports plug in next.

## Sendability rule
Use the dashboard to show product judgment and orchestration. Use the evidence package to show technical seriousness. Do not claim ecological certification.
