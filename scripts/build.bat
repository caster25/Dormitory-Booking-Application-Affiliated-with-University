@echo off
rem Usage: scripts\build.bat [apk^|appbundle^|web^|windows^|all] [-DebugBuild] [-SkipChecks] [-Clean]
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
set EXITCODE=%ERRORLEVEL%
if "%~1"=="" pause
exit /b %EXITCODE%
