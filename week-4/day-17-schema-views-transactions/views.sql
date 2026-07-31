-- 1. Student profile view

DROP VIEW IF EXISTS student_profile_view;

CREATE VIEW student_profile_view AS

SELECT
    student_id,
    first_name,
    last_name,
    city,
    email,
    phone_number,
    github_username
FROM students;


SELECT * 
FROM student_profile_view;



-- 2. Student submission report

DROP VIEW IF EXISTS student_submission_report;

CREATE VIEW student_submission_report AS

SELECT
    s.first_name,
    s.last_name,
    a.title AS assignment,
    sub.score,
    sub.feedback,
    sub.review_status

FROM submissions sub

JOIN students s
ON sub.student_id = s.student_id

JOIN assignments a
ON sub.assignment_id = a.assignment_id;


SELECT *
FROM student_submission_report;



-- 3. Attendance summary view

DROP VIEW IF EXISTS attendance_summary_view;

CREATE VIEW attendance_summary_view AS

SELECT
    s.first_name,
    s.last_name,
    se.session_number,
    se.topic,
    a.status,
    a.notes

FROM attendance a

JOIN students s
ON a.student_id = s.student_id

JOIN sessions se
ON a.session_id = se.session_id;



SELECT *
FROM attendance_summary_view;



-- 4. Missing feedback view

DROP VIEW IF EXISTS missing_feedback_view;

CREATE VIEW missing_feedback_view AS

SELECT
    submission_id,
    student_id,
    score,
    feedback,
    review_status

FROM submissions

WHERE feedback IS NULL
OR review_status = 'not reviewed';



SELECT *
FROM missing_feedback_view;



-- 5. Student performance view

DROP VIEW IF EXISTS student_performance_view;


CREATE VIEW student_performance_view AS

SELECT

    s.first_name,
    s.last_name,
    sub.score,

    CASE

        WHEN sub.score >= 90 THEN 'Excellent'

        WHEN sub.score >= 75 THEN 'Good'

        WHEN sub.score >= 50 THEN 'Average'

        ELSE 'Poor'

    END AS performance_level


FROM submissions sub

JOIN students s
ON sub.student_id = s.student_id;



SELECT *
FROM student_performance_view;



-- 6. Missing submission view

DROP VIEW IF EXISTS missing_submission_view;


CREATE VIEW missing_submission_view AS

SELECT

    s.first_name,
    s.last_name,
    a.title

FROM students s

CROSS JOIN assignments a

LEFT JOIN submissions sub

ON s.student_id = sub.student_id

AND a.assignment_id = sub.assignment_id


WHERE sub.submission_id IS NULL;



SELECT *
FROM missing_submission_view;