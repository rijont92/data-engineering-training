
-- indexes.sql


-- ==========================================
-- 1. Index on students email
-- ==========================================

CREATE INDEX idx_students_email
ON students(email);

-- Reason:
-- Email përdoret shpesh për kërkim të një studenti.
-- Email është UNIQUE, por ky index e bën kërkimin më të shpejtë.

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
-- student_id përdoret shpesh në JOIN me students.
-- Ndihmon kur kërkojmë programet e një studenti.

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
-- Program reports shpesh grupojnë studentët sipas programit.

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
-- Attendance summary kërkon shpesh të gjitha attendance records
-- për një student.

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
-- Ndihmon kur kërkojmë pjesëmarrjen në një session specifik.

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
-- Shumë raporte matin performancën e studentëve
-- duke përdorur submissions.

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
-- Ndihmon kur kontrollojmë kush ka dorëzuar një assignment.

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
-- Përdoret në raporte që kërkojnë studentët
-- me rezultate të ulëta ose të larta.

-- Query that benefits:
-- SELECT *
-- FROM submissions
-- WHERE score < 70;