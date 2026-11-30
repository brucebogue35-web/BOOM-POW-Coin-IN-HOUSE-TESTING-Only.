@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title STOMP-POW Phase 2.4 - Ten Block GPU Stability Test
color 0B
echo ================================================================
echo STOMP-POW PHASE 2.4 - TEN-BLOCK GPU PRIVATE NETWORK TEST
echo ================================================================
echo.
echo Mines 10 real OpenCL GPU blocks at no more than 50%% intensity.
echo Three isolated 127.0.0.1 nodes; temporary data; no public peers.
echo Tests signed transactions, invalid/duplicate rejection, restart recovery,
echo 210-second target policy, and GPU thermal monitoring.
echo.
echo Thermal policy: 91 C: reduce to 25 percent; 93 C: STOP
echo Missing GPU temperature sensor -> STOP
echo LibreHardwareMonitor: http://127.0.0.1:8085/data.json
echo.
echo IMPORTANT: This test uses one temporary RAM-only test wallet for the
 echo first block so it can sign a test transaction. Its private key is never
 echo saved or shown. The other nine block rewards go to your supplied address.
echo.
set /p MINER_ADDRESS=Enter your public BOOM1 miner receiving address: 
if "%MINER_ADDRESS%"=="" (
  echo ERROR: A public BOOM1 receiving address is required.
  pause
  exit /b 2
)
if not exist "src\boom_phase24_ten_block_stability.py" (
  echo ERROR: Missing src\boom_phase24_ten_block_stability.py
  pause
  exit /b 3
)
set PYTHONPATH=%CD%\src;%CD%
python -m boom_phase24_ten_block_stability --miner-address "%MINER_ADDRESS%" --report "%CD%\BOOM-PHASE24-TEN-BLOCK-STABILITY-REPORT.json"
set RESULT=%ERRORLEVEL%
echo.
if not "%RESULT%"=="0" (
  echo TEN-BLOCK TEST FAILED. Read BOOM-PHASE24-TEN-BLOCK-STABILITY-REPORT.json
) else (
  echo TEN-BLOCK PRIVATE NETWORK TEST PASSED.
  echo Read BOOM-PHASE24-TEN-BLOCK-STABILITY-REPORT.json
)
echo.
pause
exit /b %RESULT%
