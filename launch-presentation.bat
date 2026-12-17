@echo off
title DAYDREAM x ADAM GLOBAL Presentation Launcher
set PORT=4190
cd /d "%~dp0"

echo Starting local presentation server at http://127.0.0.1:%PORT% ...
start "" http://127.0.0.1:%PORT%/

where python >nul 2>nul
if %ERRORLEVEL%==0 (
  python -m http.server %PORT% --bind 127.0.0.1
  goto :eof
)

where npx >nul 2>nul
if %ERRORLEVEL%==0 (
  npx --yes http-server . -p %PORT% -a 127.0.0.1 -c-1
  goto :eof
)

echo Neither Python nor Node.js found; opening index.html directly in your default browser.
start "" "%~dp0index.html"
