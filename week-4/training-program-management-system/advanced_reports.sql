-- Average score by student.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ROUND(AVG(sub.score), 2) AS average_score
FROM students s
JOIN submissions sub ON s.student_id = sub.student_id
GROUP BY s.student_id, s.first_name, s.last_name;


-- Average score by assignment.
SELECT
    a.title,
    a.assignment_type,
    ROUND(AVG(sub.score), 2) AS average_score
FROM assignments a
JOIN submissions sub ON a.assignment_id = sub.assignment_id
GROUP BY a.assignment_id, a.title, a.assignment_type;


-- Attendance summary by student per program to avoid mixing different programs' data.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    COUNT(a.attendance_id) AS total_sessions,
    SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END) AS present,
    SUM(CASE WHEN a.attendance_status = 'late' THEN 1 ELSE 0 END) AS late,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absent,
    SUM(CASE WHEN a.attendance_status = 'excused' THEN 1 ELSE 0 END) AS excused
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN programs p ON e.program_id = p.program_id
LEFT JOIN sessions ses ON p.program_id = ses.program_id
LEFT JOIN attendance a ON s.student_id = a.student_id AND ses.session_id = a.session_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    p.program_id,
    p.program_name
ORDER BY
    p.program_name,
    student_name;


-- Submission count by student.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(sub.submission_id) AS submission_count
FROM students s
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
ORDER BY
    submission_count DESC;


-- Missing submission count by student.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(a.assignment_id) - COUNT(sub.submission_id) AS missing_submissions
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN assignments a
    ON e.program_id = a.program_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
    AND a.assignment_id = sub.assignment_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
ORDER BY
    missing_submissions DESC;


-- Feedback missing count.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(sub.submission_id) AS missing_feedback_count
FROM students s
JOIN submissions sub
    ON s.student_id = sub.student_id
WHERE sub.feedback IS NULL
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name;


-- Program performance summary.
-- Avoids mixing other programs' submissions by joining submissions via assignments.
SELECT
    p.program_name,
    COUNT(DISTINCT e.student_id) AS total_students,
    COUNT(sub.submission_id) AS total_submissions,
    ROUND(AVG(sub.score), 2) AS average_score
FROM programs p
LEFT JOIN enrollments e
    ON p.program_id = e.program_id
LEFT JOIN assignments a
    ON p.program_id = a.program_id
LEFT JOIN submissions sub
    ON e.student_id = sub.student_id
    AND a.assignment_id = sub.assignment_id
GROUP BY
    p.program_id,
    p.program_name;


-- Students with average score below 70.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ROUND(AVG(sub.score), 2) AS average_score
FROM students s
JOIN submissions sub
    ON s.student_id = sub.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
HAVING
    AVG(sub.score) < 70
ORDER BY
    average_score ASC;


-- Students with 2 or more absences.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(a.attendance_id) AS absence_count
FROM students s
JOIN attendance a
    ON s.student_id = a.student_id
WHERE a.attendance_status = 'absent'
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
HAVING
    COUNT(a.attendance_id) >= 2
ORDER BY
    absence_count DESC;


-- Students who need support.
-- Groups by program, prevents Cartesian products, and handles missing/NULL scores first.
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
    COALESCE(spa.absences, 0) AS absences
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN programs p ON e.program_id = p.program_id
LEFT JOIN student_program_submissions sps
    ON s.student_id = sps.student_id AND e.program_id = sps.program_id
LEFT JOIN student_program_attendance spa
    ON s.student_id = spa.student_id AND e.program_id = spa.program_id
WHERE sps.average_score IS NULL
   OR sps.average_score < 70
   OR COALESCE(spa.absences, 0) >= 2
ORDER BY
    p.program_name,
    average_score ASC;


-- Students who look ready for the next phase.
-- Groups by program, prevents Cartesian products, and checks that they have submissions.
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
    COALESCE(spa.absences, 0) AS absences
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN programs p ON e.program_id = p.program_id
JOIN student_program_submissions sps
    ON s.student_id = sps.student_id AND e.program_id = sps.program_id
LEFT JOIN student_program_attendance spa
    ON s.student_id = spa.student_id AND e.program_id = spa.program_id
WHERE sps.average_score >= 85
  AND COALESCE(spa.absences, 0) < 2
ORDER BY
    p.program_name,
    average_score DESC;


-- Program-level summary that includes students, attendance, scores, and missing work.
-- Uses separate aggregations to avoid Cartesian product duplication.
WITH program_students AS (
    SELECT
        program_id,
        COUNT(student_id) AS total_students
    FROM enrollments
    GROUP BY program_id
),
program_attendance AS (
    SELECT
        s.program_id,
        SUM(CASE WHEN att.attendance_status = 'present' THEN 1 ELSE 0 END) AS total_present,
        SUM(CASE WHEN att.attendance_status = 'absent' THEN 1 ELSE 0 END) AS total_absent
    FROM sessions s
    JOIN attendance att ON s.session_id = att.session_id
    GROUP BY s.program_id
),
program_submissions AS (
    SELECT
        a.program_id,
        ROUND(AVG(sub.score), 2) AS average_score
    FROM assignments a
    JOIN submissions sub ON a.assignment_id = sub.assignment_id
    GROUP BY a.program_id
),
program_missing AS (
    SELECT
        e.program_id,
        SUM(CASE WHEN sub.submission_id IS NULL AND a.assignment_id IS NOT NULL THEN 1 ELSE 0 END) AS missing_work
    FROM enrollments e
    LEFT JOIN assignments a ON e.program_id = a.program_id
    LEFT JOIN submissions sub ON e.student_id = sub.student_id AND a.assignment_id = sub.assignment_id
    GROUP BY e.program_id
)
SELECT
    p.program_name,
    COALESCE(ps.total_students, 0) AS total_students,
    COALESCE(sub.average_score, 0.00) AS average_score,
    COALESCE(att.total_present, 0) AS total_present,
    COALESCE(att.total_absent, 0) AS total_absent,
    COALESCE(pm.missing_work, 0) AS missing_work
FROM programs p
LEFT JOIN program_students ps ON p.program_id = ps.program_id
LEFT JOIN program_submissions sub ON p.program_id = sub.program_id
LEFT JOIN program_attendance att ON p.program_id = att.program_id
LEFT JOIN program_missing pm ON p.program_id = pm.program_id;