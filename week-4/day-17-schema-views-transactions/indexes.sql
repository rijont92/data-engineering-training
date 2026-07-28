-- =====================================
-- Index 1
-- Find submissions by student faster
-- =====================================

CREATE INDEX idx_submissions_student_id

ON submissions(student_id);



-- =====================================
-- Index 2
-- Find submissions by assignment faster
-- =====================================

CREATE INDEX idx_submissions_assignment_id

ON submissions(assignment_id);



-- =====================================
-- Index 3
-- Find attendance by session faster
-- =====================================

CREATE INDEX idx_attendance_session_id

ON attendance(session_id);



-- =====================================
-- Index 4
-- Find attendance by student faster
-- =====================================

CREATE INDEX idx_attendance_student_id

ON attendance(student_id);



-- =====================================
-- Index 5
-- Find enrollments by program faster
-- =====================================

CREATE INDEX idx_enrollments_program_id

ON enrollments(program_id);



-- Check created indexes

SHOW INDEX FROM submissions;

SHOW INDEX FROM attendance;

SHOW INDEX FROM enrollments;