# RP Kigali College CRM System

A comprehensive Customer Relationship Management System for RP Kigali College built with Java, JSP, Servlets, JDBC, MySQL, and Bootstrap.

## Features

- **User Authentication**: Secure login system with role-based access control
- **Student Management**: Complete CRUD operations for student records
- **Applicant Tracking**: Manage applications with approval workflow
- **Alumni Management**: Track alumni with employment status
- **Role-Based Access**: Four user roles (Admin, Admission Officer, Staff, Manager)
- **Responsive Design**: Bootstrap-powered UI that works on all devices

## Technology Stack

- **Backend**: Java, JSP, Servlets, JDBC
- **Database**: MySQL
- **Frontend**: Bootstrap 5, HTML5, CSS3, JavaScript
- **Server**: Apache Tomcat 9.0

## Prerequisites

- JDK 8 or higher
- Apache Tomcat 9.0
- MySQL 5.7 or higher
- MySQL Connector/J (JDBC Driver)

## Installation & Setup

### 1. Database Setup

1. Start MySQL server (XAMPP or standalone)
2. Open MySQL command line or phpMyAdmin
3. Execute the database schema:

```bash
mysql -u root -p < database/schema.sql
```

Or manually run the SQL file located at: `database/schema.sql`

### 2. Configure Database Connection

Edit `WEB-INF/classes/com/rpcrm/config/DatabaseConfig.java` if needed:

```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/rp_crm";
private static final String DB_USER = "root";
private static final String DB_PASSWORD = "";
```

### 3. Add MySQL Connector

Download MySQL Connector/J and place `mysql-connector-java-x.x.x.jar` in:
```
WEB-INF/lib/
```

Or if using system-wide installation, add to Tomcat's `lib` folder.

### 4. Deploy to Tomcat

**Option A: Direct Deployment**
1. Copy the entire `CRM` folder to Tomcat's `webapps` directory
2. Start Tomcat server

**Option B: WAR Deployment**
1. Create WAR file: `jar -cvf CRM.war *` (from CRM directory)
2. Copy `CRM.war` to Tomcat's `webapps` directory
3. Tomcat will auto-deploy

### 5. Access the Application

Open your browser and navigate to:
```
http://localhost:8080/CRM/
```

## Default Test Accounts

| Username   | Password       | Role              |
|------------|----------------|-------------------|
| admin      | admin123       | Admin             |
| admission  | admission123   | Admission Officer |
| staff      | staff123       | Staff             |
| manager    | manager123     | Manager           |

## Project Structure

```
CRM/
├── WEB-INF/
│   ├── classes/
│   │   └── com/rpcrm/
│   │       ├── config/          # Database configuration
│   │       ├── model/           # JavaBeans (User, Student, Applicant, Alumni)
│   │       ├── dao/             # Data Access Objects
│   │       ├── controller/      # Servlets
│   │       └── filter/          # Authentication filters
│   ├── lib/                     # JAR dependencies
│   └── web.xml                  # Deployment descriptor
├── students/                    # Student JSP pages
├── applicants/                  # Applicant JSP pages
├── alumni/                      # Alumni JSP pages
├── css/                         # Stylesheets
├── js/                          # JavaScript files
├── database/                    # SQL schema
├── login.jsp                    # Login page
├── dashboard.jsp                # Main dashboard
└── README.md                    # This file
```

## User Roles & Permissions

### Admin
- Full access to all modules
- CRUD operations on students, applicants, and alumni
- Approve/reject applicants
- Manage users

### Admission Officer
- View and manage applicants
- Approve/reject applications
- Add new applicants

### Staff
- View student records
- Search students

### Manager
- View alumni records
- Access reports and statistics

## Features by Module

### Student Management
- Add new students
- Edit student information
- Delete students
- Search students by name, email, or program
- Track enrollment status

### Applicant Management
- Submit new applications
- Review pending applications
- Approve or reject applicants
- Filter by status (Pending, Approved, Rejected)
- Track application dates

### Alumni Management
- Register alumni
- Track graduation year
- Monitor employment status
- Record current employer
- Filter by graduation year

## Database Schema

The system uses a normalized database (3NF) with the following tables:

- **users**: Authentication and role management
- **students**: Student records and academic information
- **applicants**: Application tracking with workflow
- **alumni**: Alumni records with career tracking

All tables include proper foreign key relationships and indexes for performance.

## Troubleshooting

### Database Connection Issues
- Verify MySQL is running
- Check database credentials in `DatabaseConfig.java`
- Ensure `rp_crm` database exists
- Verify MySQL Connector JAR is in classpath

### 404 Errors
- Check Tomcat is running
- Verify deployment path: `http://localhost:8080/CRM/`
- Check `web.xml` servlet mappings

### Login Issues
- Verify database has sample users
- Check credentials (username/password)
- Clear browser cache and cookies

### Compilation Errors
- Ensure JDK version compatibility
- Verify all Java files are in correct package structure
- Check servlet-api.jar is available

## Development

### Compiling Java Files

From the CRM directory:

```bash
javac -d WEB-INF/classes -cp "WEB-INF/lib/*;%CATALINA_HOME%/lib/*" WEB-INF/classes/com/rpcrm/**/*.java
```

### Creating WAR File

```bash
jar -cvf CRM.war *
```

## Security Notes

⚠️ **For Academic/Development Use Only**

- Passwords are stored in plain text (not suitable for production)
- No HTTPS enforcement
- Basic session management
- For production, implement:
  - Password hashing (BCrypt)
  - HTTPS/SSL
  - CSRF protection
  - Input sanitization
  - Prepared statements (already implemented)

## Future Enhancements

- Email notifications
- Report generation (PDF/Excel)
- Advanced search filters
- Pagination for large datasets
- Password reset functionality
- User profile management
- Audit logging

## License

This project is developed for educational purposes at RP Kigali College.

## Support

For issues or questions, contact:
- RP Kigali College IT Department
- Email: support@rpkigali.ac.rw

## Contributors

Developed as part of the Web Development course at RP Kigali College.

---

**RP Kigali College** - Excellence in Education
