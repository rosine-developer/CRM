@echo off
echo Running Department Schema Setup...
set "PATH=%PATH%;C:\Program Files\MySQL\MySQL Server 8.0\bin"
mysql -u root -p -e "source database/departments_schema.sql"
if %ERRORLEVEL% EQU 0 (
    echo Department schema setup completed successfully!
) else (
    echo Error setting up department schema. Make sure MySQL is running and accessible.
)
pause
