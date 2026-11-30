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
echo STOMP-POW Phase 2.4 GPU-only preflight
%PY% -m boom_phase24_verify
set "RESULT=%ERRORLEVEL%"
echo.
echo This preflight does not mine a block. Run the OpenCL preflight and perform an attended GPU test on the target PC.
pause
exit /b %RESULT%
