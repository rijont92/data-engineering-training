# Training Program Management & Analytics System

## Project Goal

The goal of this project is to design and build a database system that helps manage training programs, students, staff members, attendance, assignments, submissions, and student performance.

The system allows management to track student progress, analyze performance, identify students who need support, and make better decisions based on reports.

---

# Client Problem

The client needed a system to organize training information because managing students manually makes it difficult to track:

- Which programs students are enrolled in.
- Student attendance.
- Assignment submissions.
- Student scores.
- Missing work.
- Student progress and readiness.

The database solves this problem by storing all information in a structured way and creating reports that help management understand the current situation.

---

# Database Design

The database was designed using a relational database structure.

The main entities are:

- Students
- Programs
- Staff
- Enrollments
- Sessions
- Attendance
- Assignments
- Submissions
- Reviews

Each table has a specific purpose and stores related information only.

---

# Tables Explanation

## Students

Stores information about each student:

- Name
- Email
- Phone
- City
- Registration date
- Student status

Example statuses:
- active
- completed
- dropped

---

## Programs

Stores training programs:

Examples:
- Data Engineering
- Full Stack Development

It contains:
- Program name
- Description
- Dates
- Status

---

## Staff

Stores instructors, mentors, and support people.

Examples:
- Instructor
- Mentor
- Support

---

## Enrollments

This table connects students with programs.

A student can participate in a training program, and a program can have many students.

---

## Sessions

Stores training sessions for each program.

Example:

- SQL Foundations
- Python Data Processing
- React Basics

---

## Attendance

Stores student attendance for each session.

It tracks:

- Present
- Absent
- Late
- Excused

---

## Assignments

Stores practice tasks and assignments for programs.

---

## Submissions

Stores student work:

- Submitted date
- Score
- Feedback
- Submission status

---

## Reviews

Stores mentor evaluations and readiness information.

---

# Important Relationships

The most important relationships are:

## Students - Enrollments - Programs

A student can enroll in a program.

Relationship:

students
→ enrollments
→ programs

## Programs - Sessions

A program contains multiple training sessions.

## Students - Attendance - Sessions

Students attend different sessions and attendance is recorded.

## Students - Submissions - Assignments

Students submit work for assignments.

## Students - Reviews - Staff

Students can receive evaluations from staff members.

---

# Primary Keys

Primary keys were used to uniquely identify records.

Examples:

- students.student_id
- programs.program_id
- staff.staff_id
- assignments.assignment_id
- submissions.submission_id

Primary keys prevent duplicate records and allow tables to connect.

---

# Foreign Keys

Foreign keys were used to create relationships between tables.

Examples:

- enrollments.student_id → students.student_id
- enrollments.program_id → programs.program_id
- sessions.program_id → programs.program_id
- attendance.student_id → students.student_id
- attendance.session_id → sessions.session_id
- submissions.student_id → students.student_id
- submissions.assignment_id → assignments.assignment_id

---

# Unique Constraints

Unique constraints were used where duplicate data should not exist.

Examples:

Student email:

students.email

A student cannot have the same email as another student.

Other examples:

- Unique student and program enrollment
- Unique attendance for the same student and session
- Unique submission for the same student and assignment

---

# CHECK Constraints

CHECK constraints were used to prevent invalid data.

Examples:

Student status:

- active
- inactive
- dropped
- completed

Attendance status:

- present
- absent
- late
- excused

Submission status:

- submitted
- reviewed
- pending

Score validation:

Scores must be between 0 and 100.

---

# Reports Created

The project includes multiple reports:

- Students with their programs
- Program instructors and mentors
- Session information
- Attendance summary
- Student average scores
- Submission counts
- Missing submissions
- Missing feedback
- Students needing support
- Students ready for the next phase
- Program performance summary
- Final manager report

---

# Finding Missing Data

Missing data was found using:

## LEFT JOIN

Example:

Finding students without submissions:

```sql
LEFT JOIN submissions
WHERE submission_id IS NULL
```

This helps identify:

- Students without submissions
- Assignments without submissions
- Students without reviews
- Missing attendance records

---

# Views Created

Views were created to make frequent reports easier.

Created views:

## student_program_overview
Shows students and their programs.

## student_submission_overview
Shows student assignments, scores, and feedback.

## student_attendance_summary
Shows attendance statistics.

## student_risk_analysis
Identifies students who may need support.

## management_dashboard
Shows overall program performance.

---

# Transactions Tested

Transactions were used to safely test changes.

Tested:

## UPDATE with ROLLBACK
A student update was made and then cancelled.

## UPDATE with COMMIT
A change was made and permanently saved.

## Risky DELETE with ROLLBACK
A dangerous delete was tested and cancelled.

---

# Indexes Created

Indexes were created to improve performance when the database grows.

Created indexes on:

- students.email
- enrollments.student_id
- enrollments.program_id
- attendance.student_id
- attendance.session_id
- submissions.student_id
- submissions.assignment_id
- submissions.score

Indexes help the database find information faster in:

- JOIN queries
- WHERE conditions
- GROUP BY reports

Indexes do not change query results.
They only improve search speed.

---

# Hardest Part

The hardest part of the project was designing the relationships between tables and creating reports that combine data from multiple tables.

Another challenging part was calculating business reports such as:

- missing submissions
- attendance rates
- student risk analysis
- final manager recommendations

---

# Database Design Decisions & Practices

## Hard Delete vs. Soft Delete

In a production environment, deleting data permanently using `DELETE` (Hard Delete) is risky and often undesirable because:
1. It results in permanent data loss.
2. It breaks historical reports and audit trails.
3. It can cause cascading deletes that wipe out related records in child tables (e.g., deleting a student could delete all their submissions, attendance, and reviews).

Instead, this system implements **Soft Delete** logic:
- The `students` table has a `student_status` field (e.g., `'dropped'`, `'completed'`).
- Instead of executing a dangerous `DELETE` query, we perform an `UPDATE` to set the status to `'dropped'` or `'inactive'`.
- All standard business reports and queries filter for active students or handle dropped/completed statuses explicitly, preserving historical activity logs.

## Data Protection & Transaction Safety

To prevent accidental data loss from fat-finger queries (like `DELETE FROM students;` without a `WHERE` clause):
- **Transactions & Rollback**: Dangerous delete operations or batch updates are executed inside a `START TRANSACTION;` block. We query and verify the changes in the temporary session, and then execute a `ROLLBACK;` to restore the table state. If the changes are correct and intentional, we execute `COMMIT;`.
- **Enforcing Schema Validation**: The schema blocks invalid values at the database layer using `CHECK` constraints:
  - Email formats must contain `@` and domain structures (`LIKE '%_@_%._%'`).
  - Student status, enrollment status, program status, and attendance status are restricted to valid list values.
  - Staff and program roles, as well as assignment types, are strictly validated.
  - Submissions and reviews require scores between `0` and `100`.

## Review Table Design Decisions

Initially, the `reviews` table only connected `students` to `staff` members. However, students can participate in multiple programs over time. Linking a review only to a student created ambiguity regarding which program they were evaluated for.
- **Program Association**: We added `program_id` to the `reviews` table, referencing `programs(program_id)`.
- **Query Precision**: This connection ensures that program reports can link student reviews correctly to the correct program, preventing reviews from crossing over and corrupting evaluations in concurrent or different training programs.

---

# What I Can Explain Live

I can explain:

- Database structure
- Table relationships
- Primary keys and foreign keys
- JOIN operations
- GROUP BY and aggregate functions
- Views
- Transactions
- Indexes
- Report logic
- Business decisions behind final status and recommendations