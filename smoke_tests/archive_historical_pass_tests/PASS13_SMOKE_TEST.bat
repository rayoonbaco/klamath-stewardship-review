@echo off
cd /d "%~dp0.."
echo Running Pass 13 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing & set FAIL=1)
if exist css\styles.css (echo PASS styles.css exists) else (echo FAIL styles.css missing & set FAIL=1)
if exist js\app.js (echo PASS app.js exists) else (echo FAIL app.js missing & set FAIL=1)
if exist assets\hero_surface_pass11.png (echo PASS hero asset exists) else (echo FAIL hero asset missing & set FAIL=1)
if exist docs\PASS13_NOTES.md (echo PASS Pass 13 notes exist) else (echo FAIL Pass 13 notes missing & set FAIL=1)
findstr /C:"Pass 13" index.html >nul && echo PASS Pass 13 label exists || (echo FAIL Pass 13 label missing & set FAIL=1)
findstr /C:"pass13-compressed" index.html >nul && echo PASS compressed proof row exists || (echo FAIL compressed proof row missing & set FAIL=1)
findstr /C:"compact-flow" css\styles.css >nul && echo PASS compact orchestration flow exists || (echo FAIL compact flow missing & set FAIL=1)
findstr /C:"max-height:380px" css\styles.css >nul && echo PASS viewport compression rule exists || (echo FAIL viewport compression missing & set FAIL=1)
findstr /C:"verdict.partial" css\styles.css >nul && echo PASS verdict highlight logic exists || (echo FAIL verdict highlight logic missing & set FAIL=1)
findstr /C:"Outcome mode ties" js\app.js >nul && echo PASS updated outcome summary exists || (echo FAIL updated summary missing & set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
