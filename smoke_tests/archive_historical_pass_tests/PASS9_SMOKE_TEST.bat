@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
echo Running Pass 9 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing& set FAIL=1)
if exist css\styles.css (echo PASS styles.css exists) else (echo FAIL styles.css missing& set FAIL=1)
if exist js\app.js (echo PASS app.js exists) else (echo FAIL app.js missing& set FAIL=1)
if exist package.json (echo PASS package.json exists) else (echo FAIL package.json missing& set FAIL=1)
findstr /c:"Klamath Restoration Change Review" index.html >nul && echo PASS strategic title visible || (echo FAIL strategic title missing& set FAIL=1)
findstr /c:"Review objective" index.html >nul && echo PASS top-right objective exists || (echo FAIL objective missing& set FAIL=1)
findstr /c:"review-surface" index.html >nul && echo PASS controlled review surface exists || (echo FAIL controlled review surface missing& set FAIL=1)
findstr /c:"terrainNoise" index.html >nul && echo PASS satellite-style texture exists || (echo FAIL satellite texture missing& set FAIL=1)
findstr /c:"before-water" index.html >nul && echo PASS before footprint exists || (echo FAIL before footprint missing& set FAIL=1)
findstr /c:"after-river-fill" index.html >nul && echo PASS after river corridor exists || (echo FAIL after river corridor missing& set FAIL=1)
findstr /c:"source-lanes" index.html >nul && echo PASS compact source lanes exist || (echo FAIL source lanes missing& set FAIL=1)
findstr /c:"Evidence & guardrails" index.html >nul && echo PASS hidden evidence button exists || (echo FAIL evidence button missing& set FAIL=1)
findstr /c:"No ecological" index.html >nul && echo PASS boundary language exists || (echo FAIL boundary language missing& set FAIL=1)
findstr /c:"modeContent" js\app.js >nul && echo PASS layer focus logic exists || (echo FAIL layer focus logic missing& set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
exit /b %FAIL%
