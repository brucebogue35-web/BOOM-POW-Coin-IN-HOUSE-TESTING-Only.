@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title STOMP-POW Phase 2.5 - 30 Minute GPU Endurance
color 0B
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (echo Python 3.10+ not found.& pause & exit /b 1)
set "PYTHONPATH=%CD%\src"
echo STOMP-POW PHASE 2.5 - 30 MINUTE GPU ENDURANCE TEST
echo Real OpenCL StompHash kernel workload. No block/reward/chain/network writes.
echo 75%% duty cycle normally; 25%% at 91 C; shutdown at 93 C.
echo Missing GPU temperature sensor = immediate fail-closed stop.
echo LibreHardwareMonitor: http://127.0.0.1:8085/data.json
echo.
%PY% -m boom_phase25_gpu_endurance --duration-minutes 30 --report "%CD%\BOOM-PHASE25-GPU-ENDURANCE-REPORT.json"
set "RESULT=%ERRORLEVEL%"
if "%RESULT%"=="0" (echo 30-MINUTE GPU ENDURANCE TEST PASSED.) else (echo TEST FAILED OR SAFELY STOPPED. Read the JSON report.)
pause
exit /b %RESULT%
