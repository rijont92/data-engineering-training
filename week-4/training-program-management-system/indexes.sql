-- indexes.sql


-- ==========================================
-- 1. Index on students email
-- ==========================================

CREATE INDEX idx_students_email
ON students(email);

-- Reason:
-- Email is frequently used to search for a student.
-- Email is UNIQUE, but this index makes queries faster.

-- Query that benefits:
-- SELECT *
-- FROM students
-- WHERE email = 'rijon@gmail.com';



-- ==========================================
-- 2. Index on enrollments student_id
-- ==========================================

CREATE INDEX idx_enrollments_student
ON enrollments(student_id);

-- Reason:
-- student_id is frequently used in JOINs with students.
-- Helps when searching for a student's enrolled programs.

-- Query that benefits:
-- SELECT *
-- FROM enrollments e
-- JOIN students s
-- ON e.student_id = s.student_id;



-- ==========================================
-- 3. Index on enrollments program_id
-- ==========================================

CREATE INDEX idx_enrollments_program
ON enrollments(program_id);

-- Reason:
-- Program reports frequently group students by program.

-- Query that benefits:
-- SELECT program_id, COUNT(student_id)
-- FROM enrollments
-- GROUP BY program_id;



-- ==========================================
-- 4. Index on attendance student_id
-- ==========================================

CREATE INDEX idx_attendance_student
ON attendance(student_id);

-- Reason:
-- Attendance summaries frequently retrieve all attendance records for a student.

-- Query that benefits:
-- SELECT *
-- FROM attendance
-- WHERE student_id = 1;



-- ==========================================
-- 5. Index on attendance session_id
-- ==========================================

CREATE INDEX idx_attendance_session
ON attendance(session_id);

-- Reason:
-- Helps when searching for attendance in a specific session.

-- Query that benefits:
-- SELECT *
-- FROM attendance
-- WHERE session_id = 3;



-- ==========================================
-- 6. Index on submissions student_id
-- ==========================================

CREATE INDEX idx_submissions_student
ON submissions(student_id);

-- Reason:
-- Many reports measure student performance using submissions.

-- Query that benefits:
-- SELECT AVG(score)
-- FROM submissions
-- WHERE student_id = 1;



-- ==========================================
-- 7. Index on submissions assignment_id
-- ==========================================

CREATE INDEX idx_submissions_assignment
ON submissions(assignment_id);

-- Reason:
-- Helps when checking who has submitted a specific assignment.

-- Query that benefits:
-- SELECT *
-- FROM submissions
-- WHERE assignment_id = 5;



-- ==========================================
-- 8. Index on submissions score
-- ==========================================

CREATE INDEX idx_submissions_score
ON submissions(score);

-- Reason:
-- Used in reports that search for students with high or low scores.

-- Query that benefits:
-- SELECT *
-- FROM submissions
-- WHERE score < 70;