-- RP Kigali College CRM System Database Schema
-- Database: rp_crm
-- Normalized to 3NF

-- Drop database if exists and create fresh
DROP DATABASE IF EXISTS rp_crm;
CREATE DATABASE rp_crm;
USE rp_crm;

-- Table: users
-- Stores authentication credentials and role information
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role ENUM('Admin', 'Admission Officer', 'Staff', 'Manager') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: students
-- Stores student records and academic information
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    program VARCHAR(100) NOT NULL,
    year INT NOT NULL CHECK (year BETWEEN 1 AND 4),
    enrollment_date DATE NOT NULL,
    status ENUM('Active', 'Inactive', 'Graduated', 'Suspended', 'Rejected') DEFAULT 'Active',
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_email (email),
    INDEX idx_program (program),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: applicants
-- Stores application records with approval workflow
CREATE TABLE applicants (
    applicant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    program VARCHAR(100) NOT NULL,
    status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending',
    application_date DATE NOT NULL,
    reviewed_by INT,
    reviewed_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (reviewed_by) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_program (program)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table: alumni
-- Stores alumni records with career tracking
-- Note: Graduation year validation is handled in application layer (AlumniDAO.java)
CREATE TABLE alumni (
    alumni_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    program VARCHAR(100) NOT NULL,
    graduation_year INT NOT NULL,
    job_status ENUM('Employed', 'Self-Employed', 'Unemployed', 'Further Studies') DEFAULT 'Unemployed',
    current_employer VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_graduation_year (graduation_year),
    INDEX idx_job_status (job_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample users for testing
INSERT INTO users (username, password, email, role) VALUES
('admin', 'admin123', 'admin@rpkigali.ac.rw', 'Admin'),
('admission', 'admission123', 'admission@rpkigali.ac.rw', 'Admission Officer'),
('staff', 'staff123', 'staff@rpkigali.ac.rw', 'Staff'),
('manager', 'manager123', 'manager@rpkigali.ac.rw', 'Manager');

-- Insert sample students
INSERT INTO students (name, email, phone, program, year, enrollment_date, status, created_by) VALUES
('Jean Claude Mugabo', 'jc.mugabo@student.rpkigali.ac.rw', '+250788123456', 'Computer Science', 3, '2023-09-01', 'Active', 1),
('Marie Claire Uwase', 'mc.uwase@student.rpkigali.ac.rw', '+250788234567', 'Business Administration', 2, '2024-09-01', 'Active', 1),
('Patrick Niyonzima', 'p.niyonzima@student.rpkigali.ac.rw', '+250788345678', 'Civil Engineering', 4, '2022-09-01', 'Active', 1),
('Grace Mukamana', 'g.mukamana@student.rpkigali.ac.rw', '+250788456789', 'Nursing', 1, '2025-09-01', 'Active', 1),
('Eric Habimana', 'e.habimana@student.rpkigali.ac.rw', '+250788567890', 'Computer Science', 3, '2023-09-01', 'Active', 1);

-- Insert sample applicants
INSERT INTO applicants (name, email, phone, program, status, application_date) VALUES
('Alice Uwimana', 'alice.uwimana@gmail.com', '+250788111222', 'Computer Science', 'Pending', '2026-01-15'),
('Bob Kamanzi', 'bob.kamanzi@gmail.com', '+250788222333', 'Electrical Engineering', 'Pending', '2026-01-20'),
('Christine Iradukunda', 'christine.i@gmail.com', '+250788333444', 'Business Administration', 'Approved', '2026-01-10'),
('David Mutabazi', 'david.mutabazi@gmail.com', '+250788444555', 'Nursing', 'Rejected', '2026-01-05');

-- Insert sample alumni
INSERT INTO alumni (name, email, phone, program, graduation_year, job_status, current_employer) VALUES
('Emmanuel Nkurunziza', 'e.nkurunziza@gmail.com', '+250788777888', 'Computer Science', 2024, 'Employed', 'Rwanda ICT Chamber'),
('Francine Umutoni', 'f.umutoni@gmail.com', '+250788888999', 'Business Administration', 2023, 'Self-Employed', 'Own Business'),
('Gilbert Nsengimana', 'g.nsengimana@gmail.com', '+250788999000', 'Civil Engineering', 2024, 'Employed', 'Rwanda Housing Authority'),
('Hope Ingabire', 'h.ingabire@gmail.com', '+250788000111', 'Nursing', 2022, 'Employed', 'King Faisal Hospital');

-- Display table structures
SHOW TABLES;
