# Test Cases - RP Kigali CRM System

## 1. Authentication Testing

### Test Case 1.1: Valid Login - Admin
| Field | Value |
|-------|-------|
| **Test ID** | TC-AUTH-001 |
| **Test Description** | Login with valid admin credentials |
| **Preconditions** | Database contains admin user |
| **Test Steps** | 1. Navigate to login page<br>2. Enter username: "admin"<br>3. Enter password: "admin123"<br>4. Click Login button |
| **Expected Result** | User is redirected to dashboard with admin privileges |
| **Actual Result** | *(To be filled during testing)* |
| **Status** | *(Pass/Fail)* |
| **Screenshot** | *(Attach screenshot)* |

### Test Case 1.2: Invalid Login
| Field | Value |
|-------|-------|
| **Test ID** | TC-AUTH-002 |
| **Test Description** | Login with invalid credentials |
| **Test Steps** | 1. Navigate to login page<br>2. Enter username: "wronguser"<br>3. Enter password: "wrongpass"<br>4. Click Login button |
| **Expected Result** | Error message: "Invalid username or password" |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |
| **Screenshot** | *(Attach screenshot)* |

### Test Case 1.3: Session Persistence
| Field | Value |
|-------|-------|
| **Test ID** | TC-AUTH-003 |
| **Test Description** | Verify session remains active during navigation |
| **Test Steps** | 1. Login successfully<br>2. Navigate to Students page<br>3. Navigate to Applicants page<br>4. Check session status |
| **Expected Result** | User remains logged in across all pages |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 1.4: Logout Functionality
| Field | Value |
|-------|-------|
| **Test ID** | TC-AUTH-004 |
| **Test Description** | Verify logout terminates session |
| **Test Steps** | 1. Login successfully<br>2. Click Logout<br>3. Try to access dashboard directly |
| **Expected Result** | Session is terminated, redirected to login page |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

---

## 2. Student Management Testing

### Test Case 2.1: Add New Student
| Field | Value |
|-------|-------|
| **Test ID** | TC-STU-001 |
| **Test Description** | Add a new student with valid data |
| **Preconditions** | Logged in as Admin |
| **Test Steps** | 1. Navigate to Students page<br>2. Click "Add New Student"<br>3. Fill all required fields<br>4. Click "Add Student" |
| **Expected Result** | Student is added successfully, appears in student list |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |
| **Screenshot** | *(Attach screenshot)* |

### Test Case 2.2: Duplicate Email Prevention
| Field | Value |
|-------|-------|
| **Test ID** | TC-STU-002 |
| **Test Description** | Attempt to add student with existing email |
| **Test Steps** | 1. Try to add student with email that already exists<br>2. Submit form |
| **Expected Result** | Error message: "Email already exists" |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 2.3: Edit Student
| Field | Value |
|-------|-------|
| **Test ID** | TC-STU-003 |
| **Test Description** | Update existing student information |
| **Test Steps** | 1. Click Edit on a student<br>2. Modify fields<br>3. Click Update |
| **Expected Result** | Student information is updated successfully |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 2.4: Delete Student
| Field | Value |
|-------|-------|
| **Test ID** | TC-STU-004 |
| **Test Description** | Delete a student record |
| **Test Steps** | 1. Click Delete on a student<br>2. Confirm deletion |
| **Expected Result** | Student is removed from database and list |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 2.5: Search Students
| Field | Value |
|-------|-------|
| **Test ID** | TC-STU-005 |
| **Test Description** | Search for students by keyword |
| **Test Steps** | 1. Enter search keyword<br>2. Click Search |
| **Expected Result** | Matching students are displayed |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

---

## 3. Applicant Management Testing

### Test Case 3.1: Add Applicant
| Field | Value |
|-------|-------|
| **Test ID** | TC-APP-001 |
| **Test Description** | Submit new application |
| **Preconditions** | Logged in as Admin or Admission Officer |
| **Test Steps** | 1. Navigate to Applicants<br>2. Click "Add Applicant"<br>3. Fill form<br>4. Submit |
| **Expected Result** | Applicant added with "Pending" status |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 3.2: Approve Applicant
| Field | Value |
|-------|-------|
| **Test ID** | TC-APP-002 |
| **Test Description** | Approve a pending applicant |
| **Test Steps** | 1. Find pending applicant<br>2. Click Approve button |
| **Expected Result** | Status changes to "Approved", reviewer recorded |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 3.3: Reject Applicant
| Field | Value |
|-------|-------|
| **Test ID** | TC-APP-003 |
| **Test Description** | Reject a pending applicant |
| **Test Steps** | 1. Find pending applicant<br>2. Click Reject button |
| **Expected Result** | Status changes to "Rejected" |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 3.4: Filter by Status
| Field | Value |
|-------|-------|
| **Test ID** | TC-APP-004 |
| **Test Description** | Filter applicants by status |
| **Test Steps** | 1. Select status from dropdown<br>2. View filtered results |
| **Expected Result** | Only applicants with selected status are shown |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

