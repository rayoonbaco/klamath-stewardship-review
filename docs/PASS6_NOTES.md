# Pass 6 Notes - Presentation-Ready Map + One-Screen Executive Layout

## Goal

Make the dashboard visually tighter, more credible, and easier to send as an outreach proof.

## Fixes

1. Reduced wasted vertical space.
2. Rebalanced the dashboard into a map-first left panel and compact verdict right panel.
3. Moved detail into the evidence drawer.
4. Added Leaflet stabilization calls:
   - `invalidateSize(true)` after map ready
   - repeated delayed stabilization
   - `fitBounds()` to the Iron Gate review area
   - resize handler
5. Layer buttons now switch both base layer and overlays:
   - Imagery
   - Hydrology
   - Terrain / 3DEP
   - NDVI
   - NAIP
   - Annotations
6. Added a visible reset-map control.
7. Added a map diagnostic note: demo geometries are placeholders until official geometries replace them.

## What this version proves

- Executive dashboard discipline
- Geospatial layer discipline
- Functional layer-mode switching
- Confidence-gated review logic
- Human-review control
- Render-ready deployment structure

## Remaining limitations

- Review polygons are demonstration geometry.
- The map uses public basemaps, not date-specific Klamath imagery exports.
- LiDAR / 3DEP and NDVI lanes are structured as replacement-ready source lanes, not live analytical products.
- Real production use would require official geometries, date-specific imagery, and expert validation.
