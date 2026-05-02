@echo off
echo ========================================
echo Restarting Tomcat to Apply Changes
echo ========================================
echo.

echo [1/2] Stopping Tomcat...
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
call shutdown.bat
echo Waiting for Tomcat to stop...
timeout /t 5 /nobreak >nul

echo.
echo [2/2] Starting Tomcat...
call startup.bat

echo.
echo ========================================
echo Tomcat Restarted!
echo ========================================
echo.
echo Wait 10 seconds for Tomcat to fully start, then test:
echo.
echo 1. Main App: http://localhost:8080/CRM/
echo 2. DB Test:  http://localhost:8080/CRM/test-db
echo.
pause
