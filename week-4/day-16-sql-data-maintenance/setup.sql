-- Day 16 - SQL Data Maintenance & Safe Business Updates
-- Unity Tech Hub training platform setup (SQLite)

PRAGMA foreign_keys = ON;

-- Drop child tables first so the script can be re-run cleanly
DROP TABLE IF EXISTS submissions;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS sessions;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS programs;
DROP TABLE IF EXISTS students;


CREATE TABLE students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL CHECK(length(trim(city)) > 0),
    created_at TEXT NOT NULL
);


CREATE TABLE programs (
    program_id INTEGER PRIMARY KEY AUTOINCREMENT,
    program_name TEXT NOT NULL UNIQUE,
    program_type TEXT NOT NULL,
    start_date TEXT NOT NULL,
    end_date TEXT NOT NULL,
    status TEXT NOT NULL CHECK(
        status IN ('planned', 'active', 'completed', 'cancelled')
    )
);


CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER NOT NULL,
    program_id INTEGER NOT NULL,
    enrollment_date TEXT NOT NULL,
    status TEXT NOT NULL CHECK(
        status IN ('active', 'dropped', 'completed')
    ),

    UNIQUE (student_id, program_id),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (program_id) REFERENCES programs(program_id)
);


CREATE TABLE sessions (
    session_id INTEGER PRIMARY KEY AUTOINCREMENT,
    program_id INTEGER NOT NULL,
    session_title TEXT NOT NULL,
    session_date TEXT NOT NULL,
    session_number INTEGER NOT NULL CHECK(session_number > 0),
    topic TEXT NOT NULL,

    FOREIGN KEY (program_id) REFERENCES programs(program_id)
);


