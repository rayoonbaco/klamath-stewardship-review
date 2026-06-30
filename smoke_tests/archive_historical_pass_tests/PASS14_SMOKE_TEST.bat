@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0\.."
echo Running Pass 14 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing & set FAIL=1)
if exist js\app.js (echo PASS app.js exists) else (echo FAIL app.js missing & set FAIL=1)
if exist css\styles.css (echo PASS styles.css exists) else (echo FAIL styles.css missing & set FAIL=1)
findstr /C:"Pass 14" index.html >nul && echo PASS Pass 14 label exists || (echo FAIL Pass 14 label missing & set FAIL=1)
findstr /C:"lens-output" index.html >nul && echo PASS active lens output exists || (echo FAIL active lens output missing & set FAIL=1)
findstr /C:"lensSupports" js\app.js >nul && echo PASS lens supports logic exists || (echo FAIL lens supports logic missing & set FAIL=1)
findstr /C:"lensBoundary" js\app.js >nul && echo PASS lens boundary logic exists || (echo FAIL lens boundary logic missing & set FAIL=1)
findstr /C:"lensAction" js\app.js >nul && echo PASS lens action logic exists || (echo FAIL lens action logic missing & set FAIL=1)
findstr /C:"mode-active" css\styles.css >nul && echo PASS active verdict highlighting exists || (echo FAIL active verdict highlighting missing & set FAIL=1)
findstr /C:"Pins mean inspect" js\app.js >nul && echo PASS annotation boundary exists || (echo FAIL annotation boundary missing & set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
