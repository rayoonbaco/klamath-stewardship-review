@echo off
setlocal
cd /d "%~dp0.."
echo Running Pass 17 smoke test...
set FAIL=0

if exist index.html (echo PASS index exists) else (echo FAIL missing index.html & set FAIL=1)
if exist data\layer_math_specs.json (echo PASS layer math specs exist) else (echo FAIL missing layer math specs & set FAIL=1)
if exist data\computed_layer_manifest.json (echo PASS computed layer manifest exists) else (echo FAIL missing computed layer manifest & set FAIL=1)
if exist scripts\layer_pipeline_plan.py (echo PASS layer pipeline scaffold exists) else (echo FAIL missing layer pipeline scaffold & set FAIL=1)
if exist docs\EXPERT_LAYER_TEAM.md (echo PASS expert layer team doc exists) else (echo FAIL missing expert layer team doc & set FAIL=1)
if exist docs\REAL_LAYER_INTEGRATION_PLAN.md (echo PASS real layer integration plan exists) else (echo FAIL missing real layer integration plan & set FAIL=1)

for %%F in (hero_outcome.png hero_imagery.png hero_hydrology.png hero_terrain.png hero_ndvi.png hero_annotations.png) do (
  if exist assets\%%F (echo PASS assets\%%F exists) else (echo FAIL missing assets\%%F & set FAIL=1)
)

findstr /i "Layer-engine composite" index.html >nul && echo PASS layer-engine truth label visible || (echo FAIL layer-engine truth label missing & set FAIL=1)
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
