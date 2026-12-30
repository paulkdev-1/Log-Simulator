@echo off
rem Log Simulator: remove the program. Asks before deleting settings and runs.
rem The window stays open until Enter is pressed.
title Log Simulator - Uninstall
if exist "%~dp0uninstall.ps1" goto :run
echo Cannot find uninstall.ps1 next to Uninstall.cmd. Nothing was removed.
echo.
set /p "LOGSIM_X=Press Enter to close "
exit /b 1
:run
cd /d "%TEMP%"
(goto) 2>nul & powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1" %*
