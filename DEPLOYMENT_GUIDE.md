# Deployment Guide - RP Kigali CRM System

## Quick Start Guide

This guide will help you deploy and run the RP Kigali College CRM System on your local machine.

## Prerequisites Checklist

- [ ] JDK 8 or higher installed
- [ ] Apache Tomcat 9.0 installed
- [ ] MySQL Server running (XAMPP or standalone)
- [ ] MySQL Connector/J JAR file

## Step-by-Step Deployment

### Step 1: Verify Java Installation

Open Command Prompt and run:
```bash
java -version
javac -version
```

You should see Java version 8 or higher.

### Step 2: Start MySQL Server

**If using XAMPP:**
1. Open XAMPP Control Panel
2. Click "Start" for MySQL
3. Verify it's running (green indicator)

**If using standalone MySQL:**
1. Start MySQL service from Services (Windows)
2. Or run: `net start MySQL80`

### Step 3: Create Database

1. Open MySQL command line or phpMyAdmin
2. Navigate to the database folder:
   ```
   c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\database\
   ```
3. Execute the schema:
   ```bash
   mysql -u root -p < schema.sql
   ```
   Or manually copy and paste the SQL from `schema.sql` into phpMyAdmin

4. Verify database creation:
   ```sql
   SHOW DATABASES;
   USE rp_crm;
   SHOW TABLES;
   SELECT * FROM users;
   ```

### Step 4: Add MySQL Connector

**Option A: System-wide (Recommended)**
1. Download MySQL Connector/J from: https://dev.mysql.com/downloads/connector/j/
2. Extract and copy `mysql-connector-java-x.x.x.jar`
3. Paste into: `C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\`

**Option B: Application-specific**
1. Copy `mysql-connector-java-x.x.x.jar`
2. Paste into: `c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\lib\`

### Step 5: Verify Database Configuration

1. Open: `c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\classes\com\rpcrm\config\DatabaseConfig.java`

2. Verify these settings match your MySQL configuration:
   ```java
   private static final String DB_URL = "jdbc:mysql://localhost:3306/rp_crm?useSSL=false&serverTimezone=UTC";
   private static final String DB_USER = "root";
   private static final String DB_PASSWORD = "";  // Change if you have a password
   ```

3. If you changed the password, update it here.

### Step 6: Compile Java Files (If Needed)

The Java files are already in the correct location. If you need to recompile:

```bash
cd "c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\classes"

