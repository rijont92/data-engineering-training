-- Final Manager Report

SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,

    -- Attendance rate
    ROUND(
        SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END)
        /
        COUNT(a.attendance_id) * 100,
        2
    ) AS attendance_rate,

    -- Average score
    ROUND(AVG(sub.score), 2) AS average_score,

    -- Missing submissions
    COUNT(DISTINCT ass.assignment_id) 
    - COUNT(DISTINCT sub.submission_id) AS missing_submissions,

    -- Missing feedback
    SUM(
        CASE 
            WHEN sub.feedback IS NULL THEN 1
            ELSE 0
        END
    ) AS missing_feedback_items,

    -- Review information
    r.review_score,
    r.readiness_status,


    -- Final status
    CASE
        WHEN s.student_status = 'dropped'
            THEN 'Dropped'

        WHEN AVG(sub.score) >= 85
            THEN 'Ready'

        WHEN AVG(sub.score) < 70
            THEN 'Needs Support'

        ELSE 'In Progress'
    END AS final_status,


    -- Recommended next action
    CASE
        WHEN s.student_status = 'dropped'
            THEN 'Follow up individually'

        WHEN AVG(sub.score) >= 85
            THEN 'Invite to next phase'

        WHEN AVG(sub.score) < 70
            THEN 'Needs extra practice'

        WHEN AVG(sub.score) IS NULL
            THEN 'Not enough data'

        ELSE 'Schedule live coding check'
    END AS recommended_next_action


FROM students s

JOIN enrollments e
    ON s.student_id = e.student_id

JOIN programs p
    ON e.program_id = p.program_id

LEFT JOIN attendance a
    ON s.student_id = a.student_id

LEFT JOIN assignments ass
    ON p.program_id = ass.program_id

LEFT JOIN submissions sub
    ON s.student_id = sub.student_id
    AND ass.assignment_id = sub.assignment_id

LEFT JOIN reviews r
    ON s.student_id = r.student_id


GROUP BY
    s.student_id,
    s.first_name,
    s.last_name,
    p.program_name,
    s.student_status,
    r.review_score,
    r.readiness_status;