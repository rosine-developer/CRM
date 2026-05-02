-- Add student login capability
-- This script adds password field to students table and updates existing students

USE rp_crm;

-- Add password column to students table
ALTER TABLE students 
ADD COLUMN password VARCHAR(100) AFTER email;

-- Update existing students with default passwords (student_id as password for demo)
-- In production, you should use proper password hashing
UPDATE students SET password = 'student123' WHERE student_id = 1;
UPDATE students SET password = 'student123' WHERE student_id = 2;
UPDATE students SET password = 'student123' WHERE student_id = 3;
UPDATE students SET password = 'student123' WHERE student_id = 4;
UPDATE students SET password = 'student123' WHERE student_id = 5;

-- Display updated structure
DESC students;

-- Show students with their login credentials
SELECT student_id, name, email, password, program, year, status 
FROM students;
