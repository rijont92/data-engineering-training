-- Final Manager Report
-- Uses CTEs to aggregate student attendance and submissions independently, preventing Cartesian product duplication.
-- Handles program-isolated review lookup and NULL values for student risk checks.

WITH student_attendance_metrics AS (
    -- Calculate attendance rate per student per program
    SELECT
        a.student_id,
        ses.program_id,
        ROUND(
            SUM(CASE WHEN a.attendance_status = 'present' THEN 1 ELSE 0 END)
            /
            COUNT(a.attendance_id) * 100,
            2
        ) AS attendance_rate
    FROM attendance a
    JOIN sessions ses ON a.session_id = ses.session_id
    GROUP BY a.student_id, ses.program_id
),
student_submission_metrics AS (
    -- Calculate average score, missing submissions, and missing feedback per student per program
    SELECT
        s.student_id,
        e.program_id,
        ROUND(AVG(sub.score), 2) AS average_score,
        COUNT(DISTINCT ass.assignment_id) - COUNT(DISTINCT sub.submission_id) AS missing_submissions,
        SUM(CASE WHEN sub.submission_id IS NOT NULL AND sub.feedback IS NULL THEN 1 ELSE 0 END) AS missing_feedback_items
    FROM students s
    JOIN enrollments e ON s.student_id = e.student_id
    LEFT JOIN assignments ass ON e.program_id = ass.program_id
    LEFT JOIN submissions sub ON s.student_id = sub.student_id AND ass.assignment_id = sub.assignment_id
    GROUP BY s.student_id, e.program_id
)
SELECT
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    p.program_name,
    COALESCE(sam.attendance_rate, 0.00) AS attendance_rate,
    ssm.average_score,
    COALESCE(ssm.missing_submissions, 0) AS missing_submissions,
    COALESCE(ssm.missing_feedback_items, 0) AS missing_feedback_items,
    r.review_score,
    r.readiness_status,

    -- Final status
    CASE
        WHEN s.student_status = 'dropped' THEN 'Dropped'
        WHEN ssm.average_score IS NULL THEN 'No Submissions'
        WHEN ssm.average_score >= 85 THEN 'Ready'
        WHEN ssm.average_score < 70 THEN 'Needs Support'
        ELSE 'In Progress'
    END AS final_status,

    -- Recommended next action
    CASE
        WHEN s.student_status = 'dropped' THEN 'Follow up individually'
        WHEN ssm.average_score IS NULL THEN 'Not enough data'
        WHEN ssm.average_score >= 85 THEN 'Invite to next phase'
        WHEN ssm.average_score < 70 THEN 'Needs extra practice'
        ELSE 'Schedule live coding check'
    END AS recommended_next_action

FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN programs p ON e.program_id = p.program_id
LEFT JOIN student_attendance_metrics sam ON s.student_id = sam.student_id AND p.program_id = sam.program_id
LEFT JOIN student_submission_metrics ssm ON s.student_id = ssm.student_id AND p.program_id = ssm.program_id
LEFT JOIN reviews r ON s.student_id = r.student_id AND p.program_id = r.program_id
ORDER BY p.program_name, student_name;