@echo off
setlocal enabledelayedexpansion

REM Wrapper to execute build.ps1 with parameters for InvokeBuild support
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '%~dp0build.ps1' %*"

exit /b %ERRORLEVEL%