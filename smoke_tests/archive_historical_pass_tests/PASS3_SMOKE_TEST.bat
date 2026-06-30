@echo off
setlocal
cd /d "%~dp0.."
echo Klamath Stewardship Pass 3 Smoke Test
echo =====================================
echo.
set FAIL=0

call :check_file index.html
call :check_file css\styles.css
call :check_file js\app.js
call :check_file data\review_points.json
call :check_file data\evidence_sources.json
call :check_file data\geospatial_layers.json
call :check_file docs\PASS3_NOTES.md

call :check_text index.html "Evidence packet"
call :check_text index.html "Claim under review"
call :check_text index.html "Terrain / LiDAR"
call :check_text index.html "Confidence Gate"
call :check_text index.html "Demo only"
call :check_text data\geospatial_layers.json "USGS 3DEP"
call :check_text data\review_points.json "Needs better imagery gate"

echo.
if "%FAIL%"=="0" (
  echo OVERALL RESULT: PASS
) else (
  echo OVERALL RESULT: FAIL
)
echo.
pause
exit /b %FAIL%

:check_file
if exist "%~1" (
  echo PASS file exists: %~1
) else (
  echo FAIL missing file: %~1
  set FAIL=1
)
exit /b 0

:check_text
findstr /c:%2 "%~1" >nul 2>nul
if errorlevel 1 (
  echo FAIL missing text %2 in %~1
  set FAIL=1
) else (
  echo PASS text found %2 in %~1
)
exit /b 0
