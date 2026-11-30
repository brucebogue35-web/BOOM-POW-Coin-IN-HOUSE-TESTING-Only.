@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title STOMP-POW Phase 2.5 - Thermal Simulation
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (echo Python 3.10+ not found.& pause & exit /b 1)
set "PYTHONPATH=%CD%\src"
%PY% -m boom_thermal_policy_test
set "RESULT=%ERRORLEVEL%"
pause
exit /b %RESULT%
