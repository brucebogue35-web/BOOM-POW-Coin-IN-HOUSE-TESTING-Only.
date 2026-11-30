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
echo STOMP-POW Phase 2.4 GPU thermal diagnostic — no mining will start.
%PY% -m boom_thermal_diagnostic
pause
