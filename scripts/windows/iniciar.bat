@echo off
setlocal
title Radar Comics Beta 1.0
set "ROOT=%~dp0..\.."
for %%I in ("%ROOT%") do set "ROOT=%%~fI"

if not exist "%ROOT%\backend\.venv\Scripts\activate.bat" (
  echo Ejecuta primero scripts\windows\instalar.bat
  pause
  exit /b 1
)

start "Radar Comics API" cmd /k "cd /d ""%ROOT%\backend"" && call .venv\Scripts\activate.bat && uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"
timeout /t 3 /nobreak >nul
start "Radar Comics Flutter" cmd /k "cd /d ""%ROOT%"" && flutter run -d chrome --dart-define=RADAR_API_URL=http://127.0.0.1:8000"

echo Radar Comics se esta iniciando en modo local.
echo Documentacion API: http://127.0.0.1:8000/docs
echo No cierres la ventana de la API mientras uses la aplicacion.
pause
