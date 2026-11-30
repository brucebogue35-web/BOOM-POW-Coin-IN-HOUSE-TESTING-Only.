@echo off
setlocal EnableExtensions
set "BOOM_ROOT=%~dp0"

rem Resolve the project root from the launcher's own location, not the caller's cwd.
if exist "%BOOM_ROOT%src\boom_control_centre.py" goto :root_found
if exist "%BOOM_ROOT%STOMP-POW-MAINNET-V1-STAGING-ECONOMICS-V3\src\boom_control_centre.py" set "BOOM_ROOT=%BOOM_ROOT%STOMP-POW-MAINNET-V1-STAGING-ECONOMICS-V3\"
if exist "%BOOM_ROOT%src\boom_control_centre.py" goto :root_found

echo.
echo BOOM could not find src\boom_control_centre.py beside this launcher.
echo Expected project folder: "%BOOM_ROOT%"
echo Please extract the ENTIRE ZIP, then run a launcher inside the project folder.
pause
exit /b 2

:root_found
pushd "%BOOM_ROOT%" >nul
if errorlevel 1 (
  echo BOOM could not enter project folder: "%BOOM_ROOT%"
  pause
  exit /b 2
)
title STOMP-POW - COSMIC MINING COMMAND
color 0B

set "PY="
where py >nul 2>nul
if not errorlevel 1 (
  py -3 --version >nul 2>nul
  if not errorlevel 1 set "PY=py -3"
)
if not defined PY (
  where python >nul 2>nul
  if not errorlevel 1 set "PY=python"
)
if not defined PY (
  echo.
  echo STOMP-POW could not find Python 3.10 or newer.
  echo Install 64-bit Python and enable Add Python to PATH.
  echo https://www.python.org/downloads/windows/
  pause
  popd
  exit /b 1
)

%PY% -c "import sys; raise SystemExit(0 if sys.version_info >= (3,10) and sys.maxsize > 2**32 else 1)"
if errorlevel 1 (
  echo STOMP-POW requires 64-bit Python 3.10 or newer.
  %PY% --version
  pause
  popd
  exit /b 1
)

rem Put the project's src directory first, preserving any existing PYTHONPATH.
if defined PYTHONPATH (
  set "PYTHONPATH=%BOOM_ROOT%src;%PYTHONPATH%"
) else (
  set "PYTHONPATH=%BOOM_ROOT%src"
)

echo.
echo  ================================================================
echo       STOMP-POW  -  COSMIC MINING COMMAND
echo       Wallet  ^|  Private Node  ^|  GPU-Only Mining
echo  ================================================================
echo.
echo Project: "%BOOM_ROOT%"
echo Python:  
%PY% --version

echo Checking wallet dependency...
%PY% -c "import cryptography" >nul 2>nul
if errorlevel 1 (
  %PY% -m pip install -r "%BOOM_ROOT%requirements-wallet.txt"
  if errorlevel 1 goto :failed
)

echo Checking OpenCL Python binding...
%PY% -c "import pyopencl, numpy" >nul 2>nul
if errorlevel 1 (
  echo Installing PyOpenCL binding for optional GPU mining...
  %PY% -m pip install -r "%BOOM_ROOT%requirements-gpu.txt"
  if errorlevel 1 (
    echo.
    echo WARNING: PyOpenCL installation failed. Wallet and GPU dashboard can still open.
    echo GPU mining will remain unavailable until the Python binding is fixed.
    echo.
  )
)

rem Confirm the exact dashboard file is importable, then execute it by absolute path.
rem Running the .py file directly avoids the previous "No module named boom_control_centre" failure.
if not exist "%BOOM_ROOT%src\boom_control_centre.py" goto :source_missing
if not exist "%BOOM_ROOT%src\boom_opencl_miner.py" goto :mining_source_missing
if not exist "%BOOM_ROOT%src\kernels\stomphash.cl" goto :kernel_missing

echo.
echo Opening the BOOM Cosmic Mining Command dashboard...
%PY% "%BOOM_ROOT%src\boom_control_centre.py"
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" (
  echo.
  echo BOOM dashboard exited with code %RESULT%.
  pause
)
popd
endlocal & exit /b %RESULT%

:source_missing
echo.
echo Dashboard source is missing: "%BOOM_ROOT%src\boom_control_centre.py"
echo Re-extract the complete STOMP-POW ZIP. Do not copy a BAT file by itself.
pause
popd
endlocal
exit /b 2

:failed
echo.
echo Dependency installation failed. Check the error above and try again.
pause
popd
endlocal
exit /b 1

:mining_source_missing
echo.
echo GPU mining source is missing from the extracted project.
echo Re-extract the complete ZIP; do not move the launcher by itself.
pause
popd
endlocal
exit /b 3

:kernel_missing
echo.
echo The BOOM OpenCL kernel file is missing:
echo "%BOOM_ROOT%src\kernels\stomphash.cl"
echo Re-extract the complete ZIP. No NVIDIA driver reinstall is needed for this file check.
pause
popd
endlocal
exit /b 4
