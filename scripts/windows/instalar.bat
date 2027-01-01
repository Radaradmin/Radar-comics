@echo off
setlocal
title Instalador Radar Comics Beta 1.0
set "ROOT=%~dp0..\.."
for %%I in ("%ROOT%") do set "ROOT=%%~fI"

where git >nul 2>nul || (echo Falta Git. Instala https://git-scm.com/download/win & pause & exit /b 1)
where python >nul 2>nul || (echo Falta Python 3.11+. Instala https://www.python.org/downloads/ & pause & exit /b 1)
where flutter >nul 2>nul || (echo Falta Flutter. Consulta https://docs.flutter.dev/get-started/install/windows & pause & exit /b 1)

if not exist "%ROOT%\.git" (
  echo Ejecuta este script desde una copia descargada del repositorio.
  pause
  exit /b 1
)

cd /d "%ROOT%\backend"
if not exist ".venv" python -m venv .venv
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 (echo Error instalando Python & pause & exit /b 1)
call deactivate

cd /d "%ROOT%"
flutter pub get
if errorlevel 1 (echo Error instalando dependencias Flutter & pause & exit /b 1)

echo Instalacion terminada. Ejecuta scripts\windows\iniciar.bat
pause
