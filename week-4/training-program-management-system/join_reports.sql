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


-- Show students who are enrolled but do not have much activity yet.
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    COUNT(DISTINCT a.attendance_id) AS attendance_count,
    COUNT(DISTINCT sub.submission_id) AS submission_count
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN programs p
    ON e.program_id = p.program_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
WHERE e.enrollment_status = 'active'
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    p.program_name
HAVING
    COUNT(DISTINCT a.attendance_id) + COUNT(DISTINCT sub.submission_id) <= 2;
    
    
    
    
-- Show a clean list that management could read without IDs only.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    COUNT(DISTINCT a.attendance_id) AS sessions_attended,
    COUNT(DISTINCT sub.submission_id) AS assignments_submitted,
    e.enrollment_status
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN programs p
    ON e.program_id = p.program_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
WHERE e.enrollment_status = 'active'
GROUP BY
    s.first_name,
    s.last_name,
    p.program_name,
    e.enrollment_status
HAVING
    COUNT(DISTINCT a.attendance_id) + COUNT(DISTINCT sub.submission_id) <= 2
ORDER BY
    student_name;