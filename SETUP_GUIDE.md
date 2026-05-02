# 🚀 CRM System - Database Setup & Deployment Guide

## Quick Start (5 Minutes)

### Step 1: Start MySQL Server

**If using XAMPP:**
1. Open XAMPP Control Panel
2. Click **Start** next to MySQL
3. Wait for green indicator

**If using standalone MySQL:**
1. Open Services (Windows + R → `services.msc`)
2. Find "MySQL" service
3. Right-click → Start

### Step 2: Create Database

**Option A: Using phpMyAdmin (Recommended)**
1. Open browser: `http://localhost/phpmyadmin`
2. Click **Import** tab
3. Click **Choose File**
4. Navigate to: `C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\database\schema.sql`
5. Click **Go** button
6. ✅ Success! Database `rp_crm` created with sample data

**Option B: Using MySQL Command Line**
```bash
# Open Command Prompt
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\database"

# Login to MySQL
mysql -u root -p

# Execute schema (when prompted, press Enter if no password)
source schema.sql

# Verify database created
SHOW DATABASES;
USE rp_crm;
SHOW TABLES;
```

### Step 3: Start Tomcat Server

**Option A: Using Startup Script**
```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
startup.bat
```

**Option B: Using Windows Services**
1. Open Services (Windows + R → `services.msc`)
2. Find "Apache Tomcat"
3. Right-click → Start

### Step 4: Test Database Connection

1. Open browser
2. Navigate to: `http://localhost:8080/CRM/test-db`
3. ✅ You should see:
   - Green success message
   - Database tables with record counts
   - Test user accounts listed

### Step 5: Login to CRM System

1. Navigate to: `http://localhost:8080/CRM/`
2. Use test credentials:

| Username   | Password       | Role              |
|------------|----------------|-------------------|
| admin      | admin123       | Admin             |
| admission  | admission123   | Admission Officer |
| staff      | staff123       | Staff             |
| manager    | manager123     | Manager           |

---

## 🎯 What You Can Do Now

### As Admin (Full Access)
- ✅ Manage Students (Add, Edit, Delete, View)
- ✅ Manage Applicants (Add, Approve, Reject)
- ✅ Manage Alumni (Add, Edit, View)
- ✅ Access all modules

### As Admission Officer
- ✅ Add new applicants
- ✅ Review and approve/reject applications
- ✅ View applicant statistics

### As Staff
- ✅ View student records
- ✅ Search students
- ✅ View student details

### As Manager
- ✅ View alumni records
- ✅ Track employment status
- ✅ Filter by graduation year

---

## 🔧 Troubleshooting

### Problem: "Cannot connect to database"

**Solution:**
1. Verify MySQL is running:
   ```bash
   # Check if MySQL is running
   netstat -ano | findstr :3306
   ```
2. Check database exists:
   - Open phpMyAdmin
   - Look for `rp_crm` database
   - If missing, run schema.sql again

3. Verify credentials in `DatabaseConfig.java`:
   - Default: username=`root`, password=`` (empty)
   - If your MySQL has a password, update the file

### Problem: "404 - Not Found"

**Solution:**
1. Verify Tomcat is running:
   - Open: `http://localhost:8080`
   - Should see Tomcat welcome page

2. Check deployment:
   ```bash
   dir "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"
   ```
   - Should see WEB-INF, login.jsp, etc.

3. Correct URL format:
   - ✅ `http://localhost:8080/CRM/`
   - ❌ `http://localhost:8080/CRM/login`

### Problem: "ClassNotFoundException: com.mysql.cj.jdbc.Driver"

**Solution:**
1. Verify MySQL Connector JAR exists:
   ```bash
   dir "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM\WEB-INF\lib"
   ```
   - Should see: `mysql-connector-j-8.0.33.jar`

2. If missing, download from:
   - https://dev.mysql.com/downloads/connector/j/
   - Place in `WEB-INF\lib\` folder

3. Restart Tomcat

### Problem: "500 - Internal Server Error"

**Solution:**
1. Check Tomcat logs:
   ```bash
   type "C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out"
   ```

2. Common causes:
   - Database not created → Run schema.sql
   - MySQL not running → Start MySQL
   - Wrong database credentials → Check DatabaseConfig.java

---

## 📊 Database Schema

The system uses 4 main tables:

### 1. users
- Stores authentication credentials
- Fields: user_id, username, password, email, role
- 4 test accounts pre-loaded

### 2. students
- Student records and academic info
- Fields: student_id, name, email, phone, program, year, enrollment_date, status
- 5 sample students pre-loaded

### 3. applicants
- Application tracking with workflow
- Fields: applicant_id, name, email, phone, program, status, application_date
- 4 sample applicants pre-loaded

### 4. alumni
- Alumni records with career tracking
- Fields: alumni_id, name, email, phone, program, graduation_year, job_status, current_employer
- 4 sample alumni pre-loaded

---

## 🎓 Testing Checklist

- [ ] Database connection test passes (`/test-db`)
- [ ] Login with admin account works
- [ ] Dashboard displays correctly
- [ ] Can add a new student
- [ ] Can edit a student
- [ ] Can delete a student
- [ ] Can add a new applicant
- [ ] Can approve/reject applicant
- [ ] Can add alumni
- [ ] Role-based access works (staff can't access alumni)
- [ ] Logout works correctly

---

## 📁 Project Structure

```
CRM/
├── WEB-INF/
│   ├── classes/
│   │   └── com/rpcrm/
│   │       ├── config/          ✅ DatabaseConfig.class
│   │       ├── model/           ✅ 4 model classes
│   │       ├── dao/             ✅ 4 DAO classes
│   │       ├── controller/      ✅ 7 servlet classes
│   │       └── filter/          ✅ AuthenticationFilter.class
│   ├── lib/
│   │   └── mysql-connector-j-8.0.33.jar  ✅ Downloaded
│   └── web.xml                  ✅ Configured
├── students/                    ✅ 3 JSP pages
├── applicants/                  ✅ 2 JSP pages
├── alumni/                      ✅ 2 JSP pages
├── css/styles.css               ✅ Exists
├── js/script.js                 ✅ Exists
├── database/schema.sql          ✅ Ready to execute
├── login.jsp                    ✅ Created
├── dashboard.jsp                ✅ Created
├── error-404.jsp                ✅ Created
├── error-500.jsp                ✅ Created
└── README.md                    ✅ Documentation
```

---

## ✅ System Status

**All Components Ready:**
- ✅ Java classes compiled
- ✅ JSP pages created
- ✅ MySQL Connector JAR installed
- ✅ Error pages created
- ✅ Database schema ready
- ✅ Test servlet available

**Next Steps:**
1. Start MySQL
2. Execute schema.sql
3. Start Tomcat
4. Test at: `http://localhost:8080/CRM/test-db`
5. Login at: `http://localhost:8080/CRM/`

---

## 🆘 Need Help?

**Check Logs:**
- Tomcat: `C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out`
- MySQL: Check XAMPP logs or MySQL error log

**Common URLs:**
- Application: `http://localhost:8080/CRM/`
- DB Test: `http://localhost:8080/CRM/test-db`
- phpMyAdmin: `http://localhost/phpmyadmin`
- Tomcat Manager: `http://localhost:8080/manager`

**Quick Commands:**
```bash
# Start Tomcat
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
startup.bat

# Stop Tomcat
shutdown.bat

# View Tomcat logs
type "C:\Program Files\Apache Software Foundation\Tomcat 9.0\logs\catalina.out"
```

---

**🎉 Your CRM System is Ready to Use!**
