@echo off
rem Starts this site on localhost and opens it in your browser.
rem Works for any Vite or npm project: put this file next to package.json and double-click it.
rem If the usual port is busy, Vite picks the next free one and prints the address.

cd /d "%~dp0"
title %~n0 - %CD%

where npm >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed or not on PATH. Install it from https://nodejs.org and try again.
  pause
  exit /b 1
)

if not exist node_modules (
  echo Installing packages, first run only...
  call npm install
  if errorlevel 1 (
    echo Install failed. Scroll up for the error.
    pause
    exit /b 1
  )
)

echo.
echo Starting the site. Press Ctrl+C in this window to stop it.
echo.
call npm run dev -- --open
pause
