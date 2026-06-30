@echo off
setlocal enabledelayedexpansion
set ROOT=%~dp0..
set FAIL=0

echo Running Pass 6 smoke test...

call :check_file "%ROOT%\index.html" "index.html exists"
call :check_file "%ROOT%\js\app.js" "app.js exists"
call :check_file "%ROOT%\css\styles.css" "styles.css exists"
call :check_file "%ROOT%\README.md" "README exists"
call :check_file "%ROOT%\docs\PASS6_NOTES.md" "Pass 6 notes exist"

call :check_text "%ROOT%\index.html" "executive-grid" "one-screen executive grid exists"
call :check_text "%ROOT%\index.html" "Geospatial Review Surface" "map panel exists"
call :check_text "%ROOT%\index.html" "Claim under review" "claim card exists"
call :check_text "%ROOT%\index.html" "orchestration-row" "orchestration row exists"
call :check_text "%ROOT%\js\app.js" "fitBounds" "map fit bounds logic exists"
call :check_text "%ROOT%\js\app.js" "invalidateSize" "Leaflet stabilization exists"
call :check_text "%ROOT%\js\app.js" "setLayerMode" "layer mode switching exists"
call :check_text "%ROOT%\js\app.js" "hydrology" "hydrology mode exists"
call :check_text "%ROOT%\js\app.js" "terrain" "terrain / 3DEP mode exists"
call :check_text "%ROOT%\js\app.js" "ndvi" "NDVI mode exists"
call :check_text "%ROOT%\js\app.js" "naip" "NAIP mode exists"
call :check_text "%ROOT%\css\styles.css" "map-wrap" "compressed map shell CSS exists"
call :check_text "%ROOT%\css\styles.css" "executive-grid" "presentation grid CSS exists"
call :check_text "%ROOT%\index.html" "No ecological certainty claimed" "boundary language visible"

if "%FAIL%"=="0" (
  echo OVERALL RESULT: PASS
) else (
  echo OVERALL RESULT: FAIL
)
pause
exit /b %FAIL%

:check_file
if exist %1 (
  echo PASS %~2
) else (
  echo FAIL %~2
  set FAIL=1
)
exit /b 0

:check_text
findstr /C:%2 %1 >nul 2>nul
if errorlevel 1 (
  echo FAIL %~3
  set FAIL=1
) else (
  echo PASS %~3
)
exit /b 0
