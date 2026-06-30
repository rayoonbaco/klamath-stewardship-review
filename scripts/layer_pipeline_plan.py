"""
Pass 17 implementation scaffold: technical geospatial layer pipeline.
This script is intentionally offline-safe. It documents and validates how real exports
would be converted into review-ready layer products once source rasters/GeoJSONs are supplied.
"""
from __future__ import annotations
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SPEC_PATH = ROOT / "data" / "layer_math_specs.json"
OUT_PATH = ROOT / "data" / "computed_layer_manifest.json"


def validate_specs() -> dict:
    spec = json.loads(SPEC_PATH.read_text(encoding="utf-8"))
    required = {"id", "source_family", "role", "inputs", "math", "confidence_role", "control_gate", "replacement_path"}
    failures = []
    for layer in spec.get("layers", []):
        missing = sorted(required - set(layer.keys()))
        if missing:
            failures.append({"layer": layer.get("id", "unknown"), "missing": missing})
    return {"ok": not failures, "failures": failures, "layer_count": len(spec.get("layers", []))}


def build_manifest() -> dict:
    spec = json.loads(SPEC_PATH.read_text(encoding="utf-8"))
    validation = validate_specs()
    manifest = {
        "pass": "17",
        "status": "implementation scaffold ready",
        "validation": validation,
        "expected_outputs": [
            {"id": "before_rgb", "type": "png", "from": "Landsat/NAIP RGB export", "used_for": "pre-removal context"},
            {"id": "after_rgb", "type": "png", "from": "Landsat/NAIP RGB export", "used_for": "post-removal context"},
            {"id": "water_delta", "type": "png/geojson", "from": "NDWI/MNDWI masks", "used_for": "land/water transition support"},
            {"id": "hillshade_slope", "type": "png", "from": "3DEP DEM", "used_for": "terrain / exposed bank review"},
            {"id": "ndvi_delta", "type": "png", "from": "NDVI before/after", "used_for": "vegetation control gate"},
            {"id": "channel_overlay", "type": "geojson", "from": "NHD/3DHP/official geometry", "used_for": "channel review"}
        ],
        "layers": [
            {"id": layer["id"], "math_keys": list(layer.get("math", {}).keys()), "replacement_path": layer["replacement_path"]}
            for layer in spec.get("layers", [])
        ]
    }
    OUT_PATH.write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    return manifest


if __name__ == "__main__":
    result = build_manifest()
    print(json.dumps(result, indent=2))
