-- ==================================================
-- BE08: SQL QUERIES AND DATABASE OPERATIONS
-- Requires database/01_data_setup.sql to run first.
-- ==================================================
USE school_management;
-- --------------------------------------------------
-- 1. CREATE TABLE, ALTER TABLE, DROP TABLE
-- Temporary DDL demonstration; leaves no extra table.
-- --------------------------------------------------
CREATE TEMPORARY TABLE IF NOT EXISTS be08_ddl_demo (
    demo_id INT UNSIGNED PRIMARY KEY,
    description VARCHAR(100) NOT NULL
);
ALTER TABLE be08_ddl_demo
ADD COLUMN created_at DATETIME NULL;
INSERT INTO be08_ddl_demo (
        demo_id,
        description,
        created_at
    )
VALUES (
        1,
        'Temporary SQL demonstration',
        CURRENT_TIMESTAMP
    );
SELECT *
FROM be08_ddl_demo;
DROP TEMPORARY TABLE be08_ddl_demo;
-- --------------------------------------------------
-- 2. Display all students
-- --------------------------------------------------
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    email,
    phone,
    admission_date,
    status
FROM students
ORDER BY student_id;
-- --------------------------------------------------
-- 3. Search students by name and email
-- Demonstrates WHERE, LIKE, AND, and OR.
-- --------------------------------------------------
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    email
FROM students
WHERE first_name LIKE '%Ayesha%'
    OR last_name LIKE '%Ayesha%'
    OR email LIKE '%ayesha%'
ORDER BY last_name,
    first_name;
-- --------------------------------------------------
-- 4. Demonstrate filtering with AND and OR
-- --------------------------------------------------
SELECT admission_number,
    first_name,
    last_name,
    status,
    gender
FROM students
WHERE status = 'active'
    AND (
        gender = 'female'
        OR gender = 'male'
    )
ORDER BY first_name;
-- --------------------------------------------------
-- 5. Demonstrate IN filtering
-- --------------------------------------------------
SELECT admission_number,
    first_name,
    last_name,
    status
FROM students
WHERE status IN ('active', 'inactive')
ORDER BY status,
    last_name;
-- --------------------------------------------------
-- 6. Demonstrate BETWEEN filtering
-- --------------------------------------------------
SELECT admission_number,
    first_name,
    last_name,
    admission_date
FROM students
WHERE admission_date BETWEEN '2026-12-01' AND '2026-12-31'
ORDER BY admission_date;
-- --------------------------------------------------
-- 7. Find records with NULL email addresses
-- --------------------------------------------------
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    email
FROM students
WHERE email IS NULL;
-- --------------------------------------------------
-- 8. Demonstrate ORDER BY and LIMIT
-- --------------------------------------------------
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    admission_date
FROM students
ORDER BY admission_date DESC,
    student_id DESC
LIMIT 10;
-- --------------------------------------------------
-- 9. Display students enrolled in a specific course
-- Database Fundamentals
-- --------------------------------------------------
SELECT s.admission_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    co.course_code,
    co.course_name,
    e.enrollment_date,
    e.enrollment_status
FROM enrollments e
    INNER JOIN students s ON e.student_id = s.student_id
    INNER JOIN classes c ON e.class_id = c.class_id
    INNER JOIN courses co ON c.course_id = co.course_id
WHERE co.course_code = 'BE08-DB101'
ORDER BY s.last_name,
    s.first_name;
-- --------------------------------------------------
-- 10. Display students with their course names
-- Demonstrates INNER JOIN across related tables.
-- --------------------------------------------------
SELECT s.admission_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    co.course_code,
    co.course_name,
    c.class_code
FROM students s
    INNER JOIN enrollments e ON s.student_id = e.student_id
    INNER JOIN classes c ON e.class_id = c.class_id
    INNER JOIN courses co ON c.course_id = co.course_id
ORDER BY student_name,
    co.course_name;
-- --------------------------------------------------
-- 11. Display courses with enrolled student counts
-- LEFT JOIN also includes courses with zero enrollments.
-- --------------------------------------------------
SELECT co.course_code,
    co.course_name,
    COUNT(DISTINCT e.student_id) AS enrolled_students
