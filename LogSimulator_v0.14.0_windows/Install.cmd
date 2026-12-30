@echo off
rem Log Simulator: install for the current user. No administrator rights needed.
rem The window always stays open until Enter is pressed (set LOGSIM_NOPAUSE=1 to skip).
title Log Simulator - Install
if not exist "%~dp0install.ps1" goto :notunzipped
if not exist "%~dp0LogSimulator.exe" goto :notunzipped
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -NoPause %*
set "LOGSIM_RC=%ERRORLEVEL%"
if not "%LOGSIM_RC%"=="0" if not "%LOGSIM_RC%"=="1" echo The installer could not be started (code %LOGSIM_RC%). Nothing may have been installed.
goto :done
:notunzipped
echo Log Simulator was NOT installed.
echo.
echo The other files are missing next to Install.cmd. This happens when Install.cmd
echo is opened from inside the zip. Unzip the whole zip first (right-click, Extract All),
echo then double-click Install.cmd in the unzipped folder.
set "LOGSIM_RC=1"
:done
if "%LOGSIM_NOPAUSE%"=="1" exit /b %LOGSIM_RC%
echo.
set /p "LOGSIM_X=Press Enter to close "
exit /b %LOGSIM_RC%
