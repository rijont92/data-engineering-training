-- Show all students with the programs they are enrolled in.
SELECT
	s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    e.enrollment_date,
    e.enrollment_status
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN programs p ON e.program_id = p.program_id;


-- Show all programs with their instructors or mentors.
SELECT
    p.program_id,
    p.program_name,
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    s.role,
    ps.assigned_role
FROM programs p
JOIN program_staff ps
    ON p.program_id = ps.program_id
JOIN staff s
    ON ps.staff_id = s.staff_id;
    
    
-- Show all sessions with program information.
SELECT 
	s.session_id,
    s.session_title,
    s.topic,
    s.session_date,
    p.program_name
FROM sessions s
JOIN programs p ON s.program_id = p.program_id;
    
    
-- Show attendance with student name and session information.
SELECT 
	a.attendance_id,
    a.attendance_status,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ses.session_title,
    ses.topic,
    ses.session_date
FROM attendance a
JOIN students s ON a.student_id = s.student_id
JOIN sessions ses ON a.session_id = ses.session_id;
    

-- Show submissions with student name and assignment information.
SELECT
	sub.submission_id,
    sub.github_url,
    sub.score,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    a.title,
    a.assignment_type
FROM submissions sub
JOIN students s ON sub.student_id = s.student_id
JOIN assignments a ON sub.assignment_id = a.assignment_id;


-- Show all active students.
SELECT * FROM students s
WHERE s.student_status = 'active';

-- Show all dropped students
SELECT * FROM students s
WHERE s.student_status = 'dropped';


-- Show all reviewed submissions.
SELECT
    submission_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    a.title AS assignment_title,
    sub.score,
    sub.feedback,
    sub.submitted_at,
    sub.submission_status
FROM submissions sub
JOIN students s
    ON sub.student_id = s.student_id
JOIN assignments a
    ON sub.assignment_id = a.assignment_id
WHERE sub.submission_status = 'reviewed';


-- Show students who are enrolled but do not have much activity yet (less than or equal to 2 activities).
-- Filters attendance and submissions to count only those belonging to the student's enrolled program.
WITH student_activity AS (
    SELECT
        e.student_id,
        e.program_id,
        (
            SELECT COUNT(DISTINCT a.attendance_id)
            FROM attendance a
            JOIN sessions ses ON a.session_id = ses.session_id
            WHERE a.student_id = e.student_id AND ses.program_id = e.program_id
        ) AS attendance_count,
        (
            SELECT COUNT(DISTINCT sub.submission_id)
            FROM submissions sub
            JOIN assignments ass ON sub.assignment_id = ass.assignment_id
            WHERE sub.student_id = e.student_id AND ass.program_id = e.program_id
        ) AS submission_count
    FROM enrollments e
    WHERE e.enrollment_status = 'active'
)
SELECT
    sa.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    sa.attendance_count,
    sa.submission_count
FROM student_activity sa
JOIN students s ON sa.student_id = s.student_id
JOIN programs p ON sa.program_id = p.program_id
WHERE (sa.attendance_count + sa.submission_count) <= 2;
    
    
-- Show a clean list that management could read without IDs only.
-- Filters activity to the correct program.
WITH student_activity AS (
    SELECT
        e.student_id,
        e.program_id,
        e.enrollment_status,
        (
            SELECT COUNT(DISTINCT a.attendance_id)
            FROM attendance a
            JOIN sessions ses ON a.session_id = ses.session_id
            WHERE a.student_id = e.student_id AND ses.program_id = e.program_id
        ) AS attendance_count,
        (
            SELECT COUNT(DISTINCT sub.submission_id)
            FROM submissions sub
            JOIN assignments ass ON sub.assignment_id = ass.assignment_id
            WHERE sub.student_id = e.student_id AND ass.program_id = e.program_id
        ) AS submission_count
    FROM enrollments e
    WHERE e.enrollment_status = 'active'
)
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    sa.attendance_count AS sessions_attended,
    sa.submission_count AS assignments_submitted,
    sa.enrollment_status
FROM student_activity sa
JOIN students s ON sa.student_id = s.student_id
JOIN programs p ON sa.program_id = p.program_id
WHERE (sa.attendance_count + sa.submission_count) <= 2
ORDER BY
    student_name;