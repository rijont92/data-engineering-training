
-- TEST 1: Duplicate student email
-- Expected result: FAIL
-- Reason: students.email has UNIQUE constraint
INSERT INTO students
(first_name, last_name, date_of_birth, email, phone, city, registration_date, student_status)
VALUES
('Test', 'Student', '2008-01-01', 'rijon@gmail.com',
 '049999999', 'Prishtina', '2026-07-30', 'active');



-- TEST 2: Duplicate attendance
-- Expected result: FAIL
-- Reason: attendance table has UNIQUE(student_id, session_id)
-- A student cannot have two attendance records
-- for the same session.
INSERT INTO attendance
(student_id, session_id, attendance_status, notes)
VALUES
(1, 1, 'present', 'Duplicate attendance test');



-- TEST 3: Duplicate submission
-- Expected result: FAIL
-- Reason: submissions table has UNIQUE(student_id, assignment_id)
-- A student cannot submit the same assignment twice.
INSERT INTO submissions
(student_id, assignment_id, github_url, submitted_at, score, feedback, submission_status)
VALUES
(1, 1,
'https://github.com/test/duplicate',
'2026-07-30 10:00:00',
90,
'Duplicate submission test',
'submitted');



-- TEST 4: Score above 100
-- Expected result: FAIL
-- Reason: submissions.score has CHECK constraint
-- score must be between 0 and 100.
INSERT INTO submissions
(student_id, assignment_id, github_url, submitted_at, score, feedback, submission_status)
VALUES
(3, 3,
'https://github.com/test/high-score',
'2026-07-30 10:00:00',
150,
'Invalid score',
'submitted');



-- TEST 5: Negative score
-- Expected result: FAIL
-- Reason: submissions.score cannot be negative.
-- CHECK(score >= 0 AND score <= 100)
INSERT INTO submissions
(student_id, assignment_id, github_url, submitted_at, score, feedback, submission_status)
VALUES
(4, 3,
'https://github.com/test/negative-score',
'2026-07-30 10:00:00',
-20,
'Negative score test',
'submitted');



-- TEST 6: Invalid attendance status
-- Expected result: FAIL
-- Reason: attendance_status only allows:
-- present, absent, late, excused
INSERT INTO attendance
(student_id, session_id, attendance_status, notes)
VALUES
(2, 2, 'unknown',
'Invalid attendance status');



-- TEST 7: Submission with non-existing student
-- Expected result: FAIL
-- Reason: submissions.student_id is a foreign key
-- referencing students(student_id)
-- Student 999 does not exist.
INSERT INTO submissions
(student_id, assignment_id, github_url, submitted_at, score, feedback, submission_status)
VALUES
(999, 1,
'https://github.com/test/fake-student',
'2026-07-30 10:00:00',
80,
'Invalid student test',
'submitted');



-- TEST 8: Submission with non-existing assignment
-- Expected result: FAIL
-- Reason: submissions.assignment_id is a foreign key
-- referencing assignments(assignment_id)
-- Assignment 999 does not exist.
INSERT INTO submissions
(student_id, assignment_id, github_url, submitted_at, score, feedback, submission_status)
VALUES
(1, 999,
'https://github.com/test/fake-assignment',
'2026-07-30 10:00:00',
80,
'Invalid assignment test',
'submitted');



-- TEST 9: Attendance with non-existing session
-- Expected result: FAIL
-- Reason: attendance.session_id is a foreign key
-- referencing sessions(session_id)
-- Session 999 does not exist.
INSERT INTO attendance
(student_id, session_id, attendance_status, notes)
VALUES
(1, 999,
'present',
'Invalid session test');