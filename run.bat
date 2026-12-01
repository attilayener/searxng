@echo off
setlocal
cd /d "%~dp0"
set "SEARXNG_SECRET=da051193f4ee4a8dbb8661b79717e0f20a14954fb1aa4a92a133da0416e82dce"
set "SEARXNG_SETTINGS_PATH=%~dp0config"
set "SEARXNG_BIND_ADDRESS=127.0.0.1"
set "SEARXNG_PORT=8888"
call .venv\Scripts\python.exe -m searx.webapp
endlocal
