@echo off
rem Double-click to install the English version (OCA calendar)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Lang en
pause
