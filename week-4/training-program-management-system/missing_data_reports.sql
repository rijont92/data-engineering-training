-- Students who did not submit a specific assignment.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    a.title AS assignment_title
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN assignments a
    ON e.program_id = a.program_id
LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
    AND a.assignment_id = sub.assignment_id
WHERE a.assignment_id = 3
AND sub.submission_id IS NULL;


-- Students who have no submissions at all.
-- Uses NOT EXISTS for clean syntax and performance.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM submissions sub
    WHERE sub.student_id = s.student_id
);


-- Submissions without feedback.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    a.title AS assignment_title,
    sub.score,
    sub.submitted_at
FROM submissions sub
JOIN students s
    ON sub.student_id = s.student_id
JOIN assignments a
    ON sub.assignment_id = a.assignment_id
WHERE sub.feedback IS NULL;



-- Students without attendance for a specific session.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    ses.session_title
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN sessions ses
    ON e.program_id = ses.program_id
LEFT JOIN attendance a
    ON s.student_id = a.student_id
    AND ses.session_id = a.session_id
WHERE ses.session_id = 3
AND a.attendance_id IS NULL;


-- Students without review or evaluation for their specific program.
-- Corrects program filtering by linking review program_id.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN programs p
    ON e.program_id = p.program_id
LEFT JOIN reviews r
    ON s.student_id = r.student_id
    AND p.program_id = r.program_id
WHERE r.review_id IS NULL;


-- Programs without enough sessions (less than 5 sessions).
SELECT
    p.program_name,
    COUNT(s.session_id) AS session_count
FROM programs p
LEFT JOIN sessions s
    ON p.program_id = s.program_id
GROUP BY
    p.program_id,
    p.program_name
HAVING
    COUNT(s.session_id) < 5;
    

-- Assignments without submissions.
SELECT
    a.title AS assignment_title,
    p.program_name
FROM assignments a
JOIN programs p
    ON a.program_id = p.program_id
LEFT JOIN submissions sub
    ON a.assignment_id = sub.assignment_id
WHERE sub.submission_id IS NULL;


-- Active students with no recent activity.
-- Uses NOT EXISTS to check both submissions and attendance cleanly.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email
FROM students s
WHERE s.student_status = 'active'
  AND NOT EXISTS (
      SELECT 1 
      FROM submissions sub 
      WHERE sub.student_id = s.student_id
  )
  AND NOT EXISTS (
      SELECT 1 
      FROM attendance a 
      WHERE a.student_id = s.student_id
  );
    
    
-- Students who have attendance but no submission history.
-- Uses EXISTS and NOT EXISTS to isolate active attenders with zero submissions.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name
FROM students s
WHERE EXISTS (
    SELECT 1 
    FROM attendance a 
    WHERE a.student_id = s.student_id
)
AND NOT EXISTS (
    SELECT 1 
    FROM submissions sub 
    WHERE sub.student_id = s.student_id
);
    
    
-- Students who have submissions but no feedback yet.
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    COUNT(sub.submission_id) AS submissions_without_feedback
FROM students s
JOIN submissions sub
    ON s.student_id = sub.student_id
WHERE sub.feedback IS NULL
GROUP BY
    s.student_id,
    s.first_name,
    s.last_name;