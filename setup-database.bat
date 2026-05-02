@echo off
REM Database Setup Script for RP Kigali CRM System
REM This script helps set up the database automatically

echo ========================================
echo RP Kigali CRM - Database Setup
echo ========================================
echo.

REM Check if MySQL is running
echo [1/4] Checking MySQL status...
netstat -ano | findstr :3306 >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] MySQL is running on port 3306
) else (
    echo [ERROR] MySQL is not running!
    echo Please start MySQL from XAMPP Control Panel or Services
    pause
    exit /b 1
)
echo.

REM Try to find MySQL executable
echo [2/4] Locating MySQL...
set MYSQL_PATH=

if exist "C:\xampp\mysql\bin\mysql.exe" (
    set MYSQL_PATH=C:\xampp\mysql\bin\mysql.exe
    echo [OK] Found MySQL at: C:\xampp\mysql\bin\
) else if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" (
    set MYSQL_PATH=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe
    echo [OK] Found MySQL at: C:\Program Files\MySQL\MySQL Server 8.0\bin\
) else if exist "C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe" (
    set MYSQL_PATH=C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe
    echo [OK] Found MySQL at: C:\Program Files\MySQL\MySQL Server 5.7\bin\
) else (
    echo [WARNING] Could not auto-detect MySQL path
    echo Please use phpMyAdmin to import schema.sql manually
    echo URL: http://localhost/phpmyadmin
    pause
    exit /b 0
)
echo.

REM Execute schema.sql
echo [3/4] Creating database and tables...
echo Executing schema.sql...
"%MYSQL_PATH%" -u root < "%~dp0database\schema.sql" 2>nul
if %errorlevel% equ 0 (
    echo [OK] Database 'rp_crm' created successfully!
    echo [OK] Tables created: users, students, applicants, alumni
    echo [OK] Sample data inserted
) else (
    echo [WARNING] Database creation may have failed
    echo Please check if database already exists or use phpMyAdmin
)
echo.

REM Verify database
echo [4/4] Verifying database...
"%MYSQL_PATH%" -u root -e "USE rp_crm; SHOW TABLES;" 2>nul
if %errorlevel% equ 0 (
    echo [OK] Database verification successful!
) else (
    echo [INFO] Please verify database manually using phpMyAdmin
)
echo.

echo ========================================
echo Database Setup Complete!
echo ========================================
echo.
echo Next Steps:
echo 1. Start Tomcat server (if not running)
echo 2. Test database connection: http://localhost:8080/CRM/test-db
echo 3. Login to CRM: http://localhost:8080/CRM/
echo.
echo Test Credentials:
echo   Admin: admin / admin123
echo   Admission: admission / admission123
echo   Staff: staff / staff123
echo   Manager: manager / manager123
echo.
pause
