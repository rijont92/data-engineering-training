-- =====================================
-- ALTER 1
-- Add phone numbers to students
-- =====================================

ALTER TABLE students
ADD COLUMN phone_number VARCHAR(20);


UPDATE students
SET phone_number = '049111111'
WHERE student_id = 1;


UPDATE students
SET phone_number = '049222222'
WHERE student_id = 2;


UPDATE students
SET phone_number = '049333333'
WHERE student_id = 3;


UPDATE students
SET phone_number = '049444444'
WHERE student_id = 4;


SELECT 
    student_id,
    first_name,
    phone_number
FROM students;



-- =====================================
-- ALTER 2
-- Add Github usernames
-- =====================================

ALTER TABLE students
ADD COLUMN github_username VARCHAR(100);



UPDATE students
SET github_username = 'rijon-tahiri'
WHERE student_id = 1;


UPDATE students
SET github_username = 'ardit-dev'
WHERE student_id = 2;


UPDATE students
SET github_username = 'era-code'
WHERE student_id = 3;


UPDATE students
SET github_username = 'dren-python'
WHERE student_id = 4;



SELECT
    student_id,
    first_name,
    github_username
FROM students;



-- =====================================
-- ALTER 3
-- Add submission review status
-- =====================================

ALTER TABLE submissions
ADD COLUMN review_status VARCHAR(30);



UPDATE submissions
SET review_status = 'reviewed'
WHERE submission_id = 1;


UPDATE submissions
SET review_status = 'not reviewed'
WHERE submission_id = 2;


UPDATE submissions
SET review_status = 'needs revision'
WHERE submission_id = 3;


UPDATE submissions
SET review_status = 'not reviewed'
WHERE submission_id = 4;


UPDATE submissions
SET review_status = 'reviewed'
WHERE submission_id = 5;


UPDATE submissions
SET review_status = 'not reviewed'
WHERE submission_id = 6;



SELECT
    submission_id,
    score,
    review_status
FROM submissions;



-- =====================================
-- ALTER 4
-- Add reviewed date
-- =====================================

ALTER TABLE submissions
ADD COLUMN reviewed_at DATE;



UPDATE submissions
SET reviewed_at = '2026-07-28'
WHERE submission_id IN (1,3,5);



SELECT
    submission_id,
    review_status,
    reviewed_at
FROM submissions;



-- =====================================
-- ALTER 5
-- Add attendance correction tracking
-- =====================================

ALTER TABLE attendance
ADD COLUMN corrected_at DATE;



UPDATE attendance
SET corrected_at = '2026-07-28'
WHERE attendance_id = 3;



UPDATE attendance
SET corrected_at = '2026-07-28'
WHERE attendance_id = 5;



SELECT
    attendance_id,
    status,
    corrected_at
FROM attendance;



-- =====================================
-- ALTER 6
-- Add difficulty level to programs
-- =====================================

ALTER TABLE programs
ADD COLUMN difficulty_level VARCHAR(50);



UPDATE programs
SET difficulty_level = 'intermediate'
WHERE program_id = 1;



SELECT
    program_id,
    program_name,
    difficulty_level
FROM programs;



-- =====================================
-- ALTER 7
-- Add task type to assignments
-- =====================================

ALTER TABLE assignments
ADD COLUMN task_type VARCHAR(50);



UPDATE assignments
SET task_type = 'SQL'
WHERE assignment_id = 1;


UPDATE assignments
SET task_type = 'Pipeline'
WHERE assignment_id = 2;


UPDATE assignments
SET task_type = 'Python'
WHERE assignment_id = 3;


UPDATE assignments
SET task_type = 'Databricks Prep'
WHERE assignment_id = 4;



SELECT
    assignment_id,
    title,
    task_type
FROM assignments;