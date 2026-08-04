-- 1. Student Program Overview View
-- Shows students and the programs they are enrolled in

CREATE OR REPLACE VIEW student_program_overview AS
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email,
    s.city,
    p.program_name,
    e.enrollment_status,
    e.enrollment_date
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN programs p
    ON e.program_id = p.program_id;


-- 2. Student Submission Overview View
-- Shows student submission performance

CREATE OR REPLACE VIEW student_submission_overview AS
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    a.title AS assignment_title,
    p.program_name,
    sub.score,
    sub.feedback,
    sub.submission_status,
    sub.submitted_at
FROM submissions sub
JOIN students s
    ON sub.student_id = s.student_id
JOIN assignments a
    ON sub.assignment_id = a.assignment_id
JOIN programs p
    ON a.program_id = p.program_id;


-- 3. Student Attendance Summary View
-- Shows attendance statistics per student per program to avoid mixing programs

CREATE OR REPLACE VIEW student_attendance_summary AS
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    COUNT(a.attendance_id) AS total_sessions,
    SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN a.attendance_status = 'late' THEN 1 ELSE 0 END) AS late_count,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absent_count
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN programs p
    ON e.program_id = p.program_id
LEFT JOIN sessions ses
    ON p.program_id = ses.program_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
    AND ses.session_id = a.session_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    p.program_id,
    p.program_name;


-- 4. Student Risk Analysis View
-- Finds students who may need support, grouping by program and avoiding Cartesian products

CREATE OR REPLACE VIEW student_risk_analysis AS
WITH student_program_submissions AS (
    SELECT
        sub.student_id,
        a.program_id,
        AVG(sub.score) AS average_score
    FROM submissions sub
    JOIN assignments a ON sub.assignment_id = a.assignment_id
    GROUP BY sub.student_id, a.program_id
),
student_program_attendance AS (
    SELECT
        att.student_id,
        s.program_id,
        SUM(CASE WHEN att.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absences
    FROM attendance att
    JOIN sessions s ON att.session_id = s.session_id
    GROUP BY att.student_id, s.program_id
)
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    ROUND(sps.average_score, 2) AS average_score,
    COALESCE(spa.absences, 0) AS absences,
    CASE
        WHEN sps.average_score IS NULL
             OR sps.average_score < 70
             OR COALESCE(spa.absences, 0) >= 2
        THEN 'needs_support'
        ELSE 'low_risk'
    END AS risk_status
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN programs p ON e.program_id = p.program_id
LEFT JOIN student_program_submissions sps
    ON s.student_id = sps.student_id AND e.program_id = sps.program_id
LEFT JOIN student_program_attendance spa
    ON s.student_id = spa.student_id AND e.program_id = spa.program_id;


-- 5. Management Dashboard View
-- Overall program performance summary without Cartesian product duplication

CREATE OR REPLACE VIEW management_dashboard AS
WITH program_students AS (
    SELECT
        program_id,
        COUNT(student_id) AS total_students
    FROM enrollments
    GROUP BY program_id
),
program_submissions AS (
    SELECT
        a.program_id,
        ROUND(AVG(sub.score), 2) AS average_score,
        COUNT(sub.submission_id) AS total_submissions
    FROM assignments a
    JOIN submissions sub ON a.assignment_id = sub.assignment_id
    GROUP BY a.program_id
),
program_attendance AS (
    SELECT
        s.program_id,
        SUM(CASE WHEN att.attendance_status = 'present' THEN 1 ELSE 0 END) AS total_present,
        SUM(CASE WHEN att.attendance_status = 'absent' THEN 1 ELSE 0 END) AS total_absent
    FROM sessions s
    JOIN attendance att ON s.session_id = att.session_id
    GROUP BY s.program_id
)
SELECT
    p.program_name,
    COALESCE(ps.total_students, 0) AS total_students,
    COALESCE(sub.average_score, 0.00) AS average_score,
    COALESCE(sub.total_submissions, 0) AS total_submissions,
    COALESCE(att.total_present, 0) AS total_present,
    COALESCE(att.total_absent, 0) AS total_absent
FROM programs p
LEFT JOIN program_students ps ON p.program_id = ps.program_id
LEFT JOIN program_submissions sub ON p.program_id = sub.program_id
LEFT JOIN program_attendance att ON p.program_id = att.program_id;