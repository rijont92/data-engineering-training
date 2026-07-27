-- Day 16 - LEFT JOIN missing data reports
-- INNER JOIN only shows matches. LEFT JOIN keeps students even when related rows are missing.
PRAGMA foreign_keys = ON;


-- ============================================================
-- 1) All students and their submissions (including students with no submission)
-- ============================================================
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    sub.submission_id,
    sub.assignment_id,
    sub.score
FROM students s
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
ORDER BY s.student_id, sub.assignment_id;


-- ============================================================
-- 2) Students who did not submit a specific assignment (assignment_id = 1)
-- Why LEFT JOIN: INNER JOIN would hide students with no matching submission.
-- ============================================================
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    a.title AS assignment_title
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN assignments a
    ON e.program_id = a.program_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
   AND a.assignment_id = sub.assignment_id
WHERE a.assignment_id = 1
  AND e.status = 'active'
  AND sub.submission_id IS NULL;


-- ============================================================
-- 3) Students who have no feedback yet (submitted, but feedback IS NULL)
-- ============================================================
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    a.title AS assignment_title,
    sub.score,
    COALESCE(sub.feedback, 'No feedback yet') AS feedback_status
FROM students s
INNER JOIN submissions sub
    ON s.student_id = sub.student_id
INNER JOIN assignments a
    ON sub.assignment_id = a.assignment_id
WHERE sub.feedback IS NULL
ORDER BY a.assignment_id, s.student_id;


-- ============================================================
-- 4) Enrolled students with missing attendance for session 3
-- ============================================================
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    sess.session_title,
    sess.session_date
FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER JOIN sessions sess
    ON e.program_id = sess.program_id
LEFT JOIN attendance att
    ON s.student_id = att.student_id
   AND sess.session_id = att.session_id
WHERE sess.session_id = 3
  AND e.status = 'active'
  AND att.attendance_id IS NULL;


-- ============================================================
-- 5) Students with no submissions at all
-- ============================================================
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    sub.submission_id
FROM students s
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
WHERE sub.submission_id IS NULL;


-- ============================================================
-- Why INNER JOIN would hide missing records
-- ============================================================
-- Example contrast for assignment 1:
-- INNER JOIN submissions only returns students who already submitted.
-- LEFT JOIN + WHERE submission_id IS NULL finds students who did NOT submit.
SELECT
    s.student_id,
    s.first_name,
    s.last_name,
    sub.submission_id
FROM students s
INNER JOIN submissions sub
    ON s.student_id = sub.student_id
WHERE sub.assignment_id = 1;
-- Era Shala (student 6) is missing here because she has no assignment 1 submission.
