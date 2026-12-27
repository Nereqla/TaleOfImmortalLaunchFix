@echo off
title Tale of Immortal Fix
if not exist "%~dp0TaleOfImmortalFix.ps1" (
  echo TaleOfImmortalFix.ps1 bulunamadi. Once ZIP dosyasini bir klasore cikarin.
  echo TaleOfImmortalFix.ps1 was not found. Extract the ZIP file to a folder first.
  pause
  exit /b 1
)
echo Pencere aciliyor... / Opening the window...
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0TaleOfImmortalFix.ps1"
if errorlevel 1 pause
