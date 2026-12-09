@echo off
title Rammerhead
cd /d "%~dp0"

if not exist "node.exe" (
    echo node.exe is missing from this folder.
    pause
    exit /b 1
)
if not exist "node_modules" (
    echo The node_modules folder is missing. Copy the whole rammerhead folder, including node_modules.
    pause
    exit /b 1
)

rem Rammerhead needs these folders to exist (zip files can drop empty folders)
if not exist "cache-js" mkdir "cache-js"
if not exist "sessions" mkdir "sessions"

echo Starting Rammerhead...
echo Open http://localhost:8080 in your browser.  Password: sharkie4life
echo Close this window to stop it.
echo.

rem open the browser a few seconds after the server starts
start "" cmd /c "timeout /t 5 /nobreak >nul & start http://localhost:8080"

"%~dp0node.exe" src\server.js

echo.
echo Rammerhead stopped.
pause
