@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title STOMP-POW Phase 2.5 - Ten Block GPU Test
color 0B
set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY where python >nul 2>nul && set "PY=python"
if not defined PY (echo Python 3.10+ not found.& pause & exit /b 1)
set "PYTHONPATH=%CD%\src"
echo STOMP-POW PHASE 2.5 - TEN REAL GPU BLOCKS / THREE LOOPBACK NODES
echo Miner reward 55,000 BOOM + developer allocation 30,990 BOOM = 85,990 BOOM.
echo 91 C slowdown to 25%%; 93 C shutdown; missing sensor = stop.
echo No public peers. Temporary test-chain data only.
echo.
set /p "MINER_ADDRESS=Enter your public BOOM1 miner receiving address: "
if not defined MINER_ADDRESS (echo No address supplied.& pause & exit /b 2)
%PY% -m boom_phase25_ten_block_stability --miner-address "%MINER_ADDRESS%" --report "%CD%\BOOM-PHASE25-TEN-BLOCK-STABILITY-REPORT.json"
set "RESULT=%ERRORLEVEL%"
if "%RESULT%"=="0" (echo TEN-BLOCK THREE-NODE TEST PASSED.) else (echo TEST FAILED OR SAFELY STOPPED. Read the JSON report.)
pause
exit /b %RESULT%
