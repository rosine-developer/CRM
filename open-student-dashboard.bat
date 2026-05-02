@echo off
echo ================================================
echo   Student Dashboard - Quick Start
echo ================================================
echo.
echo This script will help you access the Student Dashboard
echo.
echo Step 1: Checking if Tomcat is running...
echo.

netstat -ano | findstr :8080 >nul
if %errorlevel% equ 0 (
    echo [OK] Tomcat is running on port 8080
    echo.
) else (
    echo [WARNING] Tomcat is not running!
    echo.
    echo Starting Tomcat...
    call start-tomcat.bat
    echo.
    echo Waiting for Tomcat to start...
    timeout /t 10 /nobreak >nul
    echo.
)

echo Step 2: Opening Student Dashboard in browser...
echo.
echo URL: http://localhost:8080/CRM/students?action=dashboard
echo.

start http://localhost:8080/CRM/students?action=dashboard

echo.
echo ================================================
echo   Dashboard opened in your default browser!
echo ================================================
echo.
echo If the page doesn't load:
echo 1. Make sure you've built the project in IntelliJ
echo 2. Ensure Tomcat is running
echo 3. Check that you have students in the database
echo.
echo For detailed instructions, see:
echo - STUDENT_DASHBOARD_SUMMARY.md
echo - STUDENT_DASHBOARD_GUIDE.md
echo.
pause