javac -cp ".;../lib/*;C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\*" com/rpcrm/config/*.java

javac -cp ".;../lib/*;C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\*" com/rpcrm/model/*.java

javac -cp ".;../lib/*;C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\*" com/rpcrm/dao/*.java

javac -cp ".;../lib/*;C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\*" com/rpcrm/controller/*.java

javac -cp ".;../lib/*;C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\*" com/rpcrm/filter/*.java
```

### Step 7: Start Tomcat Server

**Option A: Using Startup Script**
1. Navigate to: `C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin\`
2. Double-click `startup.bat`
3. A command window will open showing Tomcat logs

**Option B: Using Command Line**
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
startup.bat
```

**Verify Tomcat is Running:**
- Open browser and go to: http://localhost:8080
- You should see the Tomcat welcome page

### Step 8: Access the CRM Application

1. Open your web browser
2. Navigate to: **http://localhost:8080/CRM/**
3. You should see the login page

### Step 9: Login with Test Account

Use one of these test accounts:

| Username   | Password     | Role              |
|------------|--------------|-------------------|
| admin      | admin123     | Admin             |
| admission  | admission123 | Admission Officer |
| staff      | staff123     | Staff             |
| manager    | manager123   | Manager           |

**Recommended:** Start with `admin` / `admin123` for full access.

### Step 10: Test the System

1. **Dashboard**: Verify statistics are displayed
2. **Students**: Try adding, editing, searching students
3. **Applicants**: Add applicant, approve/reject
4. **Alumni**: Add alumni, filter by year
5. **Logout**: Test logout functionality

## Troubleshooting

### Issue: "HTTP Status 404 - Not Found"

**Solution:**
- Verify Tomcat is running
- Check the URL: http://localhost:8080/CRM/ (case-sensitive)
- Ensure the CRM folder exists in webapps
- Check Tomcat logs: `C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out`

### Issue: "Cannot connect to database"

**Solution:**
- Verify MySQL is running
- Check database credentials in `DatabaseConfig.java`
- Ensure `rp_crm` database exists
- Verify MySQL Connector JAR is in lib folder
- Check MySQL port (default: 3306)

### Issue: "ClassNotFoundException: com.mysql.cj.jdbc.Driver"

**Solution:**
- MySQL Connector JAR is missing
- Download and add to Tomcat lib folder
- Restart Tomcat after adding JAR

### Issue: "HTTP Status 500 - Internal Server Error"

**Solution:**
- Check Tomcat logs for stack trace
- Verify all Java files are compiled (.class files exist)
- Check database connection
- Verify web.xml is correct

### Issue: Login fails with correct credentials

**Solution:**
- Verify database has sample users
- Check for extra spaces in username/password
- Verify password in database matches
- Check Tomcat logs for SQL errors

### Issue: Compilation errors

**Solution:**
- Ensure JDK (not just JRE) is installed
- Verify servlet-api.jar is available in Tomcat lib
- Check JAVA_HOME environment variable
- Use correct classpath in javac command

## Viewing Logs

**Tomcat Logs Location:**
```
C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\
```

**Important Log Files:**
- `catalina.out` - Main Tomcat log
- `localhost.YYYY-MM-DD.log` - Application logs
- `catalina.YYYY-MM-DD.log` - Tomcat startup/shutdown

**View Real-time Logs:**
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs"
type catalina.out
```

## Stopping Tomcat

**Option A: Close the Tomcat window**
- Simply close the command window that opened when you started Tomcat

**Option B: Use shutdown script**
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
shutdown.bat
```

## Creating WAR File (Optional)

To create a deployable WAR file:

```bash
cd "c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"
jar -cvf CRM.war *
```

This creates `CRM.war` which can be deployed to any Tomcat server.

## Database Backup

To backup your database:

```bash
mysqldump -u root -p rp_crm > rp_crm_backup.sql
```

To restore:

```bash
mysql -u root -p rp_crm < rp_crm_backup.sql
```

## Performance Tips

1. **Increase Tomcat Memory:**
   Edit `C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin\catalina.bat`
   Add: `set JAVA_OPTS=-Xms512m -Xmx1024m`

2. **Enable Connection Pooling:**
   Consider using HikariCP or Tomcat JDBC Pool for production

3. **Database Indexing:**
   Already implemented on email fields and foreign keys

## Security Checklist

⚠️ **Before Production Deployment:**

- [ ] Change all default passwords
- [ ] Implement password hashing (BCrypt)
- [ ] Enable HTTPS/SSL
- [ ] Add CSRF protection
- [ ] Implement input sanitization
- [ ] Set up proper error pages
- [ ] Configure security headers
- [ ] Disable directory listing
- [ ] Remove test accounts

## Next Steps

1. ✅ System is deployed and running
2. ⏳ Perform comprehensive testing (see TEST_CASES.md)
3. ⏳ Capture screenshots for documentation
4. ⏳ Test all user roles
5. ⏳ Verify all CRUD operations
6. ⏳ Test workflow (applicant approval)
7. ⏳ Prepare final report

## Support

For issues or questions:
- Check `README.md` for detailed documentation
- Review `TEST_CASES.md` for testing procedures
- Check `walkthrough.md` for implementation details
- Review Tomcat logs for errors

## Quick Reference

**Application URL:** http://localhost:8080/CRM/  
**Tomcat Manager:** http://localhost:8080/manager/html  
**phpMyAdmin:** http://localhost/phpmyadmin/ (if using XAMPP)  
**Database Name:** rp_crm  
**Default Port:** 8080 (Tomcat), 3306 (MySQL)

---

**Status:** ✅ Ready for Deployment  
**Last Updated:** 2026-01-29  
**Version:** 1.0
