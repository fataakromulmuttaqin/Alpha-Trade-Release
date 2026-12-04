@echo off
setlocal
cd /d "%~dp0"
title HFT-Alpha-Trade
hft_alpha_trade.exe %*
if errorlevel 1 pause
