# Day 16 - Maintenance Notes

## What data maintenance means

After tables already exist, real work continues:
- cities and emails need correction
- program and enrollment statuses change
- attendance mistakes must be fixed
- scores and feedback are reviewed
- some records must stay in history even when a student drops

Professional workflow: **SELECT before → UPDATE/DELETE with WHERE → SELECT after**.

## Hard delete vs soft delete

| Type | What it does | When to use |
|---|---|---|
| Hard delete | Removes the row completely (`DELETE`) | Only safe test/orphan records with no history |
| Soft delete | Keeps the row, changes status (`UPDATE ... SET status = 'dropped'`) | Students, enrollments, submissions, attendance history |

## Why WHERE is required

`UPDATE students SET city = 'Prishtina';` without WHERE would change every student.
Always target the exact business row with `WHERE student_id = ...` or another precise condition.

## NULL rules

- Wrong: `WHERE feedback = NULL`
- Correct: `WHERE feedback IS NULL` / `IS NOT NULL`
- `COALESCE(feedback, 'No feedback yet')` makes reports readable when values are missing

## CASE WHEN rules used

- **performance_level**: score >= 90 Excellent, >= 75 Good, >= 60 Needs Improvement, else At Risk
- **attendance_category**: present → Attended, late → Partial Presence, absent → Missed Session
- **enrollment_risk**: active → Low Risk, dropped → High Risk, completed → No Risk

## LEFT JOIN for missing data

INNER JOIN only returns matches.
LEFT JOIN keeps all students and lets `WHERE child_id IS NULL` find missing submissions or missing attendance.

## Connection to Databricks

Same maintenance thinking appears later as:
- overwrite / append table loads
- merge (upsert) for changed records
- soft-delete flags instead of destroying history
