# Pass 5 Hotfix Notes - Functional Layer Toggle Test

## Finding
The original Pass 5 smoke test verified that layer code existed, but it did not verify that the top dashboard layer buttons changed the live map. Manual review showed the top buttons updated the intelligence text only. Actual basemap/overlay switching was available through the Leaflet control, but not through the prominent dashboard buttons.

## Fix
The top layer buttons now change both:

1. the layer intelligence/status card, and
2. the visible Leaflet map mode.

## Functional modes
- Imagery: Esri imagery + all review overlays.
- Hydrology: USGS Topo + AOI + channel line + pins.
- Terrain / 3DEP: USGS Topo + AOI + sediment/bank zone + pins.
- NDVI: Esri imagery + AOI + vegetation signal zone + pins.
- NAIP: USGS Imagery + AOI + channel line + pins.
- Annotations: Esri imagery + all review zones + pins.

## Boundary
These remain demonstration layers. They are review modes, not scientific conclusions.