CREATE TABLE attendance (
    attendance_id INTEGER PRIMARY KEY AUTOINCREMENT,
    session_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    status TEXT NOT NULL CHECK(
        status IN ('present', 'absent', 'late')
    ),
    notes TEXT,

    UNIQUE (session_id, student_id),

    FOREIGN KEY (session_id) REFERENCES sessions(session_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);


CREATE TABLE assignments (
    assignment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    program_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    day_number INTEGER NOT NULL CHECK(day_number > 0),
    due_date TEXT NOT NULL,
    max_points INTEGER NOT NULL CHECK(max_points > 0),

    FOREIGN KEY (program_id) REFERENCES programs(program_id)
);


CREATE TABLE submissions (
    submission_id INTEGER PRIMARY KEY AUTOINCREMENT,
    assignment_id INTEGER NOT NULL,
    student_id INTEGER NOT NULL,
    github_link TEXT,
    submitted_at TEXT,
    score REAL CHECK(score IS NULL OR (score >= 0 AND score <= 100)),
    feedback TEXT,

    UNIQUE (assignment_id, student_id),

    FOREIGN KEY (assignment_id) REFERENCES assignments(assignment_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);


-- ============================================================
-- Seed data
-- ============================================================

-- 7 students (city values intentionally inconsistent for Update 7)
INSERT INTO students (first_name, last_name, email, city, created_at) VALUES
('Rijon', 'Tahiri', 'rijon.tahiri.wrong@email.com', 'Vushtrri', '2026-07-01'),
('Eljesa', 'Krasniqi', 'eljesa.krasniqi@email.com', 'Prishtine', '2026-07-01'),
('Urim', 'Gashi', 'urim.gashi@email.com', 'Mitrovica', '2026-07-02'),
('Arta', 'Berisha', 'arta.berisha@email.com', 'prishtina', '2026-07-02'),
('Blend', 'Hoxha', 'blend.hoxha@email.com', 'Peja', '2026-07-03'),
('Era', 'Shala', 'era.shala@email.com', 'Ferizaj', '2026-07-03'),
('Test', 'Student', 'test.student@email.com', 'Gjilan', '2026-07-10');


-- 1 program starts as planned (Update 3 will set active)
INSERT INTO programs (program_name, program_type, start_date, end_date, status)
VALUES (
    'Data Engineering Training',
    'Databricks Track',
    '2026-07-01',
    '2026-08-15',
    'planned'
);


-- Enrollments (students 1-6 active; student 7 is a safe test record with no history)
INSERT INTO enrollments (student_id, program_id, enrollment_date, status) VALUES
(1, 1, '2026-07-01', 'active'),
(2, 1, '2026-07-01', 'active'),
(3, 1, '2026-07-02', 'active'),
(4, 1, '2026-07-02', 'active'),
(5, 1, '2026-07-03', 'active'),
(6, 1, '2026-07-03', 'active');


INSERT INTO sessions (program_id, session_title, session_date, session_number, topic) VALUES
(1, 'SQL Foundations', '2026-07-08', 1, 'SELECT and WHERE'),
(1, 'Aggregations and JOINs', '2026-07-10', 2, 'GROUP BY and JOIN'),
(1, 'Relationships and Constraints', '2026-07-15', 3, 'Foreign keys');


-- Attendance: some notes NULL; one wrong absent for student 1 session 1 (Update 5)
INSERT INTO attendance (session_id, student_id, status, notes) VALUES
(1, 1, 'absent', NULL),
(1, 2, 'present', NULL),
(1, 3, 'present', 'Arrived on time'),
(1, 4, 'late', 'Traffic delay'),
(1, 5, 'present', NULL),
(1, 6, 'present', NULL),
(2, 1, 'present', NULL),
(2, 2, 'present', NULL),
(2, 3, 'absent', 'Sick leave'),
(2, 4, 'present', NULL),
(2, 5, 'present', NULL),
(2, 6, 'late', NULL),
(3, 1, 'present', NULL),
(3, 2, 'present', NULL),
(3, 3, 'present', NULL),
(3, 4, 'present', NULL),
(3, 6, 'present', NULL);
-- Student 5 intentionally missing attendance for session 3 (LEFT JOIN missing report)


INSERT INTO assignments (program_id, title, day_number, due_date, max_points) VALUES
(1, 'Day 3 SQL Foundations', 3, '2026-07-09', 100),
(1, 'Day 6 Business Reporting', 6, '2026-07-14', 100),
(1, 'Day 15 Advanced Relationships', 15, '2026-07-26', 100),
(1, 'Temporary Draft Assignment', 99, '2026-08-01', 10);
-- Assignment 4 is a safe test record with NO submissions (safe hard delete)


-- Submissions: some feedback NULL; Era (6) has NO submission for assignment 1
INSERT INTO submissions (assignment_id, student_id, github_link, submitted_at, score, feedback) VALUES
(1, 1, 'https://github.com/rijon/day3', '2026-07-09', 88, 'Good SQL practice'),
(1, 2, 'https://github.com/eljesa/day3', '2026-07-09', 92, NULL),
(1, 3, 'https://github.com/urim/day3', '2026-07-09', 75, 'Add more comments'),
(1, 4, 'https://github.com/arta/day3', '2026-07-10', 68, NULL),
(1, 5, 'https://github.com/blend/day3', '2026-07-09', 80, 'Solid work'),
(2, 1, 'https://github.com/rijon/day6', '2026-07-14', 95, 'Excellent reports'),
(2, 2, 'https://github.com/eljesa/day6', '2026-07-14', 85, NULL),
(2, 3, 'https://github.com/urim/day6', '2026-07-15', 58, 'Review GROUP BY'),
(2, 4, 'https://github.com/arta/day6', '2026-07-14', 72, NULL),
(2, 6, 'https://github.com/era/day6', '2026-07-14', 90, 'Great JOIN usage'),
(3, 1, 'https://github.com/rijon/day15', '2026-07-26', 97, NULL),
(3, 2, 'https://github.com/eljesa/day15', '2026-07-26', 91, 'Strong schema design'),
(3, 6, 'https://github.com/era/day15', '2026-07-26', 84, NULL);


-- Verification
SELECT 'students' AS table_name, COUNT(*) AS row_count FROM students
UNION ALL SELECT 'programs', COUNT(*) FROM programs
UNION ALL SELECT 'enrollments', COUNT(*) FROM enrollments
UNION ALL SELECT 'sessions', COUNT(*) FROM sessions
UNION ALL SELECT 'attendance', COUNT(*) FROM attendance
UNION ALL SELECT 'assignments', COUNT(*) FROM assignments
UNION ALL SELECT 'submissions', COUNT(*) FROM submissions;

SELECT * FROM students;
SELECT * FROM programs;
SELECT * FROM enrollments;
SELECT * FROM sessions;
SELECT * FROM attendance;
SELECT * FROM assignments;
SELECT * FROM submissions;
