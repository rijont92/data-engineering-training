-- Day 16 - DELETE practice and foreign key protection
-- Hard delete removes the row. Soft delete keeps history by changing status.
PRAGMA foreign_keys = ON;


-- ============================================================
-- Soft delete (SAFE for training history)
-- Student Blend dropped: keep the student row, mark enrollment dropped.
-- ============================================================
SELECT enrollment_id, student_id, program_id, status
FROM enrollments
WHERE student_id = 5 AND program_id = 1;

UPDATE enrollments
SET status = 'dropped'
WHERE student_id = 5
  AND program_id = 1;

SELECT enrollment_id, student_id, program_id, status
FROM enrollments
WHERE student_id = 5 AND program_id = 1;

-- Student row still exists (history protected)
SELECT student_id, first_name, last_name, email
FROM students
WHERE student_id = 5;


-- ============================================================
-- UNSAFE attempt 1: Delete a student who has attendance + submissions
-- Expected result: FOREIGN KEY constraint failed
-- Why unsafe: attendance and submissions still reference this student.
-- Keep commented so the full script can finish; uncomment to demo the error.
-- ============================================================
SELECT student_id, first_name, last_name FROM students WHERE student_id = 1;
SELECT COUNT(*) AS attendance_rows FROM attendance WHERE student_id = 1;
SELECT COUNT(*) AS submission_rows FROM submissions WHERE student_id = 1;

-- DELETE FROM students WHERE student_id = 1;
-- Error expected: FOREIGN KEY constraint failed


-- ============================================================
-- UNSAFE attempt 2: Delete an assignment that already has submissions
-- Expected result: FOREIGN KEY constraint failed
-- Why unsafe: submissions still reference this assignment.
-- ============================================================
SELECT assignment_id, title FROM assignments WHERE assignment_id = 1;
SELECT COUNT(*) AS submission_rows FROM submissions WHERE assignment_id = 1;

-- DELETE FROM assignments WHERE assignment_id = 1;
-- Error expected: FOREIGN KEY constraint failed


-- ============================================================
-- SAFE hard delete: Temporary Draft Assignment has NO submissions
-- Why safe: no child history depends on this draft assignment.
-- ============================================================
SELECT * FROM assignments WHERE assignment_id = 4;
SELECT COUNT(*) AS linked_submissions
FROM submissions
WHERE assignment_id = 4;

DELETE FROM assignments
WHERE assignment_id = 4;

SELECT * FROM assignments WHERE assignment_id = 4;


-- ============================================================
-- SAFE hard delete: Test Student has no enrollments/attendance/submissions
-- Why safe: isolated test record with no training history.
-- ============================================================
SELECT * FROM students WHERE student_id = 7;
SELECT COUNT(*) AS enrollments FROM enrollments WHERE student_id = 7;
SELECT COUNT(*) AS attendance FROM attendance WHERE student_id = 7;
SELECT COUNT(*) AS submissions FROM submissions WHERE student_id = 7;

DELETE FROM students
WHERE student_id = 7;

SELECT * FROM students WHERE student_id = 7;


-- ============================================================
-- Summary
-- Hard delete: removes the row completely.
-- Soft delete: keeps the row, changes status (example: dropped).
-- In training systems, students/submissions/attendance/scores are history,
-- so soft delete is usually safer than hard delete.
-- ============================================================
