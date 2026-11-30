@echo off
setlocal
cd /d "%~dp0"
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (
  echo Python 3.10+ was not found.
  pause
  exit /b 1
)
set "PYTHONPATH=%CD%\src"
echo ================================================================
echo STOMP-POW PHASE 2.4 - REAL GPU HARDWARE SMOKE TEST
echo ================================================================
echo This performs ONE bounded OpenCL proof-of-work test block on a
 echo local in-memory private chain. It does not connect to the network.
echo It runs at a maximum of 50%% intensity and watches GPU temperature.
echo It requires the live NVIDIA GPU sensor at 127.0.0.1:8085 or nvidia-smi.
echo.
set /p "MINER_ADDRESS=Enter your BOOM1 receiving address (not a private key): "
if not defined MINER_ADDRESS (
  echo No address entered. Nothing was started.
  pause
  exit /b 2
)
%PY% -m boom_gpu_hardware_test --miner-address "%MINER_ADDRESS%"
set "RESULT=%ERRORLEVEL%"
echo.
if "%RESULT%"=="0" (
  echo HARDWARE SMOKE TEST PASSED.
) else (
  echo TEST BLOCKED OR FAILED. Read the message above and the diagnostic report if generated.
)
pause
exit /b %RESULT%
