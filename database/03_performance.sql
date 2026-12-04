USE school_management;
-- --------------------------------------------------
-- 1. Inspect the student phone column
-- --------------------------------------------------
SHOW INDEX
FROM students;
-- --------------------------------------------------
-- 2. EXPLAIN before adding the index
-- The phone column does not have an index yet.
-- --------------------------------------------------
EXPLAIN
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    phone
FROM students
WHERE phone = '03210001001'
LIMIT 5;
-- --------------------------------------------------
-- 3. Create the phone index only if it is missing
-- --------------------------------------------------
SET @be08_index_exists = (
        SELECT COUNT(*)
        FROM information_schema.statistics
        WHERE table_schema = DATABASE()
            AND table_name = 'students'
            AND index_name = 'idx_be08_students_phone'
    );
SET @be08_index_sql = IF(
        @be08_index_exists = 0,
        'ALTER TABLE students ADD INDEX idx_be08_students_phone (phone)',
        'SELECT ''Index idx_be08_students_phone already exists'' AS index_status'
    );
PREPARE be08_index_statement
FROM @be08_index_sql;
EXECUTE be08_index_statement;
DEALLOCATE PREPARE be08_index_statement;
-- --------------------------------------------------
-- 4. Update table statistics
-- --------------------------------------------------
ANALYZE TABLE students;
-- --------------------------------------------------
-- 5. Verify that the index exists
-- --------------------------------------------------
SHOW INDEX
FROM students;
-- --------------------------------------------------
-- 6. EXPLAIN after adding the index
-- Allow the MySQL optimizer to choose the access path.
-- --------------------------------------------------
EXPLAIN
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    phone
FROM students
WHERE phone = '03210001001'
LIMIT 5;
-- --------------------------------------------------
-- 7. Demonstrate the indexed execution plan
-- FORCE INDEX makes the index usage visible even
-- when the demonstration table is relatively small.
-- --------------------------------------------------
EXPLAIN
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    phone
FROM students FORCE INDEX (idx_be08_students_phone)
WHERE phone = '03210001001'
LIMIT 5;
-- --------------------------------------------------
-- 8. Execute the actual indexed search
-- --------------------------------------------------
SELECT student_id,
    admission_number,
    first_name,
    last_name,
    phone
FROM students FORCE INDEX (idx_be08_students_phone)
WHERE phone = '03210001001'
LIMIT 5;