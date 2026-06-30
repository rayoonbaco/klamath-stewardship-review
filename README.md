# Klamath Restoration Change Review

Final QA candidate proof-of-work dashboard for a company-aligned geospatial stewardship review workflow.

## What this is
A bounded proof demonstrating how public geospatial evidence can be organized into:

- source lanes
- mode-specific review surfaces
- confidence verdicts
- human next action
- no-overclaim guardrails

## Core answer
The dashboard answers one question:

> Can public geospatial evidence support a visible land/water transition review after dam removal?

Current proof answer:

- Former reservoir footprint transition: Supported / High
- River channel review zone: Partial / Medium-high
- Early vegetation return: Needs evidence / Low-medium

## How to run locally
Double-click:

`START_SERVER_LOCAL.bat`

The script opens:

`http://localhost:10018/`

If Node.js is not installed, it opens `index.html` directly.

## How to run final QA
Double-click:

`smoke_tests\RUN_FINAL_SMOKE_TEST.bat`

Expected result:

`OVERALL RESULT: PASS`

## Case study
Open:

`case-study.html`

## Important truth boundary
This is a controlled proof surface. The layer engine is documented for real exported Landsat, NAIP, 3DEP/LiDAR, NDVI, and hydrology layers, but this final proof does not claim ecological certainty or full production remote-sensing ingestion.

## Final docs
- `docs/FINAL_ACCEPTANCE_REPORT.md`
- `docs/LAUNCH_CHECKLIST.md`
- `docs/LINKEDIN_POST.md`
- `docs/CONTACTS_AND_OUTREACH.md`
- `docs/RESULTS_SUMMARY.md`
- `docs/REAL_LAYER_INTEGRATION_PLAN.md`
- `docs/EXPERT_LAYER_TEAM.md`
