@echo off
cd /d "%~dp0\.."
where bash >nul 2>nul
if %errorlevel%==0 (
  bash smoke_tests/pass4_smoke_test.sh
) else (
  echo Bash not found. Use Git Bash or WSL, or inspect SMOKE_TESTS.md manually.
)
pause
