@echo off
title DR3 Bullpen Tracker - Local Server
cd /d "C:\DR3"
echo.
echo  ============================================
echo    DR3 Bullpen Tracker - local dev server
echo.
echo    Open in your browser:  http://localhost:5500/
echo    Leave this window open. Close it to stop.
echo  ============================================
echo.

where py >nul 2>nul
if %errorlevel%==0 (
  py -m http.server 5500
  goto :end
)

where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server 5500
  goto :end
)

echo Python not found - using Node http-server instead...
call npx --yes http-server -p 5500 -c-1

:end
echo.
echo Server stopped.
pause