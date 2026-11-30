@echo off
setlocal
cd /d "%~dp0"
set PYTHONPATH=%CD%\src
py -3 -m boom_lan_preflight %*
set RESULT=%ERRORLEVEL%
echo.
if not "%RESULT%"=="0" echo BOOM LAN PREFLIGHT FAILED. Review the error above.
if "%RESULT%"=="0" echo BOOM LAN CREDENTIAL PREFLIGHT PASSED. Peer service is NOT started by this tool.
pause
exit /b %RESULT%
