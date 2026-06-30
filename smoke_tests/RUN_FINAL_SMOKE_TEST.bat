@echo off
setlocal
cd /d "%~dp0.."
echo Running FINAL Pass 18 smoke test...
set FAIL=0

if exist index.html (echo PASS index exists) else (echo FAIL missing index.html & set FAIL=1)
if exist case-study.html (echo PASS case study exists) else (echo FAIL missing case-study.html & set FAIL=1)
if exist docs\OUTREACH_NOTE.md (echo PASS outreach note exists) else (echo FAIL missing outreach note & set FAIL=1)
if exist docs\PASS18_NOTES.md (echo PASS Pass 18 notes exist) else (echo FAIL missing Pass 18 notes & set FAIL=1)
if exist docs\PASS18B_NOTES.md (echo PASS Pass 18B hotfix notes exist) else (echo FAIL missing Pass 18B hotfix notes & set FAIL=1)
if exist data\layer_math_specs.json (echo PASS layer math specs exist) else (echo FAIL missing layer math specs & set FAIL=1)
if exist data\computed_layer_manifest.json (echo PASS computed layer manifest exists) else (echo FAIL missing computed layer manifest & set FAIL=1)
if exist scripts\layer_pipeline_plan.py (echo PASS layer pipeline scaffold exists) else (echo FAIL missing layer pipeline scaffold & set FAIL=1)
if exist docs\EXPERT_LAYER_TEAM.md (echo PASS expert layer team doc exists) else (echo FAIL missing expert layer team doc & set FAIL=1)
if exist docs\REAL_LAYER_INTEGRATION_PLAN.md (echo PASS real layer integration plan exists) else (echo FAIL missing real layer integration plan & set FAIL=1)

for %%F in (hero_outcome.png hero_imagery.png hero_hydrology.png hero_terrain.png hero_ndvi.png hero_annotations.png) do (
  if exist assets\%%F (echo PASS assets\%%F exists) else (echo FAIL missing assets\%%F & set FAIL=1)
)

findstr /i "Pass 18" index.html >nul && echo PASS Pass 18 label visible || (echo FAIL Pass 18 label missing & set FAIL=1)
findstr /i "Review surface" index.html >nul && echo PASS review surface label visible || (echo FAIL review surface label missing & set FAIL=1)
findstr /i "Real Landsat" index.html >nul && echo PASS real export path language visible || (echo FAIL real export path language missing & set FAIL=1)
findstr /i /c:"not live map controls" index.html >nul && (echo FAIL old apologetic map-control language remains & set FAIL=1) || echo PASS old map-control apology removed
findstr /i /c:"Layer-engine composite" index.html >nul && (echo FAIL old layer-engine tag remains & set FAIL=1) || echo PASS old layer-engine tag removed
findstr /i "No ecological certainty claimed" index.html >nul && echo PASS boundary language visible || (echo FAIL boundary language missing & set FAIL=1)
findstr /i "NDVI" data\layer_math_specs.json >nul && echo PASS NDVI math spec visible || (echo FAIL NDVI spec missing & set FAIL=1)
findstr /i "hillshade" data\layer_math_specs.json >nul && echo PASS hillshade terrain math visible || (echo FAIL hillshade spec missing & set FAIL=1)
findstr /i "channel_alignment" data\layer_math_specs.json >nul && echo PASS hydrography alignment math visible || (echo FAIL hydrography spec missing & set FAIL=1)
python scripts\layer_pipeline_plan.py >nul 2>nul && echo PASS Python layer pipeline validates || (echo FAIL Python layer pipeline error & set FAIL=1)

if "%FAIL%"=="0" (
  echo OVERALL RESULT: PASS
) else (
  echo OVERALL RESULT: FAIL
)
pause
