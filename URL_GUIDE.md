# 🚨 IMPORTANT: Correct URLs for CRM System

## ❌ WRONG URL (You're Using This):
```
http://localhost:8080/CRM/login
```
**This is a SERVLET endpoint** - it only accepts POST requests from the login form!

---

## ✅ CORRECT URLs (Use These Instead):

### Option 1: Root URL (Recommended)
```
http://localhost:8080/CRM/
```
**Note the trailing slash!** This will automatically show login.jsp

### Option 2: Direct to Login Page
```
http://localhost:8080/CRM/login.jsp
```
**Note the .jsp extension!**

---

## 📖 Understanding the URLs

| URL | Type | Purpose | Works in Browser? |
|-----|------|---------|-------------------|
| `/CRM/` | Directory | Shows welcome file (login.jsp) | ✅ YES |
| `/CRM/login.jsp` | JSP Page | Login form | ✅ YES |
| `/CRM/login` | Servlet | Processes login POST request | ❌ NO (404 for GET) |
| `/CRM/dashboard` | Servlet | Shows dashboard after login | ❌ NO (needs session) |

---

## 🎯 Step-by-Step Instructions

### 1. Open Your Browser
- Chrome, Firefox, or Edge

### 2. Type This Exact URL:
```
http://localhost:8080/CRM/
```
**IMPORTANT:** Include the trailing slash `/`

### 3. Press Enter

### 4. You Should See:
- A login page with purple gradient background
- "RP Kigali College" heading
- "Customer Relationship Management System" subtitle
- Username and Password fields
- Login button
- Test account information at the bottom

### 5. If You Still Get 404:
Try this URL instead:
```
http://localhost:8080/CRM/login.jsp
```

---

## 🔍 Troubleshooting

### If You See 404 Error:

**Check 1: Is Tomcat Running?**
- Look for Tomcat command window
- Or check: http://localhost:8080
- You should see Tomcat welcome page

**Check 2: Did You Restart Tomcat?**
- After compilation, you MUST restart Tomcat
- Close Tomcat window and run `startup.bat` again

**Check 3: Correct URL?**
- ✅ Use: `http://localhost:8080/CRM/`
- ❌ Not: `http://localhost:8080/CRM/login`

**Check 4: Case Sensitive**
- Use `CRM` in uppercase (as shown)

---

## 📝 URL Flow Explained

```
1. Browser → http://localhost:8080/CRM/
   ↓
2. Tomcat reads web.xml
   ↓
3. Finds <welcome-file>login.jsp</welcome-file>
   ↓
4. Shows login.jsp page
   ↓
5. User enters credentials and clicks Login
   ↓
6. Form submits POST to /CRM/login (servlet)
   ↓
7. LoginServlet validates credentials
   ↓
8. Redirects to /CRM/dashboard (servlet)
   ↓
9. DashboardServlet shows dashboard.jsp
```

---

## 🎨 What You Should See

When you access `http://localhost:8080/CRM/`, you should see:

```
╔════════════════════════════════════════╗
║   [Purple Gradient Background]         ║
║                                        ║
║   ┌──────────────────────────────┐    ║
║   │  RP Kigali College           │    ║
║   │  Customer Relationship       │    ║
║   │  Management System           │    ║
║   │                              │    ║
║   │  Username: [_____________]   │    ║
║   │  Password: [_____________]   │    ║
║   │                              │    ║
║   │      [Login Button]          │    ║
║   │                              │    ║
║   │  Test Accounts:              │    ║
║   │  Admin: admin/admin123       │    ║
║   └──────────────────────────────┘    ║
╚════════════════════════════════════════╝
```

---

## ✅ Quick Copy-Paste

**Copy this URL and paste in your browser:**
```
http://localhost:8080/CRM/
```

**Then login with:**
- Username: `admin`
- Password: `admin123`

---

**Last Updated:** 2026-02-11  
**Status:** ✅ System Ready - Use Correct URL
