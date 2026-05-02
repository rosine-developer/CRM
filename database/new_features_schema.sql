-- RP Kigali College CRM - New Features Schema
-- Adds: Communications, Complaints, Courses, Attendance, Fees
-- Run this AFTER the main schema.sql and departments_schema.sql

USE rp_crm;

-- ============================================
-- 1. COMMUNICATION SYSTEM
-- ============================================
CREATE TABLE IF NOT EXISTS communications (
    comm_id INT PRIMARY KEY AUTO_INCREMENT,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    comm_type ENUM('Exam', 'Fee', 'Event', 'General', 'Urgent') DEFAULT 'General',
    target_audience ENUM('All Students', 'Specific Student', 'Department', 'Year') DEFAULT 'All Students',
    target_id INT NULL,
    sent_by INT,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Draft', 'Sent', 'Scheduled') DEFAULT 'Sent',
    FOREIGN KEY (sent_by) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_comm_type (comm_type),
    INDEX idx_sent_at (sent_at),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- 2. STUDENT SUPPORT & COMPLAINTS
-- ============================================
CREATE TABLE IF NOT EXISTS complaints (
    complaint_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    category ENUM('IT', 'Hostel', 'Academic', 'Financial', 'Library', 'Other') NOT NULL,
    subject VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    priority ENUM('Low', 'Medium', 'High', 'Critical') DEFAULT 'Medium',
    status ENUM('Open', 'In Progress', 'Resolved', 'Closed') DEFAULT 'Open',
    assigned_to INT NULL,
    resolution TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (assigned_to) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_student_id (student_id),
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_priority (priority)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- 3. COURSE & ATTENDANCE TRACKING
-- ============================================
CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(150) NOT NULL,
    department_id INT NULL,
    credits INT DEFAULT 3,
    semester ENUM('Semester 1', 'Semester 2', 'Summer') DEFAULT 'Semester 1',
    academic_year VARCHAR(10) NOT NULL,
    instructor VARCHAR(100),
    max_students INT DEFAULT 50,
    status ENUM('Active', 'Inactive') DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE SET NULL,
    INDEX idx_course_code (course_code),
    INDEX idx_department_id (department_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS student_courses (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_date DATE NOT NULL,
    grade VARCHAR(5) NULL,
    status ENUM('Enrolled', 'Completed', 'Dropped', 'Failed') DEFAULT 'Enrolled',
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id),
    INDEX idx_student_id (student_id),
    INDEX idx_course_id (course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late', 'Excused') DEFAULT 'Present',
    remarks VARCHAR(200),
    recorded_by INT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (recorded_by) REFERENCES users(user_id) ON DELETE SET NULL,
    UNIQUE KEY unique_attendance (student_id, course_id, attendance_date),
    INDEX idx_student_id (student_id),
    INDEX idx_course_id (course_id),
    INDEX idx_date (attendance_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- 4. FEE MANAGEMENT
-- ============================================
CREATE TABLE IF NOT EXISTS fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    fee_type ENUM('Tuition', 'Hostel', 'Library', 'Lab', 'Exam', 'Other') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    due_date DATE NOT NULL,
    paid_amount DECIMAL(10,2) DEFAULT 0.00,
    payment_date DATE NULL,
    payment_status ENUM('Pending', 'Partial', 'Paid', 'Overdue') DEFAULT 'Pending',
    academic_year VARCHAR(10) NOT NULL,
    semester ENUM('Semester 1', 'Semester 2', 'Summer') DEFAULT 'Semester 1',
    remarks VARCHAR(200),
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_student_id (student_id),
    INDEX idx_fee_type (fee_type),
    INDEX idx_payment_status (payment_status),
    INDEX idx_due_date (due_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- SAMPLE DATA
-- ============================================

-- Sample Communications
INSERT INTO communications (subject, message, comm_type, target_audience, sent_by) VALUES
('Exam Schedule Released', 'Dear students, the final exam schedule for Semester 1 has been released. Please check the notice board for details.', 'Exam', 'All Students', 1),
('Fee Payment Reminder', 'This is a reminder that tuition fees for Semester 2 are due by March 30, 2026. Please make your payments on time.', 'Fee', 'All Students', 1),
('Career Fair 2026', 'RP Kigali College is hosting a Career Fair on April 15, 2026. All students and alumni are welcome to attend.', 'Event', 'All Students', 1),
('Wi-Fi Maintenance Notice', 'The campus Wi-Fi will undergo maintenance on March 20, 2026, from 10 PM to 6 AM. We apologize for the inconvenience.', 'General', 'All Students', 1);

-- Sample Courses
INSERT INTO courses (course_code, course_name, department_id, credits, semester, academic_year, instructor) VALUES
('CS101', 'Introduction to Programming', 1, 4, 'Semester 1', '2025-2026', 'Dr. Jean Baptiste'),
('CS201', 'Data Structures & Algorithms', 1, 3, 'Semester 1', '2025-2026', 'Prof. Alice Mukiza'),
('CS301', 'Database Systems', 1, 3, 'Semester 2', '2025-2026', 'Dr. Patrick Habimana'),
('BA101', 'Principles of Management', 2, 3, 'Semester 1', '2025-2026', 'Prof. Marie Claire'),
('BA201', 'Financial Accounting', 2, 4, 'Semester 1', '2025-2026', 'Dr. Emmanuel Ndayisaba'),
('CE101', 'Engineering Mechanics', 3, 4, 'Semester 1', '2025-2026', 'Prof. Gilbert Uwimana'),
('NUR101', 'Fundamentals of Nursing', 4, 4, 'Semester 1', '2025-2026', 'Dr. Grace Ingabire'),
('EE101', 'Circuit Analysis', 5, 3, 'Semester 1', '2025-2026', 'Prof. Eric Mugisha');

-- Sample Student Course Enrollments
INSERT INTO student_courses (student_id, course_id, enrolled_date, status) VALUES
(1, 1, '2025-09-01', 'Completed'),
(1, 2, '2025-09-01', 'Enrolled'),
(1, 3, '2026-02-01', 'Enrolled'),
(2, 4, '2025-09-01', 'Enrolled'),
(2, 5, '2025-09-01', 'Enrolled'),
(3, 6, '2025-09-01', 'Enrolled'),
(4, 7, '2025-09-01', 'Enrolled'),
(5, 1, '2025-09-01', 'Completed'),
(5, 2, '2025-09-01', 'Enrolled');

-- Sample Complaints
INSERT INTO complaints (student_id, category, subject, description, priority, status) VALUES
(1, 'IT', 'Wi-Fi Not Working in Block B', 'The Wi-Fi connection in Block B has been down for 2 days. Unable to access online resources.', 'High', 'Open'),
(2, 'Hostel', 'Water Shortage in Room 205', 'There has been no water in room 205 since yesterday morning.', 'Critical', 'In Progress'),
(3, 'Academic', 'Missing Grades for CS101', 'My grades for CS101 final exam are not showing in the system.', 'Medium', 'Resolved'),
(4, 'Financial', 'Fee Payment Not Reflected', 'I paid my tuition fee last week but it is still showing as unpaid.', 'High', 'Open'),
(5, 'Library', 'Book Reservation Issue', 'Unable to reserve books online through the library system.', 'Low', 'Closed');

-- Sample Fees
INSERT INTO fees (student_id, fee_type, amount, due_date, paid_amount, payment_date, payment_status, academic_year, semester) VALUES
(1, 'Tuition', 500000.00, '2026-03-30', 500000.00, '2026-03-15', 'Paid', '2025-2026', 'Semester 2'),
(1, 'Library', 20000.00, '2026-03-30', 0.00, NULL, 'Pending', '2025-2026', 'Semester 2'),
(2, 'Tuition', 500000.00, '2026-03-30', 250000.00, '2026-03-10', 'Partial', '2025-2026', 'Semester 2'),
(2, 'Hostel', 150000.00, '2026-03-30', 150000.00, '2026-03-10', 'Paid', '2025-2026', 'Semester 2'),
(3, 'Tuition', 600000.00, '2026-03-30', 0.00, NULL, 'Overdue', '2025-2026', 'Semester 2'),
(4, 'Tuition', 500000.00, '2026-03-30', 0.00, NULL, 'Pending', '2025-2026', 'Semester 2'),
(5, 'Tuition', 500000.00, '2026-03-30', 500000.00, '2026-03-01', 'Paid', '2025-2026', 'Semester 2'),
(5, 'Lab', 30000.00, '2026-03-30', 30000.00, '2026-03-01', 'Paid', '2025-2026', 'Semester 2');

-- Sample Attendance Records
INSERT INTO attendance (student_id, course_id, attendance_date, status, recorded_by) VALUES
(1, 2, '2026-03-10', 'Present', 1),
(1, 2, '2026-03-11', 'Present', 1),
(1, 2, '2026-03-12', 'Absent', 1),
(1, 2, '2026-03-13', 'Present', 1),
(1, 2, '2026-03-14', 'Late', 1),
(2, 4, '2026-03-10', 'Present', 1),
(2, 4, '2026-03-11', 'Absent', 1),
(2, 4, '2026-03-12', 'Present', 1),
(3, 6, '2026-03-10', 'Present', 1),
(3, 6, '2026-03-11', 'Present', 1),
(5, 2, '2026-03-10', 'Present', 1),
(5, 2, '2026-03-11', 'Excused', 1);

-- Verify tables
SELECT 'New tables created successfully!' AS result;
SHOW TABLES;
