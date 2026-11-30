@echo off
setlocal EnableExtensions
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
echo STOMP-POW PHASE 2.4 - GPU PRIVATE NETWORK INTEGRATION
echo ================================================================
echo This mines ONE real OpenCL GPU block at a hard 50%% cap, then
 echo propagates it across THREE isolated 127.0.0.1 nodes.
echo No public peers are contacted. Temporary node data is deleted.
echo GPU temperature must be available from LHM 127.0.0.1:8085 or nvidia-smi.
echo Thermal slowdown: 91 C ^| Shutdown: 93 C ^| Missing sensor: STOP
echo.
set /p "MINER_ADDRESS=Enter a public BOOM1 miner receiving address: "
if not defined MINER_ADDRESS (
  echo No address entered. Nothing was started.
  pause
  exit /b 2
)
%PY% -m boom_private_network_gpu_test --miner-address "%MINER_ADDRESS%"
set "RESULT=%ERRORLEVEL%"
echo.
if "%RESULT%"=="0" (
  echo THREE-NODE GPU INTEGRATION TEST PASSED.
) else (
  echo TEST FAILED OR SAFELY STOPPED. Read BOOM-PRIVATE-NETWORK-GPU-TEST-REPORT.json.
)
pause
exit /b %RESULT%
