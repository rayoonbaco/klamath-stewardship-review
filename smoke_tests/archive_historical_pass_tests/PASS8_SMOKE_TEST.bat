@echo off
echo Running Pass 8 smoke test...
cd /d "%~dp0.."
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html exists & set FAIL=1)
if exist css\styles.css (echo PASS styles.css exists) else (echo FAIL styles.css exists & set FAIL=1)
if exist js\app.js (echo PASS app.js exists) else (echo FAIL app.js exists & set FAIL=1)
findstr /C:"source-lane-rail" index.html >nul && echo PASS visible source lane rail exists || (echo FAIL visible source lane rail exists & set FAIL=1)
findstr /C:"Landsat" index.html >nul && echo PASS Landsat lane visible || (echo FAIL Landsat lane visible & set FAIL=1)
findstr /C:"NAIP" index.html >nul && echo PASS NAIP lane visible || (echo FAIL NAIP lane visible & set FAIL=1)
findstr /C:"LiDAR / 3DEP" index.html >nul && echo PASS LiDAR 3DEP lane visible || (echo FAIL LiDAR 3DEP lane visible & set FAIL=1)
findstr /C:"NDVI" index.html >nul && echo PASS NDVI lane visible || (echo FAIL NDVI lane visible & set FAIL=1)
findstr /C:"Hydrology" index.html >nul && echo PASS Hydrology lane visible || (echo FAIL Hydrology lane visible & set FAIL=1)
findstr /C:"source-lane-rail" css\styles.css >nul && echo PASS source lane CSS exists || (echo FAIL source lane CSS exists & set FAIL=1)
findstr /C:"Before / After Review Surface" index.html >nul && echo PASS controlled hero surface exists || (echo FAIL controlled hero surface exists & set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
