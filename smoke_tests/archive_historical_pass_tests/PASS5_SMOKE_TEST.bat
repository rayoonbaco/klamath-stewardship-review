@echo off
cd /d "%~dp0\.."
echo Running Pass 5 smoke test...
echo.
if not exist index.html echo FAIL - index.html missing && exit /b 1
findstr /c:"leaflet.css" index.html >nul || (echo FAIL - Leaflet CSS missing && exit /b 1)
findstr /c:"leaflet.js" index.html >nul || (echo FAIL - Leaflet JS missing && exit /b 1)
findstr /c:"id=\"liveMap\"" index.html >nul || (echo FAIL - liveMap missing && exit /b 1)
findstr /c:"USGSTopo" js\app.js >nul || (echo FAIL - USGS Topo layer missing && exit /b 1)
findstr /c:"USGSImageryOnly" js\app.js >nul || (echo FAIL - USGS Imagery layer missing && exit /b 1)
findstr /c:"World_Imagery" js\app.js >nul || (echo FAIL - Esri imagery layer missing && exit /b 1)
findstr /c:"formerReservoir" js\app.js >nul || (echo FAIL - reservoir overlay missing && exit /b 1)
findstr /c:"channelLine" js\app.js >nul || (echo FAIL - channel overlay missing && exit /b 1)
findstr /c:"No ecological certainty claimed" index.html >nul || (echo FAIL - boundary language missing && exit /b 1)
if not exist server.js echo FAIL - server.js missing && exit /b 1
if not exist package.json echo FAIL - package.json missing && exit /b 1
if not exist render.yaml echo FAIL - render.yaml missing && exit /b 1
echo PASS - Pass 5 launch candidate smoke test passed.
pause
