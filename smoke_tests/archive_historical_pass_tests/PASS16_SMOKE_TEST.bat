@echo off
cd /d "%~dp0\.."
echo Running Pass 16 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing & set FAIL=1)
if exist js\app.js (echo PASS app.js exists) else (echo FAIL app.js missing & set FAIL=1)
if exist css\styles.css (echo PASS styles.css exists) else (echo FAIL styles.css missing & set FAIL=1)
if exist assets\hero_outcome.png (echo PASS hero_outcome exists) else (echo FAIL hero_outcome missing & set FAIL=1)
if exist assets\hero_imagery.png (echo PASS hero_imagery exists) else (echo FAIL hero_imagery missing & set FAIL=1)
if exist assets\hero_hydrology.png (echo PASS hero_hydrology exists) else (echo FAIL hero_hydrology missing & set FAIL=1)
if exist assets\hero_terrain.png (echo PASS hero_terrain exists) else (echo FAIL hero_terrain missing & set FAIL=1)
if exist assets\hero_ndvi.png (echo PASS hero_ndvi exists) else (echo FAIL hero_ndvi missing & set FAIL=1)
if exist assets\hero_annotations.png (echo PASS hero_annotations exists) else (echo FAIL hero_annotations missing & set FAIL=1)
findstr /C:"Pass 16" index.html >nul && echo PASS Pass 16 label visible || (echo FAIL Pass 16 label missing & set FAIL=1)
findstr /C:"heroSurfaceImage" index.html >nul && echo PASS hero image element wired || (echo FAIL hero image element missing & set FAIL=1)
findstr /C:"const heroImages" js\app.js >nul && echo PASS hero image map exists || (echo FAIL hero image map missing & set FAIL=1)
findstr /C:"hero.src = heroImages" js\app.js >nul && echo PASS mode buttons swap hero image || (echo FAIL hero swap missing & set FAIL=1)
findstr /C:"Mode-specific composite" index.html >nul && echo PASS truth tag visible || (echo FAIL truth tag missing & set FAIL=1)
findstr /C:"lens buttons swap mode-specific" index.html >nul && echo PASS interaction truth updated || (echo FAIL interaction truth missing & set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
exit /b %FAIL%
