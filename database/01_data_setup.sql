-- ==================================================
-- BE08: SCHOOL MANAGEMENT DATABASE
-- DATA SETUP
-- Requires the existing BE07 database and tables.
-- Safe to execute more than once.
-- ==================================================
CREATE DATABASE IF NOT EXISTS school_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE school_management;
-- --------------------------------------------------
-- 1. Insert additional teachers
-- --------------------------------------------------
INSERT IGNORE INTO teachers (
        teacher_id,
        employee_number,
        first_name,
        last_name,
        email,
        phone,
        hire_date,
        specialization,
        employment_status
    )
VALUES (
        1001,
        'BE08-EMP-001',
        'Mariam',
        'Yousuf',
        'mariam.yousuf@school.test',
        '03120001001',
        '2024-02-01',
        'Database and Information Systems',
        'active'
    ),
    (
        1002,
        'BE08-EMP-002',
        'Imran',
        'Shah',
        'imran.shah@school.test',
        '03120001002',
        '2023-06-15',
        'Web Development',
        'active'
    );
-- --------------------------------------------------
-- 2. Insert additional courses
-- --------------------------------------------------
INSERT IGNORE INTO courses (
        course_id,
        course_code,
        course_name,
        description,
        credits,
        is_active
    )
VALUES (
        1001,
        'BE08-DB101',
        'Database Fundamentals',
        'Relational database concepts, SQL queries, and MySQL operations.',
        3.0,
        1
    ),
    (
        1002,
        'BE08-WEB201',
        'Web Development',
        'Web technologies, application development, and web programming.',
        4.0,
        1
    ),
    (
        1003,
        'BE08-PRG101',
        'Programming Logic',
        'Programming fundamentals, logical thinking, and problem solving.',
        3.0,
        1
    );
-- --------------------------------------------------
-- 3. Insert at least 20 additional students
-- --------------------------------------------------
INSERT IGNORE INTO students (
        student_id,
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
        1001,
        'BE08-2026-001',
        'Areeba',
        'Shah',
        '2009-02-12',
        'female',
        'areeba.shah@student.test',
        '03210001001',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1002,
        'BE08-2026-002',
        'Danish',
        'Ahmed',
        '2008-05-18',
        'male',
        'danish.ahmed@student.test',
        '03210001002',
        'Hyderabad, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1003,
        'BE08-2026-003',
        'Mehwish',
        'Ali',
        '2009-07-21',
        'female',
        'mehwish.ali@student.test',
        '03210001003',
        'Sukkur, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1004,
        'BE08-2026-004',
        'Hassan',
        'Raza',
        '2008-11-09',
        'male',
        'hassan.raza@student.test',
        '03210001004',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1005,
        'BE08-2026-005',
        'Zainab',
        'Khan',
        '2009-03-25',
        'female',
        'zainab.khan@student.test',
        '03210001005',
        'Larkana, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1006,
        'BE08-2026-006',
        'Farhan',
        'Malik',
        '2008-09-14',
        'male',
        'farhan.malik@student.test',
        '03210001006',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1007,
        'BE08-2026-007',
        'Iqra',
        'Siddiqui',
        '2009-01-30',
        'female',
        'iqra.siddiqui@student.test',
        '03210001007',
        'Hyderabad, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1008,
        'BE08-2026-008',
        'Rehan',
        'Butt',
        '2008-12-04',
        'male',
        'rehan.butt@student.test',
        '03210001008',
        'Sukkur, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1009,
        'BE08-2026-009',
        'Mahnoor',
        'Iqbal',
        '2009-06-16',
        'female',
        'mahnoor.iqbal@student.test',
        '03210001009',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1010,
        'BE08-2026-010',
        'Saad',
        'Hussain',
        '2008-04-28',
        'male',
        'saad.hussain@student.test',
        '03210001010',
        'Larkana, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1011,
        'BE08-2026-011',
        'Laiba',
        'Aslam',
        '2009-08-11',
        'female',
        'laiba.aslam@student.test',
        '03210001011',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1012,
        'BE08-2026-012',
        'Abdullah',
        'Qureshi',
        '2008-02-19',
        'male',
        'abdullah.qureshi@student.test',
        '03210001012',
        'Hyderabad, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1013,
        'BE08-2026-013',
        'Eman',
        'Farooq',
        '2009-10-07',
        'female',
        'eman.farooq@student.test',
        '03210001013',
        'Sukkur, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1014,
        'BE08-2026-014',
        'Huzaifa',
        'Akram',
        '2008-07-23',
        'male',
        'huzaifa.akram@student.test',
        '03210001014',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1015,
        'BE08-2026-015',
        'Aiman',
        'Tariq',
        '2009-12-02',
        'female',
        'aiman.tariq@student.test',
        '03210001015',
        'Larkana, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1016,
        'BE08-2026-016',
        'Rayyan',
        'Asif',
        '2008-03-13',
        'male',
        'rayyan.asif@student.test',
        '03210001016',
        'Hyderabad, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1017,
        'BE08-2026-017',
        'Minal',
        'Nadeem',
        '2009-05-29',
        'female',
        'minal.nadeem@student.test',
        '03210001017',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1018,
        'BE08-2026-018',
        'Ahmad',
        'Saeed',
        '2008-10-20',
        'male',
        'ahmad.saeed@student.test',
        '03210001018',
        'Sukkur, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1019,
        'BE08-2026-019',
        'Noor',
        'Fatima',
        '2009-09-08',
        'female',
        'noor.fatima@student.test',
        '03210001019',
        'Karachi, Pakistan',
        '2026-12-01',
        'active'
    ),
    (
        1020,
        'BE08-2026-020',
        'Taha',
        'Khan',
        '2008-06-22',
        'male',
        NULL,
        '03210001020',
        'Hyderabad, Pakistan',
        '2026-12-01',
        'active'
    );
