-- Correct a student city
SELECT * FROM students;

UPDATE students
SET city  = 'Vushtrri'
WHERE student_id = 1; 

SELECT * FROM students;


-- Update a wrong email.
SELECT * FROM students;

UPDATE students
SET email = 'urim@gmail.com'
WHERE student_id = 6;

SELECT * FROM students;


-- Change a program status
SELECT * FROM programs;

UPDATE programs
SET program_status = 'completed'
WHERE program_id = 2;

SELECT * FROM programs;


-- Mark a student as dropped without deleting the student.
SELECT * FROM students;

UPDATE students
SET student_status = 'dropped'
WHERE student_id = 9;

SELECT * FROM students;

-- Correct attendance from absent to present.
SELECT * FROM attendance;

UPDATE attendance
SET attendance_status = 'present'
WHERE attendance_id = 5;

SELECT * FROM attendance;


-- Add feedback to a submission where feedback is missing.
SELECT * FROM submissions;

UPDATE submissions
SET feedback = 'Exellent work'
WHERE submission_id = 3;

SELECT * FROM submissions;


-- Update a score after review.
SELECT * FROM submissions;

UPDATE submissions
SET score = 90
WHERE submission_id = 5;

SELECT * FROM submissions;


-- Normalize inconsistent city names.

SELECT * FROM students;

UPDATE students
SET city = 'Prishtina'
WHERE LOWER(city) IN ('prishtina', 'prishtinë', 'pr');

UPDATE students
SET city = 'Vushtrri'
WHERE LOWER(city) IN ('vushtrri', 'vushtrria');



-- Test a dangerous delete and explain why it should not be done.
-- To prevent actual data loss, we wrap it in a transaction and rollback.
START TRANSACTION;

SELECT * FROM students;

-- DANGEROUS DELETE
-- This deletes every student from the table
DELETE FROM students;

-- Check that table is indeed empty in this transaction context
SELECT * FROM students;

-- Cancel the delete to restore student records safely
ROLLBACK;

-- Verify all students are safely restored
SELECT * FROM students;