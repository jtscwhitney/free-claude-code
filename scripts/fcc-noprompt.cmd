@echo off
set "FCC_START_DIR=%CD%"
powershell.exe -NoLogo -ExecutionPolicy Bypass -File "%~dp0run-claude-freecc-noprompt.ps1" %*
