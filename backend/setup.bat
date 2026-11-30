@echo off
setlocal EnableExtensions
 title Adventure Trek Management - Automatic Setup

set "APP_DIR=%~dp0"
set "AI_ROOT=D:\AI"
set "PYTHON_HOME=%AI_ROOT%\Python\Python313"
set "PYTHON_EXE=%PYTHON_HOME%\python.exe"
set "VENV=%APP_DIR%.venv"
set "CACHE_DIR=%AI_ROOT%\Cache\AdventureTrek\pip"
set "CONFIG_DIR=%AI_ROOT%\Config\AdventureTrek"
set "TEMP_DIR=%AI_ROOT%\Temp\AdventureTrek"
set "PY_INSTALLER=%TEMP_DIR%\python-3.13.17-amd64.exe"

 echo.
 echo ================================================
 echo   Adventure Trek Management - Automatic Setup
 echo ================================================
 echo Python and project packages will be installed if missing.
 echo Python location: %PYTHON_HOME%
 echo Project venv:    %VENV%
 echo.

if not exist "%AI_ROOT%" mkdir "%AI_ROOT%"
if not exist "%AI_ROOT%\Python" mkdir "%AI_ROOT%\Python"
if not exist "%CACHE_DIR%" mkdir "%CACHE_DIR%"
if not exist "%CONFIG_DIR%" mkdir "%CONFIG_DIR%"
if not exist "%TEMP_DIR%" mkdir "%TEMP_DIR%"

set "PIP_CACHE_DIR=%CACHE_DIR%"
set "PYTHONPYCACHEPREFIX=%TEMP_DIR%\pycache"
set "PIP_DISABLE_PIP_VERSION_CHECK=1"
set "TEMP=%TEMP_DIR%"
set "TMP=%TEMP_DIR%"

REM First use a Python installation already available on this computer.
if exist "%PYTHON_EXE%" goto :python_found
where py >nul 2>nul
if not errorlevel 1 (
    py -3.13 --version >nul 2>nul
    if not errorlevel 1 (
        for /f "delims=" %%P in ('py -3.13 -c "import sys; print(sys.executable)"') do set "PYTHON_EXE=%%P"
        goto :python_found
    )
)
where python >nul 2>nul
if not errorlevel 1 (
    python --version >nul 2>nul
    if not errorlevel 1 (
        for /f "delims=" %%P in ('python -c "import sys; print(sys.executable)"') do set "PYTHON_EXE=%%P"
        goto :python_found
    )
)

REM Python is missing: download the official 64-bit Python 3.13 installer.
echo [INFO] Python was not found. Downloading official Python 3.13.17...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.13.17/python-3.13.17-amd64.exe' -OutFile '%PY_INSTALLER%'"
if errorlevel 1 goto :python_download_failed
if not exist "%PY_INSTALLER%" goto :python_download_failed

echo [INFO] Installing Python silently to D: drive...
start /wait "" "%PY_INSTALLER%" /quiet InstallAllUsers=0 TargetDir="%PYTHON_HOME%" Include_pip=1 Include_launcher=0 Include_test=0 PrependPath=0 Shortcuts=0
if errorlevel 1 (
    echo [ERROR] Python installer returned an error.
    goto :failed
)
if not exist "%PYTHON_EXE%" (
    echo [ERROR] Python installation could not be verified.
    goto :failed
)

:python_found
echo [OK] Python detected:
"%PYTHON_EXE%" --version
if errorlevel 1 goto :failed

if not exist "%VENV%\Scripts\python.exe" (
    echo [INFO] Creating project virtual environment...
    "%PYTHON_EXE%" -m venv "%VENV%"
    if errorlevel 1 goto :venv_failed
) else (
    echo [INFO] Existing project virtual environment found.
)

set "VENV_PY=%VENV%\Scripts\python.exe"
echo [INFO] Upgrading pip inside project venv...
"%VENV_PY%" -m pip install --upgrade pip
if errorlevel 1 goto :failed

if exist "%APP_DIR%requirements.txt" (
    echo [INFO] Installing all requirements inside project venv...
    "%VENV_PY%" -m pip install -r "%APP_DIR%requirements.txt"
    if errorlevel 1 goto :failed
) else (
    echo [ERROR] requirements.txt is missing.
    goto :failed
)

echo.
echo [SUCCESS] Setup completed successfully.
echo Python: %PYTHON_EXE%
echo Venv:   %VENV%
echo Now double-click run.bat to start the application.
echo.
pause
exit /b 0

:python_download_failed
echo [ERROR] Could not download Python.
echo Check your internet connection, proxy, or firewall and run setup.bat again.
goto :failed
:venv_failed
echo [ERROR] Could not create the virtual environment.
goto :failed
:failed
echo.
echo [SETUP FAILED] Read the error above, fix it, then rerun setup.bat.
echo No administrator permission should normally be required.
pause
exit /b 1
