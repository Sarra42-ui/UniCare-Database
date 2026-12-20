-- ============================================================
-- UniCare Database Management System
-- COURSE VERSION: EXACTLY 10 TABLES
-- Target: MySQL 8.0.46+
--
-- This is a separate, simplified course database.
-- Database name: unicare_course_db
-- It does NOT modify unicare_db or unicare_db_v2.
--
-- Scope: user and role records, student/staff profiles,
-- dormitory buildings and rooms, and student report tracking.
-- Each user has one assigned role in this simplified version.
-- A student's current room is stored in students.room_id.
-- Report history, private-support cases, announcements,
-- notifications, attachments, and audit logs are outside
-- this 10-table course scope.
--
-- IMPORTANT:
-- This script drops and recreates ONLY the ten named tables
-- inside unicare_course_db. Re-running it resets that course DB.
-- It does not drop or alter the original UniCare databases.
-- ============================================================

CREATE DATABASE IF NOT EXISTS unicare_course_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE unicare_course_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS reports;
DROP TABLE IF EXISTS report_statuses;
DROP TABLE IF EXISTS report_categories;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS buildings;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS departments;
SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- 1. DEPARTMENTS
-- ------------------------------------------------------------
CREATE TABLE departments (
  department_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  department_name VARCHAR(100) NOT NULL,
  description VARCHAR(255) NULL,
  contact_email VARCHAR(150) NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_departments_name (department_name)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. ROLES
-- ------------------------------------------------------------
CREATE TABLE roles (
  role_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  role_name VARCHAR(50) NOT NULL,
  description VARCHAR(255) NULL,
  UNIQUE KEY uq_roles_name (role_name)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. BUILDINGS
-- ------------------------------------------------------------
CREATE TABLE buildings (
  building_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  building_code VARCHAR(20) NOT NULL,
  building_name VARCHAR(100) NOT NULL,
  address VARCHAR(255) NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_buildings_code (building_code)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. ROOMS
-- ------------------------------------------------------------
CREATE TABLE rooms (
  room_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  building_id BIGINT UNSIGNED NOT NULL,
  room_number VARCHAR(20) NOT NULL,
  floor_number SMALLINT NOT NULL,
  room_type ENUM('single','double','shared','other') NOT NULL DEFAULT 'shared',
  capacity TINYINT UNSIGNED NOT NULL,
  room_status ENUM('available','occupied','maintenance','inactive') NOT NULL DEFAULT 'available',
  UNIQUE KEY uq_room_building_number (building_id, room_number),
  KEY idx_rooms_status (room_status),
  CONSTRAINT chk_rooms_capacity CHECK (capacity > 0),
  CONSTRAINT fk_rooms_building
    FOREIGN KEY (building_id) REFERENCES buildings(building_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 5. USERS
-- One role per user keeps access management within the 10-table limit.
-- Password hashes are nullable for this database-only demonstration;
-- a real application must store securely generated password hashes.
-- ------------------------------------------------------------
CREATE TABLE users (
  user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  role_id SMALLINT UNSIGNED NOT NULL,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL,
  phone VARCHAR(30) NULL,
  user_type ENUM('student','staff') NOT NULL,
  password_hash VARCHAR(255) NULL,
  account_status ENUM('active','inactive','suspended') NOT NULL DEFAULT 'active',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_users_email (email),
  KEY idx_users_role (role_id),
  KEY idx_users_status (account_status),
  CONSTRAINT fk_users_role
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 6. STUDENTS
-- Each student profile extends one user account.
-- room_id stores the student's current room (if assigned).
-- ------------------------------------------------------------
CREATE TABLE students (
  user_id BIGINT UNSIGNED PRIMARY KEY,
  student_number VARCHAR(30) NOT NULL,
  school VARCHAR(120) NOT NULL,
  major VARCHAR(120) NULL,
  cohort_year SMALLINT UNSIGNED NOT NULL,
  room_id BIGINT UNSIGNED NULL,
  enrollment_status ENUM('enrolled','graduated','withdrawn','suspended')
    NOT NULL DEFAULT 'enrolled',
  UNIQUE KEY uq_students_number (student_number),
  KEY idx_students_cohort (cohort_year),
  KEY idx_students_room (room_id),
  CONSTRAINT chk_students_cohort CHECK (cohort_year BETWEEN 2000 AND 2100),
  CONSTRAINT fk_students_user
    FOREIGN KEY (user_id) REFERENCES users(user_id),
  CONSTRAINT fk_students_room
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 7. STAFF
-- Each staff profile extends one user account.
-- ------------------------------------------------------------
CREATE TABLE staff (
  user_id BIGINT UNSIGNED PRIMARY KEY,
  staff_number VARCHAR(30) NOT NULL,
  department_id BIGINT UNSIGNED NOT NULL,
  job_title VARCHAR(100) NOT NULL,
  employment_status ENUM('active','inactive','on_leave','terminated')
    NOT NULL DEFAULT 'active',
  UNIQUE KEY uq_staff_number (staff_number),
  KEY idx_staff_department (department_id),
  CONSTRAINT fk_staff_user
    FOREIGN KEY (user_id) REFERENCES users(user_id),
  CONSTRAINT fk_staff_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 8. REPORT CATEGORIES
-- ------------------------------------------------------------
CREATE TABLE report_categories (
  category_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(80) NOT NULL,
  description VARCHAR(255) NULL,
  is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  UNIQUE KEY uq_report_categories_name (category_name)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 9. REPORT STATUSES
-- ------------------------------------------------------------
CREATE TABLE report_statuses (
  status_id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  status_code VARCHAR(40) NOT NULL,
  status_name VARCHAR(60) NOT NULL,
  is_terminal BOOLEAN NOT NULL DEFAULT FALSE,
  display_order TINYINT UNSIGNED NOT NULL,
  UNIQUE KEY uq_report_statuses_code (status_code),
  UNIQUE KEY uq_report_statuses_name (status_name),
  UNIQUE KEY uq_report_statuses_order (display_order)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 10. REPORTS
-- ------------------------------------------------------------
CREATE TABLE reports (
  report_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  reference_no VARCHAR(30) NOT NULL,
  submitted_by_student_user_id BIGINT UNSIGNED NOT NULL,
  category_id SMALLINT UNSIGNED NOT NULL,
  status_id TINYINT UNSIGNED NOT NULL,
  assigned_to_staff_user_id BIGINT UNSIGNED NULL,
  room_id BIGINT UNSIGNED NULL,
  title VARCHAR(160) NOT NULL,
  description TEXT NOT NULL,
  priority ENUM('low','normal','high','urgent') NOT NULL DEFAULT 'normal',
  confidentiality_level ENUM('standard','restricted') NOT NULL DEFAULT 'standard',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  resolved_at DATETIME NULL,
  UNIQUE KEY uq_reports_reference (reference_no),
  KEY idx_reports_student_created (submitted_by_student_user_id, created_at),
  KEY idx_reports_status_created (status_id, created_at),
  KEY idx_reports_category_created (category_id, created_at),
  KEY idx_reports_assigned_staff (assigned_to_staff_user_id),
  KEY idx_reports_room (room_id),
  CONSTRAINT chk_reports_resolved_time
    CHECK (resolved_at IS NULL OR resolved_at >= created_at),
  CONSTRAINT fk_reports_student
    FOREIGN KEY (submitted_by_student_user_id) REFERENCES students(user_id),
  CONSTRAINT fk_reports_category
    FOREIGN KEY (category_id) REFERENCES report_categories(category_id),
  CONSTRAINT fk_reports_status
    FOREIGN KEY (status_id) REFERENCES report_statuses(status_id),
  CONSTRAINT fk_reports_assigned_staff
    FOREIGN KEY (assigned_to_staff_user_id) REFERENCES staff(user_id),
  CONSTRAINT fk_reports_room
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
) ENGINE=InnoDB;

-- ============================================================
-- INITIAL DEMONSTRATION DATA
-- All people and email addresses below are fictional examples.
-- No real login credentials are included.
-- ============================================================

INSERT INTO departments (department_name, description, contact_email) VALUES
('Domestic Affairs Department', 'Student affairs and dormitory support', 'dad@example.edu'),
('Accommodation Department', 'University accommodation management', 'accommodation@example.edu'),
('Maintenance Department', 'Dormitory repair and maintenance', 'maintenance@example.edu'),
('University Management', 'University-level administration', 'management@example.edu');

INSERT INTO roles (role_name, description) VALUES
('Student', 'University student account'),
('DAD Ambassador', 'Assists students with approved reporting tasks'),
('DAD Coordinator', 'Reviews and assigns student reports'),
('DAD Teacher', 'Supervises student-support matters'),
('Maintenance Staff', 'Handles assigned maintenance requests'),
('University Management', 'Reviews matters within management responsibility'),
('System Administrator', 'Manages technical settings and accounts');

INSERT INTO buildings (building_code, building_name, address) VALUES
('DORM-A', 'East Dormitory', 'University Campus'),
('DORM-B', 'West Dormitory', 'University Campus');

INSERT INTO rooms (building_id, room_number, floor_number, room_type, capacity, room_status) VALUES
(1, 'A101', 1, 'double', 2, 'occupied'),
(1, 'A102', 1, 'double', 2, 'occupied'),
(2, 'B201', 2, 'shared', 4, 'occupied'),
(2, 'B202', 2, 'single', 1, 'available');

INSERT INTO users (role_id, full_name, email, phone, user_type, password_hash, account_status) VALUES
(1, 'Student One', 'student1@example.edu', NULL, 'student', NULL, 'active'),
(1, 'Student Two', 'student2@example.edu', NULL, 'student', NULL, 'active'),
(1, 'Student Three', 'student3@example.edu', NULL, 'student', NULL, 'active'),
(3, 'DAD Coordinator One', 'coordinator@example.edu', NULL, 'staff', NULL, 'active'),
(5, 'Maintenance Staff One', 'maintenance1@example.edu', NULL, 'staff', NULL, 'active'),
(4, 'DAD Teacher One', 'teacher@example.edu', NULL, 'staff', NULL, 'active');

INSERT INTO students (user_id, student_number, school, major, cohort_year, room_id, enrollment_status) VALUES
(1, 'STU-2026-001', 'School of Computer Science', 'Computer Science and Technology', 2026, 1, 'enrolled'),
(2, 'STU-2025-014', 'School of Computer Science', 'Software Engineering', 2025, 2, 'enrolled'),
(3, 'STU-2024-027', 'School of Information Science', 'Information Management', 2024, 3, 'enrolled');

INSERT INTO staff (user_id, staff_number, department_id, job_title, employment_status) VALUES
(4, 'STAFF-001', 1, 'DAD Coordinator', 'active'),
(5, 'STAFF-002', 3, 'Maintenance Technician', 'active'),
(6, 'STAFF-003', 1, 'DAD Teacher', 'active');

INSERT INTO report_categories (category_name, description, is_sensitive) VALUES
('Maintenance and Repair', 'Repairs involving dormitory facilities', FALSE),
('Roommate and Shared-Living Issues', 'Concerns involving shared living arrangements', TRUE),
('Cleanliness and Hygiene', 'Cleanliness concerns in shared facilities', FALSE),
('Dormitory Regulations and Conduct', 'Reports concerning possible rule violations', TRUE),
('General Dormitory Issues', 'Other dormitory-related concerns', FALSE);

INSERT INTO report_statuses (status_code, status_name, is_terminal, display_order) VALUES
('SUBMITTED', 'Submitted', FALSE, 1),
('UNDER_REVIEW', 'Under Review', FALSE, 2),
('MORE_INFO_NEEDED', 'More Information Needed', FALSE, 3),
('ASSIGNED', 'Assigned', FALSE, 4),
('IN_PROGRESS', 'In Progress', FALSE, 5),
('REFERRED', 'Referred', FALSE, 6),
('RESOLVED', 'Resolved', TRUE, 7),
('CLOSED', 'Closed', TRUE, 8);

INSERT INTO reports
(reference_no, submitted_by_student_user_id, category_id, status_id,
 assigned_to_staff_user_id, room_id, title, description, priority,
 confidentiality_level, created_at, updated_at, resolved_at)
VALUES
('UC-2026-0001', 1, 1, 5, 5, 1,
 'Broken air conditioner',
 'The air conditioner in the room is not working and needs inspection.',
 'high', 'standard', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL),
('UC-2026-0002', 2, 2, 2, 4, 2,
 'Roommate communication concern',
 'The student requests assistance with a shared-living concern.',
 'normal', 'restricted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL),
('UC-2026-0003', 3, 3, 1, NULL, 3,
 'Cleanliness issue in shared area',
 'The shared area requires cleaning and follow-up.',
 'normal', 'standard', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, NULL),
('UC-2026-0004', 1, 4, 7, 6, 1,
 'Repeated late-night disturbance',
 'A dormitory conduct concern was reviewed and resolved.',
 'high', 'restricted', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- ============================================================
-- FINAL VERIFICATION
-- Expected: total_tables = 10
-- ============================================================
SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'unicare_course_db'
  AND table_type = 'BASE TABLE';

SHOW TABLES;

SELECT 'departments' AS table_name, COUNT(*) AS total FROM departments
UNION ALL SELECT 'roles', COUNT(*) FROM roles
UNION ALL SELECT 'users', COUNT(*) FROM users
UNION ALL SELECT 'students', COUNT(*) FROM students
UNION ALL SELECT 'staff', COUNT(*) FROM staff
UNION ALL SELECT 'buildings', COUNT(*) FROM buildings
UNION ALL SELECT 'rooms', COUNT(*) FROM rooms
UNION ALL SELECT 'report_categories', COUNT(*) FROM report_categories
UNION ALL SELECT 'report_statuses', COUNT(*) FROM report_statuses
UNION ALL SELECT 'reports', COUNT(*) FROM reports;
