@echo off
cd /d "%~dp0\.."
echo Running Pass 11 smoke test...
set FAIL=0
if exist index.html (echo PASS index.html exists) else (echo FAIL index.html missing & set FAIL=1)
if exist assets\hero_surface_pass11.png (echo PASS recovered hero asset exists) else (echo FAIL recovered hero asset missing & set FAIL=1)
findstr /C:"Pass 11" index.html >nul && echo PASS Pass 11 label exists || (echo FAIL Pass 11 label missing & set FAIL=1)
findstr /C:"recovered-hero" index.html >nul && echo PASS recovered hero surface exists || (echo FAIL recovered hero surface missing & set FAIL=1)
findstr /C:"hero_surface_pass11.png" index.html >nul && echo PASS hero image wired || (echo FAIL hero image not wired & set FAIL=1)
findstr /C:"hydrology-glow" css\styles.css >nul && echo PASS hydrology focus visual exists || (echo FAIL hydrology focus visual missing & set FAIL=1)
findstr /C:"terrain-glow" css\styles.css >nul && echo PASS terrain focus visual exists || (echo FAIL terrain focus visual missing & set FAIL=1)
findstr /C:"vegetation-glow" css\styles.css >nul && echo PASS vegetation focus visual exists || (echo FAIL vegetation focus visual missing & set FAIL=1)
findstr /C:"Landsat" index.html >nul && echo PASS visible Landsat lane exists || (echo FAIL Landsat lane missing & set FAIL=1)
findstr /C:"NAIP" index.html >nul && echo PASS visible NAIP lane exists || (echo FAIL NAIP lane missing & set FAIL=1)
findstr /C:"3DEP / LiDAR" index.html >nul && echo PASS visible 3DEP/LiDAR lane exists || (echo FAIL 3DEP/LiDAR lane missing & set FAIL=1)
findstr /C:"No ecological certainty claimed" index.html >nul && echo PASS boundary language visible || (echo FAIL boundary language missing & set FAIL=1)
if "%FAIL%"=="0" (echo OVERALL RESULT: PASS) else (echo OVERALL RESULT: FAIL)
pause
