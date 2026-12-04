@echo off
setlocal
cd /d "%~dp0"
title HFT-Alpha-Trade
HFT-Alpha-Trade.exe %*
if errorlevel 1 pause
