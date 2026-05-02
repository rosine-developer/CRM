# Running CRM System in IntelliJ IDEA

## ✅ Maven Project Setup Complete!

Your CRM project has been converted to a Maven project and is ready to run in IntelliJ IDEA.

---

## 📁 Project Structure

```
CRM/
├── pom.xml                          ✅ Maven configuration
├── src/
│   └── main/
│       ├── java/
│       │   └── com/rpcrm/
│       │       ├── config/          ✅ DatabaseConfig.java
│       │       ├── controller/      ✅ 7 Servlets
│       │       ├── dao/             ✅ 4 DAOs
│       │       ├── model/           ✅ 4 Models
│       │       └── filter/          ✅ AuthenticationFilter
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml          ✅ Deployment descriptor
│           ├── students/            ✅ Student JSP pages
│           ├── applicants/          ✅ Applicant JSP pages
│           ├── alumni/              ✅ Alumni JSP pages
│           ├── css/                 ✅ Stylesheets
│           ├── js/                  ✅ JavaScript
│           ├── login.jsp            ✅ Login page
│           ├── dashboard.jsp        ✅ Dashboard
│           ├── error-404.jsp        ✅ Error pages
│           └── error-500.jsp
└── database/
    └── schema.sql                   ✅ Database schema
```

---

## 🚀 How to Run in IntelliJ IDEA

### Step 1: Open Project in IntelliJ IDEA

1. **Open IntelliJ IDEA**
2. Click **File** → **Open**
3. Navigate to: `C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM`
4. Select the **CRM** folder
5. Click **OK**
6. IntelliJ will detect the `pom.xml` and import it as a Maven project

### Step 2: Configure Tomcat Server

1. Click **Run** → **Edit Configurations**
2. Click **+** (Add New Configuration)
3. Select **Tomcat Server** → **Local**
   - If you don't see Tomcat, click **+ Add New** and download Tomcat plugin

4. **Configure Tomcat:**
   - **Name:** `Tomcat 9 - CRM`
   - **Application Server:** Click **Configure**
     - **Tomcat Home:** `C:\Program Files\Apache Software Foundation\Tomcat 9.0`
     - Click **OK**
   - **HTTP port:** `8080`
   - **JRE:** Select Java 8 or higher

5. **Deployment Tab:**
   - Click **+** → **Artifact**
   - Select **CRM:war exploded** (or **CRM:war**)
   - **Application context:** `/CRM`
   - Click **OK**

6. Click **Apply** → **OK**

### Step 3: Run the Application

1. Click the **Run** button (green play icon) or press **Shift+F10**
2. IntelliJ will:
   - Build the project with Maven
   - Deploy to Tomcat
   - Start Tomcat server
   - Open browser automatically

3. **Access the application:**
   - URL: `http://localhost:8080/CRM/`
   - Login: `admin` / `admin123`

---

## 🔧 Alternative: Run with Maven Command

If you prefer command line:

```bash
cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"

# Clean and build
mvn clean package

# The WAR file will be created in target/CRM.war
# Deploy it to Tomcat's webapps folder
```

---

## 🗄️ Database Setup (If Not Done)

Before running, ensure database is set up:

1. **Start MySQL** (XAMPP or standalone)

2. **Run setup script:**
   ```bash
   cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\webapps\CRM"
   setup-database.bat
   ```

3. **Or manually import:**
   - Open phpMyAdmin: `http://localhost/phpmyadmin`
   - Import: `database/schema.sql`

---

## 🐛 Troubleshooting in IntelliJ

### Problem: "Cannot resolve symbol" errors

**Solution:**
1. Right-click on `pom.xml`
2. Select **Maven** → **Reload Project**
3. Wait for dependencies to download

### Problem: Tomcat not found

**Solution:**
1. Install Tomcat plugin:
   - **File** → **Settings** → **Plugins**
   - Search for "Tomcat"
   - Install and restart IntelliJ

### Problem: Port 8080 already in use

**Solution:**
1. Stop existing Tomcat:
   ```bash
   cd "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin"
   shutdown.bat
   ```

2. Or change port in Run Configuration

### Problem: Database connection error

**Solution:**
1. Verify MySQL is running: `netstat -ano | findstr :3306`
2. Check `DatabaseConfig.java` credentials
3. Ensure `rp_crm` database exists

---

## ✅ Benefits of Running in IntelliJ

- ✅ **Hot Reload:** Changes to Java files auto-reload
- ✅ **Debugging:** Set breakpoints and debug easily
- ✅ **Code Completion:** IntelliJ provides smart suggestions
- ✅ **Integrated Console:** See logs directly in IDE
- ✅ **Maven Integration:** Automatic dependency management
- ✅ **Database Tools:** Built-in database browser

---

## 📝 Quick Test Checklist

After starting in IntelliJ:

- [ ] Application opens at `http://localhost:8080/CRM/`
- [ ] Login page displays correctly
- [ ] Can login with `admin` / `admin123`
- [ ] Dashboard shows statistics
- [ ] Can navigate to Students, Applicants, Alumni
- [ ] Can add/edit/delete records

---

## 🎯 Next Steps

1. **Open project in IntelliJ IDEA**
2. **Configure Tomcat server**
3. **Run the application**
4. **Test all features**

**Your CRM system is now ready to run professionally in IntelliJ IDEA!** 🎉

---

## 📞 Need Help?

- **IntelliJ Docs:** https://www.jetbrains.com/help/idea/
- **Tomcat Setup:** https://www.jetbrains.com/help/idea/tomcat.html
- **Maven Guide:** https://www.jetbrains.com/help/idea/maven-support.html
