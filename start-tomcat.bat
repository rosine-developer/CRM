@echo off
echo ========================================
echo Starting Tomcat Server for CRM Project
echo ========================================
echo.

cd /d "%~dp0..\..\bin"

echo Checking if Tomcat is already running...
netstat -ano | findstr :8080 | findstr LISTENING >nul
if %errorlevel% equ 0 (
    echo Tomcat appears to be already running on port 8080!
    echo If you want to restart, run stop-tomcat.bat first.
    echo.
    pause
    exit /b
)

echo Starting Tomcat...
call startup.bat

echo.
echo ========================================
echo Waiting for Tomcat to start...
echo ========================================
timeout /t 10 /nobreak

echo.
echo ========================================
echo Tomcat should now be running!
echo ========================================
echo.
echo Access your CRM application at:
echo   http://localhost:8080/CRM/
echo.
echo Login credentials:
echo   Username: admin
echo   Password: admin123
echo.
echo Press any key to open the application in your browser...
pause >nul

start http://localhost:8080/CRM/

echo.
echo Done!
pause
