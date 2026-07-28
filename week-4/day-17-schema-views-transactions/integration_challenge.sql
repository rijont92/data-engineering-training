-- =====================================
-- 1. Make sure missing data exists
-- =====================================

UPDATE students
SET phone_number = '049555555'
WHERE student_id = 5
AND phone_number IS NULL;



UPDATE students
SET github_username = 'luan-dev'
WHERE student_id = 5
AND github_username IS NULL;



UPDATE submissions
SET review_status = 'reviewed'
WHERE submission_id = 5
AND review_status IS NULL;



-- =====================================
-- 2. Create indexes for report speed
-- =====================================


CREATE INDEX idx_progress_student
ON submissions(student_id);


CREATE INDEX idx_progress_assignment
ON submissions(assignment_id);



-- =====================================
-- 3. Create final progress view
-- =====================================


DROP VIEW IF EXISTS final_student_progress_view;



CREATE VIEW final_student_progress_view AS


SELECT


    s.student_id,


    CONCAT(
        s.first_name,
        ' ',
        s.last_name
    ) AS student_name,


    s.city,


    s.phone_number,


    s.github_username,


    e.status AS enrollment_status,


    a.title AS assignment_title,


    sub.score,


    CASE

        WHEN sub.score >= 90
            THEN 'Excellent'


        WHEN sub.score >= 75
            THEN 'Good'


        WHEN sub.score >= 50
            THEN 'Average'


        ELSE 'Needs Improvement'


    END AS performance_level,



    COALESCE(
        sub.feedback,
        'No feedback yet'
    ) AS feedback_status,


    sub.review_status,


    att.status AS attendance_status



FROM students s



LEFT JOIN enrollments e

ON s.student_id = e.student_id



LEFT JOIN submissions sub

ON s.student_id = sub.student_id



LEFT JOIN assignments a

ON sub.assignment_id = a.assignment_id



LEFT JOIN attendance att

ON s.student_id = att.student_id;



-- =====================================
-- 4. Test final report
-- =====================================


SELECT *
FROM final_student_progress_view;