# Day 17 - SQL Schema Evolution, Views, Transactions & Indexes
## Unity Tech Hub x Agilyti - Data Engineering / Databricks Training

# Project Goal
The goal of this project was to understand how databases change after they are already in use.
Database schema evolution means changing the structure of a database when new business requirements appear without deleting existing data.

In this practice, I learned how to:
- Add new columns using ALTER TABLE.
- Update new fields with existing data.
- Create reusable reports using SQL Views.
- Test database changes safely using Transactions.
- Improve query performance using Indexes.

---

# Database Setup
I created a training platform database with these tables:

## Students
Stores student information:
- Student ID
- Name
- Email
- City
- Created date

## Programs
Stores training program information:
- Program name
- Program type
- Start date
- End date
- Status

## Enrollments
Connects students with programs. Stores:
- Student enrollment
- Program connection
- Enrollment status

## Sessions
Stores training sessions:
- Session title
- Date
- Topic
- Session number

## Attendance
Stores student attendance records:
- Student
- Session
- Attendance status
- Notes

## Assignments
Stores training tasks:
- Assignment title
- Due date
- Maximum points

## Submissions
Stores student submissions:
- GitHub link
- Score
- Feedback
- Review status

---

# ALTER TABLE - Schema Evolution
During the project, new business requirements required adding new columns. I used ALTER TABLE to evolve the existing database.

## students table
Added:
- phone_number
- github_username

Reason: Students needed additional contact information and GitHub profiles.

## submissions table
Added:
- review_status
- reviewed_at

Reason: Managers needed to track whether submissions were reviewed and when reviews happened.

## attendance table
Added:
- corrected_at

Reason: Attendance corrections needed to be tracked.

## programs table
Added:
- difficulty_level

Reason: Programs needed difficulty classification.

## assignments table
Added:
- task_type

Reason: Assignments needed categories like SQL, Python, Pipeline, and Databricks Prep.

---

# Views
Views were created as reusable reports. A view stores SQL query logic and allows reports to be used without rewriting complex queries.

## student_profile_view
Shows: Student name, City, Email, Phone number, GitHub username
Business question: "How can managers quickly see student profiles and contact information?"

## student_submission_report
Shows: Student, Assignment, Score, Feedback, Review status
Business question: "How are students performing on their assignments?"

## attendance_summary_view
Shows: Student, Session, Topic, Attendance status
Business question: "Which students have attendance problems?"

## missing_feedback_view
Shows submissions where feedback is missing and review is not completed.
Business question: "Which submissions still need instructor attention?"

## student_performance_view
Uses CASE WHEN to classify scores: Excellent, Good, Average, Poor
Business question: "Which students need support based on performance?"

## missing_submission_view
Uses LEFT JOIN to find students without submissions.
Business question: "Which students have missing assignments?"

---

# Transactions
Transactions were used to safely test database changes.

## ROLLBACK example
I updated a submission score inside a transaction. After checking the result, I used ROLLBACK. The score returned to the original value. This showed how mistakes can be cancelled safely.

```sql
START TRANSACTION;
UPDATE submissions
SET score = 100;
ROLLBACK;
```

## COMMIT example
I updated a submission review status. After confirming the update was correct, I used COMMIT. The change was permanently saved.

```sql
START TRANSACTION;
UPDATE submissions
SET review_status='reviewed';
COMMIT;
```

---

# Indexes
Indexes were created to improve searching performance.

The indexes created were:
- **submissions.student_id** — Helps find submissions belonging to a specific student faster.
- **submissions.assignment_id** — Helps find submissions for specific assignments faster.
- **attendance.session_id** — Helps retrieve attendance records for a training session faster.
- **attendance.student_id** — Helps find attendance history for a student faster.
- **enrollments.program_id** — Helps find students inside a specific program faster.

Indexes are useful when tables grow because the database does not need to scan every row.

---

# Integration Challenge
The final report was created using: **final_student_progress_view**

This view combines information from multiple tables. It includes:
- Student information
- City
- Phone number
- GitHub username
- Enrollment status
- Assignment name
- Score
- Performance level
- Feedback status
- Review status
- Attendance status

The view uses:
- LEFT JOIN to include students even without submissions.
- CASE WHEN to calculate performance levels.
- COALESCE to display "No feedback yet" when feedback is missing.

---

# What I Can Explain Live
The most important concepts I understand:

## Schema Evolution
I understand that databases change over time and ALTER TABLE allows adding new fields without rebuilding the database.

## ALTER TABLE
I can explain how I added new columns and updated existing rows.

## Views
I can explain that views are saved SQL queries used for reusable reports.

## Transactions
I understand the difference between:
- ROLLBACK → undo changes.
- COMMIT → permanently save changes.

## Indexes
I understand that indexes improve searching speed on frequently used columns.

## SQL Reporting
I understand how JOIN, LEFT JOIN, CASE WHEN, and COALESCE are used to build business reports.

## Databricks Connection
These concepts are important for data engineering because production data systems need safe schema changes, reliable transformations, and optimized queries.