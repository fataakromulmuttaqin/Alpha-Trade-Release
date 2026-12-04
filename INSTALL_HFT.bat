@echo off
setlocal EnableExtensions
title HFT-Alpha-Trade Installer
cd /d "%~dp0"

echo ================================================
echo   HFT-ALPHA-TRADE - INSTALL REQUIREMENTS
echo ================================================
echo.

set "PYEXE="
set "PYRUN="

py -3 --version >nul 2>nul
if not errorlevel 1 (
    set "PYEXE=py -3"
    set "PYRUN=py -3"
)
if not defined PYRUN (
    python --version >nul 2>nul
    if not errorlevel 1 (
        set "PYEXE=python"
        set "PYRUN=python"
    )
)
if not defined PYRUN (
    if exist "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" (
        set "PYEXE=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
        set "PYRUN="%LOCALAPPDATA%\Programs\Python\Python313\python.exe""
    )
)
if not defined PYRUN (
    if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
        set "PYEXE=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
        set "PYRUN="%LOCALAPPDATA%\Programs\Python\Python312\python.exe""
    )
)

if defined PYRUN goto check_pip

echo [..] Python tidak ditemukan. Mencoba memasang Python 3.13...
where winget >nul 2>nul
if not errorlevel 1 (
    winget install -e --id Python.Python.3.13 --silent --accept-package-agreements --accept-source-agreements
) else (
    echo [..] winget tidak tersedia, mengunduh installer resmi...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.13.1/python-3.13.1-amd64.exe' -OutFile \"$env:TEMP\hft_python_installer.exe\"; Start-Process -Wait -FilePath \"$env:TEMP\hft_python_installer.exe\" -ArgumentList '/quiet InstallAllUsers=0 PrependPath=1 Include_launcher=1 Include_pip=1'; Remove-Item \"$env:TEMP\hft_python_installer.exe\" -Force"
)

py -3 --version >nul 2>nul
if not errorlevel 1 (
    set "PYEXE=py -3"
    set "PYRUN=py -3"
)
if not defined PYRUN (
    python --version >nul 2>nul
    if not errorlevel 1 (
        set "PYEXE=python"
        set "PYRUN=python"
    )
)
if not defined PYRUN (
    if exist "%LOCALAPPDATA%\Programs\Python\Python313\python.exe" (
        set "PYEXE=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
        set "PYRUN="%LOCALAPPDATA%\Programs\Python\Python313\python.exe""
    )
)

if not defined PYRUN (
    echo.
    echo [X] Python gagal dipasang otomatis.
    echo     Install manual dari https://python.org/downloads/
    echo     Centang "Add Python to PATH", lalu jalankan installer ini lagi.
    echo.
    pause
    exit /b 1
)

:check_pip
echo [OK] Python: %PYEXE%
%PYRUN% -m pip --version >nul 2>nul
if errorlevel 1 (
    echo [..] pip belum tersedia, menjalankan ensurepip...
    %PYRUN% -m ensurepip --upgrade
)
%PYRUN% -m pip --version >nul 2>nul
if errorlevel 1 (
    echo.
    echo [X] pip tidak tersedia. Install Python ulang dengan opsi pip.
    pause
    exit /b 1
)
echo [OK] pip tersedia.

echo [..] Memeriksa requirements: MetaTrader5 numpy cryptography
%PYRUN% -c "import MetaTrader5, numpy, cryptography" >nul 2>nul
if not errorlevel 1 (
    echo.
    echo ================================================
    echo   [OK] Semua requirements sudah tersedia.
    echo   HFT-Alpha-Trade siap dijalankan.
    echo ================================================
    echo.
    echo Jalankan: hft_alpha_trade.exe
    echo.
    pause
    exit /b 0
)

echo [..] Ada requirements yang belum ada. Memasang...
%PYRUN% -m pip install --upgrade pip --quiet --disable-pip-version-check
%PYRUN% -m pip install MetaTrader5 numpy cryptography --quiet --disable-pip-version-check
if errorlevel 1 (
    echo.
    echo [X] Gagal install requirements. Cek koneksi internet lalu coba lagi.
    pause
    exit /b 1
)

%PYRUN% -c "import MetaTrader5, numpy, cryptography" >nul 2>nul
if errorlevel 1 (
    echo.
    echo [X] Verifikasi gagal. Coba jalankan installer lagi.
    pause
    exit /b 1
)

echo.
echo ================================================
echo   [OK] Semua requirements berhasil dipasang.
echo   Jalankan: hft_alpha_trade.exe
echo ================================================
echo.
pause
exit /b 0