-- --------------------------------------------------
-- 4. Create additional class offerings
-- --------------------------------------------------
INSERT IGNORE INTO classes (
        class_id,
        class_code,
        course_id,
        teacher_id,
        academic_year,
        term,
        section,
        room,
        capacity,
        start_date,
        end_date,
        status
    )
SELECT 1001,
    'BE08-CLS-DB-2027-A',
    c.course_id,
    t.teacher_id,
    '2026-2027',
    'Semester 2',
    'A',
    'Database Lab 01',
    30,
    '2027-01-05',
    '2027-05-30',
    'scheduled'
FROM courses c
    CROSS JOIN teachers t
WHERE c.course_code = 'BE08-DB101'
    AND t.employee_number = 'BE08-EMP-001';
INSERT IGNORE INTO classes (
        class_id,
        class_code,
        course_id,
        teacher_id,
        academic_year,
        term,
        section,
        room,
        capacity,
        start_date,
        end_date,
        status
    )
SELECT 1002,
    'BE08-CLS-WEB-2027-A',
    c.course_id,
    t.teacher_id,
    '2026-2027',
    'Semester 2',
    'A',
    'Computer Lab 02',
    30,
    '2027-01-05',
    '2027-05-30',
    'scheduled'
FROM courses c
    CROSS JOIN teachers t
WHERE c.course_code = 'BE08-WEB201'
    AND t.employee_number = 'BE08-EMP-002';
INSERT IGNORE INTO classes (
        class_id,
        class_code,
        course_id,
        teacher_id,
        academic_year,
        term,
        section,
        room,
        capacity,
        start_date,
        end_date,
        status
    )
SELECT 1003,
    'BE08-CLS-PRG-2027-A',
    c.course_id,
    t.teacher_id,
    '2026-2027',
    'Semester 2',
    'A',
    'Programming Lab 01',
    30,
    '2027-01-05',
    '2027-05-30',
    'scheduled'
FROM courses c
    CROSS JOIN teachers t
