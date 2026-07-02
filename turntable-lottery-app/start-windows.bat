@echo off
cd /d "%~dp0"
python --version >nul 2>nul
if errorlevel 1 (
  echo Python is not installed or not in PATH.
  echo You can still double-click index.html to open it directly.
  pause
  exit /b 1
)
echo Starting turntable lottery app at http://127.0.0.1:8000/
echo Keep this window open while using the app.
start "" "http://127.0.0.1:8000/"
python -m http.server 8000 --bind 127.0.0.1
pause