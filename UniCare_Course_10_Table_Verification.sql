-- UniCare Course Database: Verification Queries
-- Run after UniCare_Course_10_Table_Setup.sql
USE unicare_course_db;

-- 1. Confirm that the database contains exactly ten tables.
SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'unicare_course_db'
  AND table_type = 'BASE TABLE';

-- 2. Display all tables.
SHOW TABLES;

-- 3. Count the records in every table.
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

-- 4. Display reports with student, category, status, staff, and room details.
SELECT
    r.reference_no,
    student_user.full_name AS student_name,
    s.student_number,
    c.category_name,
    st.status_name,
    staff_user.full_name AS assigned_staff,
    b.building_name,
    rm.room_number,
    r.title,
    r.priority,
    r.confidentiality_level,
    r.created_at
FROM reports r
JOIN students s
    ON r.submitted_by_student_user_id = s.user_id
JOIN users student_user
    ON s.user_id = student_user.user_id
JOIN report_categories c
    ON r.category_id = c.category_id
JOIN report_statuses st
    ON r.status_id = st.status_id
LEFT JOIN staff sf
    ON r.assigned_to_staff_user_id = sf.user_id
LEFT JOIN users staff_user
    ON sf.user_id = staff_user.user_id
LEFT JOIN rooms rm
    ON r.room_id = rm.room_id
LEFT JOIN buildings b
    ON rm.building_id = b.building_id
ORDER BY r.created_at DESC, r.report_id;

-- 5. Display staff members with their departments and roles.
SELECT
    u.full_name,
    u.email,
    stf.staff_number,
    stf.job_title,
    d.department_name,
    ro.role_name
FROM staff stf
JOIN users u ON stf.user_id = u.user_id
JOIN departments d ON stf.department_id = d.department_id
JOIN roles ro ON u.role_id = ro.role_id
ORDER BY u.full_name;

-- 6. Count reports by current status.
SELECT
    rs.status_name,
    COUNT(r.report_id) AS report_count
FROM report_statuses rs
LEFT JOIN reports r ON rs.status_id = r.status_id
GROUP BY rs.status_id, rs.status_name, rs.display_order
ORDER BY rs.display_order;

-- 7. Count reports by category.
SELECT
    rc.category_name,
    COUNT(r.report_id) AS report_count
FROM report_categories rc
LEFT JOIN reports r ON rc.category_id = r.category_id
GROUP BY rc.category_id, rc.category_name
ORDER BY report_count DESC, rc.category_name;

-- 8. Show students and their current dormitory rooms.
SELECT
    u.full_name,
    s.student_number,
    b.building_name,
    rm.room_number,
    rm.room_status
FROM students s
JOIN users u ON s.user_id = u.user_id
LEFT JOIN rooms rm ON s.room_id = rm.room_id
LEFT JOIN buildings b ON rm.building_id = b.building_id
ORDER BY u.full_name;
