@echo off
echo ========================================
echo CRM Project Status Check
echo ========================================
echo.

echo [1] Checking Tomcat Status...
tasklist /FI "IMAGENAME eq java.exe" 2>NUL | find /I /N "java.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo     [OK] Tomcat is RUNNING
) else (
    echo     [ERROR] Tomcat is NOT RUNNING
    echo     Run start-tomcat.bat to start it
)
echo.

echo [2] Checking MySQL Status...
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I /N "mysqld.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo     [OK] MySQL is RUNNING
) else (
    echo     [WARNING] MySQL is NOT RUNNING
    echo     Start MySQL from XAMPP Control Panel
)
echo.

echo [3] Checking CRM Files...
if exist "%~dp0WEB-INF\web.xml" (
    echo     [OK] web.xml found
) else (
    echo     [ERROR] web.xml NOT found
)

if exist "%~dp0WEB-INF\classes\com\rpcrm\controller\LoginServlet.class" (
    echo     [OK] Compiled servlets found
) else (
    echo     [ERROR] Compiled servlets NOT found
)

if exist "%~dp0WEB-INF\lib\mysql-connector-j-8.0.33.jar" (
    echo     [OK] MySQL connector found
) else (
    echo     [ERROR] MySQL connector NOT found
)
echo.

echo [4] Project URLs...
echo     Main URL: http://localhost:8080/CRM/
echo     Login:    http://localhost:8080/CRM/login.jsp
echo     DB Test:  http://localhost:8080/CRM/test-db
echo.

echo ========================================
echo Status Check Complete
echo ========================================
echo.
pause
