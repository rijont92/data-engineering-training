START TRANSACTION;

-- Update a student's status temporarily
UPDATE students
SET student_status = 'completed'
WHERE student_id = 1;

-- Check temporary result before rollback
SELECT 
    student_id,
    CONCAT(first_name, ' ', last_name) AS student_name,
    student_status
FROM students
WHERE student_id = 1;


-- Undo the update
ROLLBACK;

-- Check result after rollback
SELECT 
    student_id,
    CONCAT(first_name, ' ', last_name) AS student_name,
    student_status
FROM students
WHERE student_id = 1;


-- ------------

START TRANSACTION;

-- Update student's city
UPDATE students
SET city = 'Prishtina'
WHERE student_id = 2;

-- Check temporary result before commit
SELECT
    student_id,
    CONCAT(first_name, ' ', last_name) AS student_name,
    city
FROM students
WHERE student_id = 2;

-- Save the change permanently
COMMIT;


-- Check result after commit
SELECT
    student_id,
    CONCAT(first_name, ' ', last_name) AS student_name,
    city
FROM students
WHERE student_id = 2;

-- ----------


START TRANSACTION;

-- Dangerous delete test
-- This would remove all inactive students
DELETE FROM students
WHERE student_status = 'inactive';

-- Check temporary result before rollback
SELECT *
FROM students
WHERE student_status = 'inactive';

-- Cancel the delete
ROLLBACK;


-- Check result after rollback
SELECT *
FROM students
WHERE student_status = 'inactive';