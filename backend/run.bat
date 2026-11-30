@echo off
setlocal EnableExtensions
title Adventure Trek Management - Run

set "APP_DIR=%~dp0"
set "VENV=%APP_DIR%.venv"
set "VENV_PY=%VENV%\Scripts\python.exe"
set "AI_ROOT=D:\AI"
set "CACHE_DIR=%AI_ROOT%\Cache\AdventureTrek\pip"
set "TEMP_DIR=%AI_ROOT%\Temp\AdventureTrek"

if not exist "%VENV_PY%" (
    echo [INFO] Project environment is missing. Starting automatic setup...
    call "%APP_DIR%setup.bat"
    if errorlevel 1 exit /b 1
)
if not exist "%VENV_PY%" (
    echo [ERROR] Virtual environment is still missing. Run setup.bat and check errors.
    pause
    exit /b 1
)

if not exist "%CACHE_DIR%" mkdir "%CACHE_DIR%"
if not exist "%TEMP_DIR%" mkdir "%TEMP_DIR%"
set "PIP_CACHE_DIR=%CACHE_DIR%"
set "PYTHONPYCACHEPREFIX=%TEMP_DIR%\pycache"
set "TEMP=%TEMP_DIR%"
set "TMP=%TEMP_DIR%"

if exist "%APP_DIR%app.py" (
    "%VENV_PY%" "%APP_DIR%app.py" %*
    exit /b %errorlevel%
)
echo [ERROR] backend\app.py was not found.
pause
exit /b 1
