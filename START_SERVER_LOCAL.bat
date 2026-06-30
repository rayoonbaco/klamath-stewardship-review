@echo off
setlocal
cd /d "%~dp0"
set PORT=10018
echo Starting Klamath Stewardship Review Agent...
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found on this computer.
  echo Opening index.html directly instead.
  start "" "%~dp0index.html"
  echo.
  echo If you want the local server later, install Node.js and run this again.
  pause
  exit /b 0
)
echo Local server will open at http://localhost:%PORT%/
echo Leave this window open while testing.
echo.
start "" http://localhost:%PORT%/
node server.js
pause
