-- Day 16 - Safe UPDATE practice
-- Professional workflow: SELECT before -> UPDATE with WHERE -> SELECT after
PRAGMA foreign_keys = ON;


-- ============================================================
-- Update 1: Student city was written incorrectly
-- Business case: Rijon city should be Prishtina, not Vushtrri
-- ============================================================
SELECT * FROM students WHERE student_id = 1;

UPDATE students
SET city = 'Prishtina'
WHERE student_id = 1;

SELECT * FROM students WHERE student_id = 1;


-- ============================================================
-- Update 2: Student email was entered incorrectly
-- ============================================================
SELECT * FROM students WHERE student_id = 1;

UPDATE students
SET email = 'rijon.tahiri@email.com'
WHERE student_id = 1;

SELECT * FROM students WHERE student_id = 1;


-- ============================================================
-- Update 3: Program moved from planned to active
-- ============================================================
SELECT * FROM programs WHERE program_id = 1;

UPDATE programs
SET status = 'active'
WHERE program_id = 1;

SELECT * FROM programs WHERE program_id = 1;


-- ============================================================
-- Update 4: Student dropped from the program (SOFT DELETE pattern)
-- Do NOT delete the student. Keep history by changing enrollment status.
-- ============================================================
SELECT * FROM enrollments WHERE student_id = 5 AND program_id = 1;

UPDATE enrollments
SET status = 'dropped'
WHERE student_id = 5
  AND program_id = 1;

SELECT * FROM enrollments WHERE student_id = 5 AND program_id = 1;
SELECT * FROM students WHERE student_id = 5;


-- ============================================================
-- Update 5: Attendance marked absent by mistake
-- Change to present and add a correction note
-- ============================================================
SELECT * FROM attendance WHERE session_id = 1 AND student_id = 1;

UPDATE attendance
SET status = 'present',
    notes = 'Corrected: was marked absent by mistake'
WHERE session_id = 1
  AND student_id = 1;

SELECT * FROM attendance WHERE session_id = 1 AND student_id = 1;


-- ============================================================
-- Update 6: Submission score corrected after review
-- ============================================================
SELECT * FROM submissions WHERE assignment_id = 1 AND student_id = 4;

UPDATE submissions
SET score = 78,
    feedback = 'Score corrected after review. Improved WHERE examples.'
WHERE assignment_id = 1
  AND student_id = 4;

SELECT * FROM submissions WHERE assignment_id = 1 AND student_id = 4;


-- ============================================================
-- Update 7: Normalize inconsistent city values
-- Prishtine / prishtina -> Prishtina
-- NEVER run UPDATE without WHERE (would change every student)
-- ============================================================
SELECT student_id, first_name, last_name, city
FROM students
WHERE lower(city) IN ('prishtine', 'prishtina')
   OR city = 'Prishtine';

UPDATE students
SET city = 'Prishtina'
WHERE lower(trim(city)) IN ('prishtine', 'prishtina');

SELECT student_id, first_name, last_name, city
FROM students
ORDER BY student_id;


-- Final check: never do this
-- UPDATE students SET city = 'Prishtina';
-- (no WHERE = updates ALL rows = dangerous)