FROM courses co
    LEFT JOIN classes c ON co.course_id = c.course_id
    LEFT JOIN enrollments e ON c.class_id = e.class_id
GROUP BY co.course_id,
    co.course_code,
    co.course_name
ORDER BY enrolled_students DESC,
    co.course_name;
-- --------------------------------------------------
-- 12. Find courses with more than five enrolled students
-- Demonstrates GROUP BY and HAVING.
-- --------------------------------------------------
SELECT co.course_code,
    co.course_name,
    COUNT(DISTINCT e.student_id) AS enrolled_students
FROM courses co
    INNER JOIN classes c ON co.course_id = c.course_id
    INNER JOIN enrollments e ON c.class_id = e.class_id
GROUP BY co.course_id,
    co.course_code,
    co.course_name
HAVING COUNT(DISTINCT e.student_id) > 5
ORDER BY enrolled_students DESC;
-- --------------------------------------------------
-- 13. Demonstrate RIGHT JOIN
-- Display all courses and their class offerings.
-- --------------------------------------------------
SELECT co.course_code,
    co.course_name,
    c.class_code,
    c.status AS class_status
FROM classes c
    RIGHT JOIN courses co ON c.course_id = co.course_id
ORDER BY co.course_name;
-- --------------------------------------------------
-- 14. Calculate average student attendance
-- Present and late records count as attended.
-- The result first calculates each student's percentage
-- and then calculates the class-wide average.
-- --------------------------------------------------
WITH student_attendance_summary AS (
    SELECT s.student_id,
        COUNT(a.attendance_id) AS recorded_sessions,
        SUM(
            CASE
                WHEN a.attendance_status IN ('present', 'late') THEN 1
                ELSE 0
            END
        ) AS attended_sessions,
        ROUND(
            100.0 * SUM(
                CASE
                    WHEN a.attendance_status IN ('present', 'late') THEN 1
                    ELSE 0
                END
            ) / NULLIF(COUNT(a.attendance_id), 0),
            2
        ) AS attendance_percentage
    FROM students s
        INNER JOIN enrollments e ON s.student_id = e.student_id
        INNER JOIN student_attendance a ON e.enrollment_id = a.enrollment_id
    GROUP BY s.student_id
)
SELECT ROUND(AVG(attendance_percentage), 2) AS average_student_attendance_percentage
FROM student_attendance_summary;
-- --------------------------------------------------
-- 15. Display individual student attendance percentages
-- --------------------------------------------------
SELECT s.admission_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(a.attendance_id) AS total_sessions,
    SUM(
        CASE
            WHEN a.attendance_status IN ('present', 'late') THEN 1
            ELSE 0
        END
    ) AS attended_sessions,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN a.attendance_status IN ('present', 'late') THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS attendance_percentage
FROM students s
    INNER JOIN enrollments e ON s.student_id = e.student_id
    INNER JOIN student_attendance a ON e.enrollment_id = a.enrollment_id
GROUP BY s.student_id,
    s.admission_number,
    s.first_name,
    s.last_name
ORDER BY attendance_percentage DESC;
-- --------------------------------------------------
-- 16. Find students who are not enrolled in any course
-- Demonstrates LEFT JOIN and IS NULL.
-- --------------------------------------------------
SELECT s.student_id,
    s.admission_number,
    s.first_name,
    s.last_name,
    s.email
FROM students s
    LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL
    AND s.admission_number LIKE 'BE08-%'
ORDER BY s.admission_number;
-- --------------------------------------------------
-- 17. Demonstrate aggregate functions
-- COUNT, SUM, AVG, MIN, MAX.
-- --------------------------------------------------
SELECT COUNT(*) AS total_active_courses,
    SUM(credits) AS total_course_credits,
    ROUND(AVG(credits), 2) AS average_course_credits,
    MIN(credits) AS minimum_course_credits,
    MAX(credits) AS maximum_course_credits
FROM courses
WHERE is_active = 1;
-- --------------------------------------------------
-- 18. Subquery 1:
-- Find students enrolled in Database Fundamentals.
-- --------------------------------------------------
SELECT s.student_id,
    s.admission_number,
    s.first_name,
    s.last_name