WHERE c.course_code = 'BE08-PRG101'
    AND t.employee_number = 'BE08-EMP-001';
-- --------------------------------------------------
-- 5. Enroll students in Database Fundamentals
-- First 19 BE08 students are enrolled.
-- --------------------------------------------------
INSERT IGNORE INTO enrollments (
        student_id,
        class_id,
        enrollment_date,
        enrollment_status
    )
SELECT s.student_id,
    c.class_id,
    '2027-01-05',
    'enrolled'
FROM students s
    CROSS JOIN classes c
WHERE s.admission_number BETWEEN 'BE08-2026-001' AND 'BE08-2026-019'
    AND c.class_code = 'BE08-CLS-DB-2027-A'
    AND NOT EXISTS (
        SELECT 1
        FROM enrollments e
        WHERE e.student_id = s.student_id
            AND e.class_id = c.class_id
    );
-- --------------------------------------------------
-- 6. Enroll first 10 students in Web Development
-- --------------------------------------------------
INSERT IGNORE INTO enrollments (
        student_id,
        class_id,
        enrollment_date,
        enrollment_status
    )
SELECT s.student_id,
    c.class_id,
    '2027-01-05',
    'enrolled'
FROM students s
    CROSS JOIN classes c
WHERE s.admission_number BETWEEN 'BE08-2026-001' AND 'BE08-2026-010'
    AND c.class_code = 'BE08-CLS-WEB-2027-A'
    AND NOT EXISTS (
        SELECT 1
        FROM enrollments e
        WHERE e.student_id = s.student_id
            AND e.class_id = c.class_id
    );
-- --------------------------------------------------
-- 7. Enroll remaining 9 students in Programming Logic
-- --------------------------------------------------
INSERT IGNORE INTO enrollments (
        student_id,
        class_id,
        enrollment_date,
        enrollment_status
    )
SELECT s.student_id,
    c.class_id,
    '2027-01-05',
    'enrolled'
FROM students s
    CROSS JOIN classes c
WHERE s.admission_number BETWEEN 'BE08-2026-011' AND 'BE08-2026-019'
    AND c.class_code = 'BE08-CLS-PRG-2027-A'
    AND NOT EXISTS (
        SELECT 1
        FROM enrollments e
        WHERE e.student_id = s.student_id
            AND e.class_id = c.class_id
    );
-- --------------------------------------------------
-- 8. Insert attendance for the new enrollments
-- Two attendance dates per new enrollment.
-- --------------------------------------------------
INSERT IGNORE INTO student_attendance (
        enrollment_id,
        attendance_date,
        attendance_status,
        remarks
    )
SELECT e.enrollment_id,
    d.attendance_date,
    CASE
        MOD(e.enrollment_id + d.session_number, 7)
        WHEN 0 THEN 'absent'
        WHEN 1 THEN 'late'
        WHEN 2 THEN 'excused'
        ELSE 'present'
    END,
    CASE
        MOD(e.enrollment_id + d.session_number, 7)
        WHEN 0 THEN 'Absent for the scheduled session.'
        WHEN 1 THEN 'Arrived after the scheduled start.'
        WHEN 2 THEN 'Absence approved by the school.'
        ELSE NULL
    END
FROM enrollments e
    INNER JOIN classes c ON e.class_id = c.class_id
    CROSS JOIN (
        SELECT DATE('2027-01-06') AS attendance_date,
            1 AS session_number
        UNION ALL
        SELECT DATE('2027-01-07'),
            2
    ) AS d
WHERE c.class_code IN (
        'BE08-CLS-DB-2027-A',
        'BE08-CLS-WEB-2027-A',
        'BE08-CLS-PRG-2027-A'
    )
    AND NOT EXISTS (
        SELECT 1
        FROM student_attendance a
        WHERE a.enrollment_id = e.enrollment_id
            AND a.attendance_date = d.attendance_date
    );
-- --------------------------------------------------
-- 9. Verify data insertion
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