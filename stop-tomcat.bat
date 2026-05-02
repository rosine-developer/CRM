@echo off
echo ========================================
echo Stopping Tomcat Server
echo ========================================
echo.

cd /d "%~dp0..\..\bin"

echo Stopping Tomcat...
call shutdown.bat

echo.
echo Waiting for Tomcat to stop...
timeout /t 5 /nobreak

echo.
echo Tomcat stopped!
echo.
pause