---

## 4. Alumni Management Testing

### Test Case 4.1: Add Alumni
| Field | Value |
|-------|-------|
| **Test ID** | TC-ALU-001 |
| **Test Description** | Register new alumni |
| **Preconditions** | Logged in as Admin |
| **Test Steps** | 1. Navigate to Alumni<br>2. Click "Add Alumni"<br>3. Fill form<br>4. Submit |
| **Expected Result** | Alumni is added successfully |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 4.2: Update Employment Status
| Field | Value |
|-------|-------|
| **Test ID** | TC-ALU-002 |
| **Test Description** | Update alumni job status |
| **Test Steps** | 1. Edit alumni record<br>2. Change job status<br>3. Update |
| **Expected Result** | Job status is updated |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 4.3: Filter by Year
| Field | Value |
|-------|-------|
| **Test ID** | TC-ALU-003 |
| **Test Description** | Filter alumni by graduation year |
| **Test Steps** | 1. Enter year in filter<br>2. Click Filter |
| **Expected Result** | Only alumni from that year are shown |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

---

## 5. Role-Based Access Control Testing

### Test Case 5.1: Admin Full Access
| Field | Value |
|-------|-------|
| **Test ID** | TC-RBAC-001 |
| **Test Description** | Verify admin has access to all modules |
| **Test Steps** | 1. Login as admin<br>2. Access Students, Applicants, Alumni |
| **Expected Result** | All modules accessible with full CRUD permissions |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 5.2: Staff Limited Access
| Field | Value |
|-------|-------|
| **Test ID** | TC-RBAC-002 |
| **Test Description** | Verify staff has view-only access to students |
| **Test Steps** | 1. Login as staff<br>2. Try to edit/delete student |
| **Expected Result** | Edit/Delete buttons not visible or disabled |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 5.3: Admission Officer Access
| Field | Value |
|-------|-------|
| **Test ID** | TC-RBAC-003 |
| **Test Description** | Verify admission officer can manage applicants |
| **Test Steps** | 1. Login as admission officer<br>2. Access Applicants module |
| **Expected Result** | Can approve/reject applicants |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

---

## 6. Validation Testing

### Test Case 6.1: Email Validation
| Field | Value |
|-------|-------|
| **Test ID** | TC-VAL-001 |
| **Test Description** | Test email format validation |
| **Test Steps** | 1. Enter invalid email (e.g., "notanemail")<br>2. Submit form |
| **Expected Result** | Error message: "Invalid email format" |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 6.2: Required Fields
| Field | Value |
|-------|-------|
| **Test ID** | TC-VAL-002 |
| **Test Description** | Test required field validation |
| **Test Steps** | 1. Leave required fields empty<br>2. Submit form |
| **Expected Result** | Form submission blocked, error messages shown |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

### Test Case 6.3: Year Validation
| Field | Value |
|-------|-------|
| **Test ID** | TC-VAL-003 |
| **Test Description** | Test student year validation (1-4) |
| **Test Steps** | 1. Enter year outside 1-4 range<br>2. Submit |
| **Expected Result** | Error message displayed |
| **Actual Result** | *(To be filled)* |
| **Status** | *(Pass/Fail)* |

---

## Test Summary

| Module | Total Tests | Passed | Failed | Pending |
|--------|-------------|--------|--------|---------|
| Authentication | 4 | - | - | 4 |
| Student Management | 5 | - | - | 5 |
| Applicant Management | 4 | - | - | 4 |
| Alumni Management | 3 | - | - | 3 |
| RBAC | 3 | - | - | 3 |
| Validation | 3 | - | - | 3 |
| **TOTAL** | **22** | **0** | **0** | **22** |

---

## Notes

- All screenshots should be saved in `documentation/screenshots/` folder
- Name screenshots as: `TC-XXX-YYY_description.png`
- Update test results after each test execution
- Report any bugs found during testing

## Test Environment

- **OS**: Windows 10/11
- **Browser**: Chrome/Firefox (latest version)
- **Server**: Apache Tomcat 9.0
- **Database**: MySQL 8.0
- **Java Version**: JDK 8+

---

**Tested By**: ________________  
**Date**: ________________  
**Signature**: ________________
