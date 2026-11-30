@echo off
title Our Little Universe - Local Server
cd /d "%~dp0"

set "NODE_EXE=C:\Program Files\nodejs\node.exe"
if not exist "%NODE_EXE%" (
    for /f "delims=" %%i in ('where node 2^>nul') do set "NODE_EXE=%%i"
)

if not exist "%NODE_EXE%" (
    echo Node.js was not found. Please install Node.js LTS from https://nodejs.org/
    pause
    exit /b 1
)

for %%F in ("%NODE_EXE%") do set "NODE_DIR=%%~dpF"

if not exist "dist\index.html" (
    echo Building Our Little Universe for first-time launch...
    call "%NODE_DIR%npm.cmd" run build
    if errorlevel 1 (
        echo Build failed.
        pause
        exit /b 1
    )
)

netstat -ano | findstr /R "127\.0\.0\.1:4173.*LISTENING" >nul 2>&1
if not errorlevel 1 (
    echo Our Little Universe is already running! Opening browser...
    start "" "http://127.0.0.1:4173/"
    exit /b 0
)

echo Launching Our Little Universe on http://127.0.0.1:4173/
echo Keep this terminal window open while exploring the museum.
start "" /b cmd /c "timeout /t 2 /nobreak >nul && start "" http://127.0.0.1:4173/"
"%NODE_EXE%" "node_modules\vite\bin\vite.js" preview --port 4173 --host 127.0.0.1 --strictPort
pause
