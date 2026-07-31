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


-- Attendance summary by student.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(a.attendance_id) AS total_sessions,
    SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END) AS present,
    SUM(CASE WHEN a.attendance_status = 'late' THEN 1 ELSE 0 END) AS late,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absent,
    SUM(CASE WHEN a.attendance_status = 'excused' THEN 1 ELSE 0 END) AS excused
FROM students s
JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
ORDER BY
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
SELECT
    p.program_name,
    COUNT(DISTINCT e.student_id) AS total_students,
    COUNT(sub.submission_id) AS total_submissions,
    ROUND(AVG(sub.score), 2) AS average_score
FROM programs p
JOIN enrollments e
    ON p.program_id = e.program_id
LEFT JOIN students s
    ON e.student_id = s.student_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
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
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ROUND(AVG(sub.score), 2) AS average_score,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absences
FROM students s
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
HAVING
    AVG(sub.score) < 70
    OR SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) >= 2
ORDER BY
    average_score ASC;
    
    
-- Students who look ready for the next phase.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ROUND(AVG(sub.score), 2) AS average_score,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS absences
FROM students s
JOIN submissions sub
    ON s.student_id = sub.student_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name
HAVING
    AVG(sub.score) >= 85
    AND SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) < 2
ORDER BY
    average_score DESC;
    
    
    
    
-- Program-level summary that includes students, attendance, scores, and missing work.
SELECT
    p.program_name,
    COUNT(DISTINCT s.student_id) AS total_students,
    ROUND(AVG(sub.score), 2) AS average_score,
    SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END) AS total_present,
    SUM(CASE WHEN a.attendance_status = 'absent' THEN 1 ELSE 0 END) AS total_absent,
    COUNT(DISTINCT ass.assignment_id) - COUNT(DISTINCT sub.submission_id) AS missing_work
FROM programs p
JOIN enrollments e
    ON p.program_id = e.program_id
JOIN students s
    ON e.student_id = s.student_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
LEFT JOIN assignments ass
    ON p.program_id = ass.program_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
    AND ass.assignment_id = sub.assignment_id
GROUP BY
    p.program_id,
    p.program_name;
    