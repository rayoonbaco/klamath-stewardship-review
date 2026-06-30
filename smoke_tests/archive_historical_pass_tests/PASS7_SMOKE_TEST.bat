@echo off
cd /d "%~dp0.."
echo Running Pass 7 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing & set FAIL=1)
if exist css\styles.css (echo PASS styles.css exists) else (echo FAIL styles.css missing & set FAIL=1)
if exist js\app.js (echo PASS app.js exists) else (echo FAIL app.js missing & set FAIL=1)
if exist docs\PASS7_NOTES.md (echo PASS Pass 7 notes exist) else (echo FAIL Pass 7 notes missing & set FAIL=1)
findstr /C:"Evidence & guardrails" index.html >nul && echo PASS details button exists || (echo FAIL details button missing & set FAIL=1)
findstr /C:"Before / After Review Surface" index.html >nul && echo PASS controlled before after surface exists || (echo FAIL controlled before after missing & set FAIL=1)
findstr /C:"Claim under review" index.html >nul && echo PASS claim panel exists || (echo FAIL claim panel missing & set FAIL=1)
findstr /C:"Former reservoir footprint" index.html >nul && echo PASS supported verdict exists || (echo FAIL supported verdict missing & set FAIL=1)
findstr /C:"River channel review" index.html >nul && echo PASS partial verdict exists || (echo FAIL partial verdict missing & set FAIL=1)
findstr /C:"Early vegetation signal" index.html >nul && echo PASS needs-evidence verdict exists || (echo FAIL needs evidence verdict missing & set FAIL=1)
findstr /C:"Next human action" index.html >nul && echo PASS human action exists || (echo FAIL human action missing & set FAIL=1)
findstr /C:"Source intake" index.html >nul && echo PASS orchestration row exists || (echo FAIL orchestration row missing & set FAIL=1)
findstr /C:"dialog" index.html >nul && echo PASS hidden details dialog exists || (echo FAIL hidden dialog missing & set FAIL=1)
findstr /C:"review-graphic" css\styles.css >nul && echo PASS controlled graphic css exists || (echo FAIL controlled graphic css missing & set FAIL=1)
findstr /C:"modeContent" js\app.js >nul && echo PASS mode content exists || (echo FAIL mode content missing & set FAIL=1)
findstr /C:"showModal" js\app.js >nul && echo PASS details modal opens || (echo FAIL details modal missing & set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
