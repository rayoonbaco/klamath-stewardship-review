@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0\.."
set FAIL=0
echo Running Pass 10 smoke test...
call :file index.html
call :file css\styles.css
call :file js\app.js
call :file README.md
call :file docs\PASS10_NOTES.md
call :file package.json
call :file server.js
call :file render.yaml
call :text index.html "Pass 10" "pass label visible"
call :text index.html "Reservoir-era condition" "clean before label"
call :text index.html "Post-removal review condition" "clean after label"
call :text index.html "source-lanes visible-rail" "visible source lanes rail exists"
call :text index.html "Landsat" "Landsat lane visible"
call :text index.html "NAIP" "NAIP lane visible"
call :text index.html "3DEP / LiDAR" "3DEP/LiDAR lane visible"
call :text index.html "NDVI" "NDVI lane visible"
call :text index.html "Hydrology" "Hydrology lane visible"
call :text index.html "Evidence ^& guardrails" "evidence guardrails available"
call :text index.html "No ecological certainty claimed" "boundary chip visible"
call :text css\styles.css "visible-rail" "visible rail CSS exists"
call :text js\app.js "modeContent" "layer focus logic exists"
findstr /c:"tool-stack" css\styles.css >nul
if %errorlevel%==0 (
  echo FAIL legacy fake map controls still present
  set FAIL=1
) else (
  echo PASS legacy fake map controls removed
)
if "%FAIL%"=="0" (
  echo OVERALL RESULT: PASS
) else (
  echo OVERALL RESULT: FAIL
)
pause
exit /b %FAIL%
:file
if exist "%~1" (echo PASS %~1 exists) else (echo FAIL %~1 missing&set FAIL=1)
exit /b
:text
findstr /c:%2 "%~1" >nul
if %errorlevel%==0 (echo PASS %~3) else (echo FAIL %~3&set FAIL=1)
exit /b