FROM students s
WHERE s.student_id IN (
        SELECT e.student_id
        FROM enrollments e
            INNER JOIN classes c ON e.class_id = c.class_id
        WHERE c.class_code = 'BE08-CLS-DB-2027-A'
    )
ORDER BY s.last_name,
    s.first_name;
-- --------------------------------------------------
-- 19. Subquery 2:
-- Find courses with student counts above the average
-- enrollment count across all courses.
-- --------------------------------------------------
SELECT co.course_code,
    co.course_name,
    (
        SELECT COUNT(DISTINCT e.student_id)
        FROM classes c
            INNER JOIN enrollments e ON c.class_id = e.class_id
        WHERE c.course_id = co.course_id
    ) AS enrolled_students
FROM courses co
WHERE (
        SELECT COUNT(DISTINCT e.student_id)
        FROM classes c
            INNER JOIN enrollments e ON c.class_id = e.class_id
        WHERE c.course_id = co.course_id
    ) > (
        SELECT AVG(course_counts.enrolled_students)
        FROM (
                SELECT c.course_id,
                    COUNT(DISTINCT e.student_id) AS enrolled_students
                FROM courses c
                    LEFT JOIN classes cl ON c.course_id = cl.course_id
                    LEFT JOIN enrollments e ON cl.class_id = e.class_id
                GROUP BY c.course_id
            ) AS course_counts
    )
ORDER BY enrolled_students DESC;
-- --------------------------------------------------
-- 20. Demonstrate INSERT and COMMIT
-- Create a temporary CRUD verification student.
-- --------------------------------------------------
BEGIN;
INSERT IGNORE INTO students (
        admission_number,
        first_name,
        last_name,
        date_of_birth,
        gender,
        email,
        phone,
        address,
        admission_date,
        status
    )
VALUES (
        'BE08-CRUD-TEST',
        'Temporary',
        'Record',
        '2008-01-01',
        'other',
        'be08.crud.test@student.test',
        '03009990001',
        'Temporary CRUD verification record',
        '2026-12-01',
        'active'
    );
COMMIT;
-- --------------------------------------------------
-- 21. Verify the inserted test student
-- --------------------------------------------------
SELECT admission_number,
    first_name,
    last_name,
    email,
    phone
FROM students
WHERE admission_number = 'BE08-CRUD-TEST';
-- --------------------------------------------------
-- 22. Demonstrate UPDATE
-- --------------------------------------------------
UPDATE students
SET phone = '03009990002',
    address = 'Updated CRUD verification record'
WHERE admission_number = 'BE08-CRUD-TEST';
SELECT admission_number,
    first_name,
    last_name,
    phone,
    address
FROM students
WHERE admission_number = 'BE08-CRUD-TEST';
-- --------------------------------------------------
-- 23. Demonstrate DELETE
-- Delete only the dedicated test student.
-- --------------------------------------------------
DELETE FROM students
WHERE admission_number = 'BE08-CRUD-TEST';
SELECT COUNT(*) AS remaining_test_records
FROM students
WHERE admission_number = 'BE08-CRUD-TEST';
-- --------------------------------------------------
-- 24. Demonstrate transaction ROLLBACK
-- The original student information is preserved.
-- --------------------------------------------------
SELECT admission_number,
    phone
FROM students
WHERE admission_number = 'BE08-2026-001';
START TRANSACTION;
UPDATE students
SET phone = '03000000000'
WHERE admission_number = 'BE08-2026-001';
SELECT admission_number,
    phone AS temporary_phone
FROM students
WHERE admission_number = 'BE08-2026-001';
ROLLBACK;
SELECT admission_number,
    phone AS restored_phone
FROM students
WHERE admission_number = 'BE08-2026-001';
-- --------------------------------------------------
-- 25. Final record counts
-- --------------------------------------------------
SELECT (
        SELECT COUNT(*)
        FROM students
    ) AS total_students,
    (
        SELECT COUNT(*)
        FROM teachers
    ) AS total_teachers,
    (
        SELECT COUNT(*)
        FROM courses
    ) AS total_courses,
    (
        SELECT COUNT(*)
        FROM classes
    ) AS total_classes,
    (
        SELECT COUNT(*)
        FROM enrollments
    ) AS total_enrollments,
    (
        SELECT COUNT(*)
        FROM student_attendance
    ) AS total_attendance;