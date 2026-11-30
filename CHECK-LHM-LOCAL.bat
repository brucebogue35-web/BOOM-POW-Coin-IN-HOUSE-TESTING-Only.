@echo off
setlocal
cd /d "%~dp0"
echo STOMP-POW LibreHardwareMonitor local endpoint check
echo Fixed URL: http://127.0.0.1:8085/data.json
echo.
python src\boom_lhm_check.py
echo.
pause
