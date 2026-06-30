@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0\.."
echo Running Pass 15A smoke test...
set FAIL=0
call :check index.html "Pass 15A" "Pass 15A label exists"
call :check index.html "interaction-truth" "interaction truth line exists"
call :check index.html "controlled composite" "controlled composite wording exists"
call :check index.html "lens-wash" "lens wash exists"
call :check index.html "hydrology-lens" "hydrology lens exists"
call :check index.html "terrain-lens" "terrain lens exists"
call :check index.html "vegetation-lens" "vegetation lens exists"
call :check index.html "annotation-lens" "annotation lens exists"
call :check css\styles.css "body[data-mode=\"hydrology\"] .hydrology-lens" "hydrology visual emphasis exists"
call :check css\styles.css "body[data-mode=\"terrain\"] .terrain-lens" "terrain visual emphasis exists"
call :check css\styles.css "body[data-mode=\"ndvi\"] .vegetation-lens" "NDVI visual emphasis exists"
call :check css\styles.css "control-cover" "fake controls are covered"
call :check docs\PASS15_NOTES.md "Interaction Honesty" "Pass 15 notes exist"
if %FAIL%==0 (
  echo OVERALL RESULT: PASS
) else (
  echo OVERALL RESULT: FAIL
)
pause
exit /b %FAIL%
:check
findstr /C:%2 %1 >nul
if errorlevel 1 (
  echo FAIL %3
  set FAIL=1
) else (
  echo PASS %3
)
exit /b 0
