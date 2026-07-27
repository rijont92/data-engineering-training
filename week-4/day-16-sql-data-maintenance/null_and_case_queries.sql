-- Day 16 - NULL handling, COALESCE, and CASE WHEN business logic
PRAGMA foreign_keys = ON;


-- ============================================================
-- NULL handling
-- Wrong:  WHERE feedback = NULL
-- Correct: WHERE feedback IS NULL / IS NOT NULL
-- ============================================================

-- Submissions where feedback is missing
SELECT
    submission_id,
    assignment_id,
    student_id,
    score,
    feedback
FROM submissions
WHERE feedback IS NULL;


-- Submissions that already have feedback
SELECT
    submission_id,
    assignment_id,
    student_id,
    score,
    feedback
FROM submissions
WHERE feedback IS NOT NULL;


-- Attendance rows where notes are missing
SELECT
    attendance_id,
    session_id,
    student_id,
    status,
    notes
FROM attendance
WHERE notes IS NULL;


-- Attendance rows with notes
SELECT
    attendance_id,
    session_id,
    student_id,
    status,
    notes
FROM attendance
WHERE notes IS NOT NULL;


-- ============================================================
-- COALESCE: make reports clearer when values are missing
-- ============================================================

-- Show "No feedback yet" when feedback is NULL
SELECT
    s.submission_id,
    st.first_name,
    st.last_name,
    a.title AS assignment_title,
    s.score,
    COALESCE(s.feedback, 'No feedback yet') AS feedback_status
FROM submissions s
INNER JOIN students st
    ON s.student_id = st.student_id
INNER JOIN assignments a
    ON s.assignment_id = a.assignment_id
ORDER BY a.assignment_id, st.student_id;


-- Show "No notes" when attendance notes are NULL
SELECT
    att.attendance_id,
    st.first_name,
    st.last_name,
    sess.session_title,
    att.status,
    COALESCE(att.notes, 'No notes') AS notes_status
FROM attendance att
INNER JOIN students st
    ON att.student_id = st.student_id
INNER JOIN sessions sess
    ON att.session_id = sess.session_id
ORDER BY sess.session_number, st.student_id;


-- ============================================================
-- CASE WHEN business logic
-- ============================================================

-- Rule: performance_level from submission score
-- >= 90 Excellent | >= 75 Good | >= 60 Needs Improvement | else At Risk
SELECT
    s.submission_id,
    st.first_name || ' ' || st.last_name AS student_name,
    a.title AS assignment_title,
    s.score,
    CASE
        WHEN s.score >= 90 THEN 'Excellent'
        WHEN s.score >= 75 THEN 'Good'
        WHEN s.score >= 60 THEN 'Needs Improvement'
        ELSE 'At Risk'
    END AS performance_level
FROM submissions s
INNER JOIN students st
    ON s.student_id = st.student_id
INNER JOIN assignments a
    ON s.assignment_id = a.assignment_id
ORDER BY s.score DESC;


-- Rule: attendance_category from attendance status
-- present = Attended | late = Partial Presence | absent = Missed Session
SELECT
    att.attendance_id,
    st.first_name || ' ' || st.last_name AS student_name,
    sess.session_title,
    att.status,
    CASE
        WHEN att.status = 'present' THEN 'Attended'
        WHEN att.status = 'late' THEN 'Partial Presence'
        WHEN att.status = 'absent' THEN 'Missed Session'
        ELSE 'Unknown'
    END AS attendance_category
FROM attendance att
INNER JOIN students st
    ON att.student_id = st.student_id
INNER JOIN sessions sess
    ON att.session_id = sess.session_id
ORDER BY sess.session_number, st.student_id;


-- Rule: enrollment_risk from enrollment status
-- active = Low Risk | dropped = High Risk | completed = No Risk
SELECT
    e.enrollment_id,
    st.first_name || ' ' || st.last_name AS student_name,
    p.program_name,
    e.status,
    CASE
        WHEN e.status = 'active' THEN 'Low Risk'
        WHEN e.status = 'dropped' THEN 'High Risk'
        WHEN e.status = 'completed' THEN 'No Risk'
        ELSE 'Review Needed'
    END AS enrollment_risk
FROM enrollments e
INNER JOIN students st
    ON e.student_id = st.student_id
INNER JOIN programs p
    ON e.program_id = p.program_id
ORDER BY
    CASE e.status
        WHEN 'dropped' THEN 1
        WHEN 'active' THEN 2
        ELSE 3
    END,
    st.last_name;
