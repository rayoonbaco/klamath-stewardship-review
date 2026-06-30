# Pass 16 — Real Interaction Truth + Mode-Specific Hero Surfaces

## Purpose
Pass 16 resolves the main interaction problem from Pass 15A: the layer buttons looked like they should change real map layers, but they were mostly changing text and a focus box over one static hero image.

## Fix
The dashboard now uses mode-specific controlled hero surfaces:

- `assets/hero_outcome.png`
- `assets/hero_imagery.png`
- `assets/hero_hydrology.png`
- `assets/hero_terrain.png`
- `assets/hero_ndvi.png`
- `assets/hero_annotations.png`

Each lens button now swaps the hero surface image and updates:

- visual surface
- caption
- active intelligence sentence
- active lens output
- verdict highlight
- source-lane emphasis

## Truth boundary
The dashboard clearly states that these are controlled review composites, not live map controls. The evidence packet defines where real Landsat, NAIP, 3DEP/LiDAR, NDVI, and hydrology exports plug in.

## Why this is better
The interaction now keeps the promise made by the UI: each click shows a different analytic view of the same stewardship review problem.

## Still bounded
This pass does not claim live geospatial ingestion. It demonstrates the review workflow and mode-specific analytical lenses in a deployable static proof-of-work dashboard.
