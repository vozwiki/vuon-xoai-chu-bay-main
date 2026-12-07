@echo off
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0"
title vuon-xoai-chu-bay-main - START LOCAL
set "PATH=%APPDATA%\npm;%PATH%"
where node >nul 2>&1
if errorlevel 1 goto no_node
where npm >nul 2>&1
if errorlevel 1 goto no_node
if not exist "package.json" goto missing
if not exist "node_modules\" (
 echo [1/2] Installing dependencies...
 if exist "package-lock.json" (
  call npm ci
 ) else (
  call npm install
 )
 if errorlevel 1 goto error
)
echo [2/2] Starting local server: http://localhost:3000/
start "" powershell -NoProfile -Command "Start-Sleep -Seconds 5; Start-Process 'http://localhost:3000/'"
call npm start
if errorlevel 1 goto error
goto done
:no_node
echo [ERROR] Please install Node.js LTS from https://nodejs.org/
start "" "https://nodejs.org/"
goto error
:missing
echo [ERROR] package.json not found. Keep BAT inside project folder.
:error
echo.
echo The project stopped or had an error. See the messages above.
pause
:done
endlocal
