@echo off
title Saurabh Thakre Portfolio Launcher
echo ====================================================
echo       Starting Saurabh Thakre Portfolio Server...
echo ====================================================
echo.
echo Website opening at: http://localhost:8000
echo.
start http://localhost:8000
python -m http.server 8000
pause
