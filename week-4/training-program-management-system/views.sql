
-- 1. Student Program Overview View
-- Shows students and the programs they are enrolled in

CREATE VIEW student_program_overview AS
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

CREATE VIEW student_submission_overview AS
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
-- Shows attendance statistics per student

CREATE VIEW student_attendance_summary AS
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(a.attendance_id) AS total_sessions,
    SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN a.attendance_status = 'late' THEN 1 ELSE 0 END) AS late_count,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absent_count
FROM students s
LEFT JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name;


-- 4. Student Risk Analysis View
-- Finds students who may need support

CREATE VIEW student_risk_analysis AS
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ROUND(AVG(sub.score),2) AS average_score,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absences,
    CASE
        WHEN AVG(sub.score) < 70
             OR SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) >= 2
        THEN 'needs_support'
        ELSE 'low_risk'
    END AS risk_status
FROM students s
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name;


-- 5. Management Dashboard View
-- Overall program performance summary

CREATE VIEW management_dashboard AS
SELECT
    p.program_name,
    COUNT(DISTINCT e.student_id) AS total_students,
    ROUND(AVG(sub.score),2) AS average_score,
    COUNT(DISTINCT sub.submission_id) AS total_submissions,
    SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END) AS total_present,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS total_absent
FROM programs p
LEFT JOIN enrollments e
    ON p.program_id = e.program_id
LEFT JOIN submissions sub
    ON e.student_id = sub.student_id
LEFT JOIN attendance a
    ON e.student_id = a.student_id
GROUP BY
    p.program_id,
    p.program_name;