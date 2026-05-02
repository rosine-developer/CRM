-- Department Management Extension for RP Kigali CRM
-- Add departments and department-specific authentication

USE rp_crm;

-- Table: departments
-- Stores department information
CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_department_code (department_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: department_users
-- Stores department-specific user accounts
CREATE TABLE department_users (
    dept_user_id INT PRIMARY KEY AUTO_INCREMENT,
    department_id INT NOT NULL,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE,
    UNIQUE KEY unique_dept_username (department_id, username),
    INDEX idx_username (username),
    INDEX idx_department_id (department_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Add department_id to students table
ALTER TABLE students ADD COLUMN department_id INT NULL AFTER program;
ALTER TABLE students ADD FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE SET NULL;
ALTER TABLE students ADD INDEX idx_department_id (department_id);

-- Insert sample departments
INSERT INTO departments (department_name, department_code, description) VALUES
('Computer Science', 'CS', 'Department of Computer Science and Information Technology'),
('Business Administration', 'BA', 'Department of Business Administration and Management'),
('Civil Engineering', 'CE', 'Department of Civil Engineering'),
('Nursing', 'NUR', 'Department of Nursing and Healthcare'),
('Electrical Engineering', 'EE', 'Department of Electrical and Electronic Engineering');

-- Update existing students with department IDs
UPDATE students SET department_id = 1 WHERE program LIKE '%Computer Science%';
UPDATE students SET department_id = 2 WHERE program LIKE '%Business%';
UPDATE students SET department_id = 3 WHERE program LIKE '%Civil%';
UPDATE students SET department_id = 4 WHERE program LIKE '%Nursing%';
UPDATE students SET department_id = 5 WHERE program LIKE '%Electrical%';

-- Insert sample department users
INSERT INTO department_users (department_id, username, password, email, full_name) VALUES
(1, 'cs_admin', 'cs123', 'cs.admin@rpkigali.ac.rw', 'CS Department Admin'),
(2, 'ba_admin', 'ba123', 'ba.admin@rpkigali.ac.rw', 'BA Department Admin'),
(3, 'ce_admin', 'ce123', 'ce.admin@rpkigali.ac.rw', 'CE Department Admin'),
(4, 'nur_admin', 'nur123', 'nur.admin@rpkigali.ac.rw', 'Nursing Department Admin'),
(5, 'ee_admin', 'ee123', 'ee.admin@rpkigali.ac.rw', 'EE Department Admin');

-- Display results
SELECT 'Departments' as Table_Name;
SELECT * FROM departments;

SELECT 'Department Users' as Table_Name;
SELECT * FROM department_users;

SELECT 'Students with Departments' as Table_Name;
SELECT student_id, name, program, department_id FROM students;
