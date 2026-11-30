@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title STOMP-POW Phase 2.5 - Full Validation Sequence
color 0B
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (echo Python 3.10+ not found.& pause & exit /b 1)
set "PYTHONPATH=%CD%\src"
echo ================================================================
echo STOMP-POW PHASE 2.5 - COMPLETE ATTENDED VALIDATION
echo ================================================================
echo Fixed rewards: 55,000 miner + 30,990 developer = 85,990 BOOM.
echo Thermal policy: 91 C -> 25%%; 93 C -> STOP; missing sensor -> STOP.
echo This sequence uses private local testing only. No public peers.
echo.
set /p "MINER_ADDRESS=Enter your public BOOM1 miner receiving address: "
if not defined MINER_ADDRESS (echo No address supplied; nothing started.& pause & exit /b 2)
echo.
echo [1/3] Simulated thermal-policy regression (NO MINING)...
%PY% -m boom_thermal_policy_test
if errorlevel 1 goto failed
echo.
echo [2/3] 30-minute GPU OpenCL endurance workload...
%PY% -m boom_phase25_gpu_endurance --duration-minutes 30 --report "%CD%\BOOM-PHASE25-GPU-ENDURANCE-REPORT.json"
if errorlevel 1 goto failed
echo.
echo [3/3] Ten real GPU blocks across three loopback nodes...
%PY% -m boom_phase25_ten_block_stability --miner-address "%MINER_ADDRESS%" --report "%CD%\BOOM-PHASE25-TEN-BLOCK-STABILITY-REPORT.json"
if errorlevel 1 goto failed
echo.
echo ================================================================
echo ALL PHASE 2.5 ATTENDED TESTS PASSED
echo Review both JSON reports before any wider network test.
echo ================================================================
pause
exit /b 0
:failed
echo.
echo PHASE 2.5 SEQUENCE FAILED OR SAFELY STOPPED.
echo Review the console output and generated JSON reports.
echo Do not proceed to public networking.
pause
exit /b 1
