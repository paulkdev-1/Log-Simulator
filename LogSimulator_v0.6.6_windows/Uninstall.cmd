@echo off
rem Log Simulator: remove the program. Asks before deleting settings and runs.
cd /d "%TEMP%"
(goto) 2>nul & powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1" %*
