# Quick Test Instructions

## Test Database Connection

1. **Open your browser**
2. **Navigate to:** `http://localhost:8080/CRM/test-db`
3. **Expected Result:**
   - ✅ Green success message
   - ✅ Database connection details
   - ✅ Table with 4 tables and record counts
   - ✅ List of test user accounts

## If Still Getting 404

The application needs to reload. Try one of these:

### Option 1: Wait for Auto-Reload (30 seconds)
Tomcat should automatically detect the web.xml change and reload the app.

### Option 2: Manual Reload via Tomcat Manager
1. Go to: `http://localhost:8080/manager/html`
2. Find "CRM" application
3. Click "Reload"

### Option 3: Restart Tomcat
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
shutdown.bat
startup.bat
```

### Option 4: Touch the web.xml
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"
copy /b WEB-INF\web.xml +,,
```

## Alternative: Test Login Instead

If test-db still doesn't work, you can test the main application:

1. Go to: `http://localhost:8080/CRM/`
2. Login with: `admin` / `admin123`
3. You should see the dashboard with statistics

The database is already set up and working - the test servlet is just a convenience tool!
