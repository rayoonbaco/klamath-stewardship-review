@echo off
cd /d "%~dp0\.."
echo Running Pass 12 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing&set FAIL=1)
if exist assets\hero_surface_pass11.png (echo PASS hero asset exists) else (echo FAIL hero asset missing&set FAIL=1)
findstr /c:"Pass 12" index.html >nul && echo PASS Pass 12 label exists || (echo FAIL Pass 12 label missing&set FAIL=1)
findstr /c:"strategic-proof-row" index.html >nul && echo PASS strategic bottom row exists || (echo FAIL strategic bottom row missing&set FAIL=1)
findstr /c:"Evidence-confidence table" index.html >nul && echo PASS evidence mini table exists || (echo FAIL evidence mini table missing&set FAIL=1)
findstr /c:"Agent orchestration" index.html >nul && echo PASS orchestration block exists || (echo FAIL orchestration block missing&set FAIL=1)
findstr /c:"What this proves" index.html >nul && echo PASS proof block exists || (echo FAIL proof block missing&set FAIL=1)
findstr /c:"object-fit:contain" css\styles.css >nul && echo PASS hero no-crop CSS exists || (echo FAIL hero no-crop CSS missing&set FAIL=1)
findstr /c:"data-evidence=\"hydrology\"" index.html >nul && echo PASS hydrology evidence row exists || (echo FAIL hydrology evidence row missing&set FAIL=1)
findstr /c:"No ecological certainty claimed" index.html >nul && echo PASS boundary language visible || (echo FAIL boundary language missing&set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
