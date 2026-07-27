# Day 16 - SQL Data Maintenance & Safe Business Updates

## Project goal

Learn how real databases are maintained **after data already exists**.

Today is not about creating tables only. It is about safe corrections:
- UPDATE with WHERE and verification
- careful DELETE and foreign key protection
- soft delete for history
- NULL / COALESCE / CASE WHEN
- LEFT JOIN to find missing activity

Professional rule: **SELECT before → change carefully → SELECT after**.

---

## Setup

`setup.sql` creates a Unity Tech Hub training database:

| Table | Purpose |
|---|---|
| students | People in the program |
| programs | Training program details |
| enrollments | Student ↔ program connection + status |
| sessions | Class sessions |
| attendance | Presence per session |
| assignments | Homework / practice tasks |
| submissions | Student work, score, feedback |

Seed data intentionally includes:
- inconsistent city names (`Prishtine`, `prishtina`)
- program status `planned`
- wrong attendance status
- NULL feedback values
- at least one student missing an assignment submission
- one draft assignment and one test student for safe hard delete

---

## How to run

```bash
cd week-4/day-16-sql-data-maintenance
sqlite3 training_maintenance.db < setup.sql
sqlite3 training_maintenance.db < update_queries.sql
sqlite3 training_maintenance.db < delete_queries.sql
sqlite3 training_maintenance.db < null_and_case_queries.sql
sqlite3 training_maintenance.db < missing_data_reports.sql
python3 python_data_maintenance.py
```

To demo blocked hard deletes (foreign key errors), uncomment the unsafe DELETE lines in `delete_queries.sql` and run them one by one.

---

## Safe updates

Every update in `update_queries.sql` uses WHERE and verification SELECTs.

Examples:
1. Fix student city
2. Fix student email
3. Set program status from planned → active
4. Soft-delete enrollment (dropped) without deleting the student
5. Correct attendance mistake
6. Correct submission score + feedback
7. Normalize inconsistent city values

Never run `UPDATE ... SET ...` without WHERE.

---

## Delete logic

### Hard delete
Removes the row completely.

Safe examples in this project:
- Temporary Draft Assignment (no submissions)
- Test Student (no history)

Unsafe examples blocked by foreign keys:
- deleting a student who has attendance/submissions
- deleting an assignment that already has submissions

### Soft delete
Keeps the row and changes status (`dropped`). This protects training history.

---

## NULL handling

- Wrong: `feedback = NULL`
- Correct: `feedback IS NULL` / `IS NOT NULL`
- `COALESCE(feedback, 'No feedback yet')` makes reports clearer
- `COALESCE(notes, 'No notes')` for attendance

---

## CASE WHEN business rules

- **performance_level**: Excellent / Good / Needs Improvement / At Risk from score
- **attendance_category**: Attended / Partial Presence / Missed Session
- **enrollment_risk**: Low Risk / High Risk / No Risk from enrollment status

---

## LEFT JOIN missing data

`missing_data_reports.sql` finds gaps such as:
- students with no submission for assignment 1
- students with NULL feedback
- enrolled students missing attendance for a session
- students with no submissions at all

INNER JOIN would hide those missing records.

---

## Python connection

`python_data_maintenance.py` shows the same ideas with a list of dictionaries:
- update city/status
- hard delete vs soft delete
- print current state

---

## Screenshots

Screenshots are in `screenshots/`:

| File | What it shows |
|---|---|
| `01_setup_success.png` | setup.sql running successfully |
| `02_update_city_before_after.png` | UPDATE city with SELECT before/after |
| `03_update_program_and_attendance.png` | Program active + attendance correction |
| `04_soft_delete_enrollment.png` | Soft delete enrollment → dropped |
| `05_fk_blocked_delete.png` | Hard delete blocked by foreign key |
| `06_coalesce_feedback.png` | COALESCE feedback report |
| `07_case_when_performance.png` | CASE WHEN performance levels |
| `08_left_join_missing_submissions.png` | LEFT JOIN missing submissions |

---

## What I can explain live

- Why every UPDATE/DELETE needs WHERE
- Why SELECT before and after matters
- Hard delete vs soft delete
- Why foreign keys protect history
- Why `= NULL` is wrong
- What COALESCE does
- My CASE WHEN categories
- Why LEFT JOIN finds missing submissions
- How this connects to future Databricks merge/overwrite thinking
