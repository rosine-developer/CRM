# Department Authentication System - Setup Guide

## Overview
This system implements a **multi-level authentication** for the RP Kigali CRM:

1. **Staff Login** - Staff members log into the main CRM system
2. **Department Dashboard** - View all available departments
3. **Department Authentication** - Login or register for specific department access
4. **Department Students** - View students filtered by department

## Database Setup

### Step 1: Run the Department Schema Script
You need to execute the SQL script to create the necessary database tables.

**Option A: Using the batch file**
```bash
cd "c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"
setup-departments.bat
```

**Option B: Using MySQL command line**
```bash
mysql -u root -p
```
Then at the MySQL prompt:
```sql
source c:/Program Files/Apache Software Foundation/Tomcat 9.0/webapps/CRM/database/departments_schema.sql
```

**Option C: Using MySQL Workbench**
1. Open MySQL Workbench
2. Connect to your database
3. Open the file `database/departments_schema.sql`
4. Execute the script

### What the Script Creates:
- **departments** table - Stores department information (CS, BA, CE, etc.)
- **department_users** table - Stores department-specific user accounts
- **Updates students** table - Adds department_id foreign key
- **Sample data** - 5 departments and test users for each

## Test Accounts

### Main Staff Login (existing):
- Username: `staff`
- Password: `staff123`

### Department Access (new):
Each department has a test account:
- **Computer Science**: `cs_admin` / `cs123`
- **Business Administration**: `ba_admin` / `ba123`
- **Civil Engineering**: `ce_admin` / `ce123`
- **Nursing**: `nur_admin` / `nur123`
- **Electrical Engineering**: `ee_admin` / `ee123`

## Usage Flow

### For Staff Members:
1. **Login** at `/CRM/login.jsp` with staff credentials
2. **Navigate** to the Dashboard and click "Departments"
3. **Select** a department from the department dashboard
4. **Authenticate** - Either:
   - Login with an existing department account
   - Register a new account for that department
5. **View Students** - See students filtered by the selected department

### URLs:
- Main Login: `http://localhost:8080/CRM/login.jsp`
- Dashboard: `http://localhost:8080/CRM/dashboard`
- Departments: `http://localhost:8080/CRM/departments`
- Department Auth: `http://localhost:8080/CRM/department-auth?deptId=[ID]`
- Department Students: `http://localhost:8080/CRM/department-students?deptId=[ID]`

## Features

### Department Dashboard
- Displays all available departments
- Shows student count for each department
- Beautiful gradient cards for each department
- Direct access buttons

### Department Authentication
- **Login Tab**: For existing department users
- **Register Tab**: For new users to create department accounts
- Dual-mode authentication form
- Email and username validation

### Department Students View
- Filtered student list by department
- Real-time search functionality
- Statistics overview
- Year and status badges
- Professional card-based layout

## Restart Tomcat

After setting up the database, restart Tomcat:

```bash
cd "c:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"
restart-tomcat.bat
```

Or manually:
1. Stop Tomcat from the Tomcat service manager or task manager
2. Start Tomcat again

## Troubleshooting

### Database Connection Issues
- Ensure MySQL is running
- Check database credentials in `DatabaseConfig.java`
- Verify the `rp_crm` database exists

### 404 Errors
- Ensure all servlets are compiled
- Check that Tomcat has been restarted
- Verify the context path is `/CRM`

### Students Not Showing
- Ensure the database script ran successfully
- Check that students have been assigned department_ids
- Verify you're logged into the correct department

## File Structure

```
CRM/
├── database/
│   ├── schema.sql                      # Original schema
│   └── departments_schema.sql           # New department schema
├── departments/
│   ├── dashboard.jsp                    # Department selection page
│   ├── auth.jsp                         # Login/Register page
│   └── students.jsp                     # Department students view
├── src/main/java/com/rpcrm/
│   ├── model/
│   │   ├── Department.java              # Department model
│   │   └── DepartmentUser.java          # Department user model
│   ├── dao/
│   │   ├── DepartmentDAO.java           # Department data access
│   │   ├── DepartmentUserDAO.java       # Department user data access
│   │   └── StudentDAO.java (updated)    # Added getStudentsByDepartment()
│   └── controller/
│       ├── DepartmentDashboardServlet.java
│       ├── DepartmentAuthServlet.java
│       └── DepartmentStudentsServlet.java
└── setup-departments.bat                # Database setup script
```

## Next Steps

1. Run the database setup script
2. Restart Tomcat
3. Login as staff (`staff`/`staff123`)
4. Click on "Departments" in the navigation
5. Select a department
6. Test both login and registration
7. View department-specific students

Enjoy your new multi-level authentication system! 🎉
