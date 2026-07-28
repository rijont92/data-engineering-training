-- Day 17 - Setup Database
-- Unity Tech Hub x Agilyti - Data Engineering / Databricks Training


DROP TABLE IF EXISTS submissions;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS sessions;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS programs;


CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    created_at DATE DEFAULT (CURRENT_DATE)
);


CREATE TABLE programs (
    program_id INT PRIMARY KEY AUTO_INCREMENT,
    program_name VARCHAR(100) NOT NULL,
    program_type VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status ENUM('active','completed','paused')
);



CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    program_id INT NOT NULL,
    enrollment_date DATE,
    status ENUM('active','completed','dropped'),

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY(student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_enrollment_program
        FOREIGN KEY(program_id)
        REFERENCES programs(program_id)
);



CREATE TABLE sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    program_id INT NOT NULL,
    session_title VARCHAR(100),
    session_date DATE,
    session_number INT,
    topic VARCHAR(100),

    CONSTRAINT fk_session_program
        FOREIGN KEY(program_id)
        REFERENCES programs(program_id)
);



CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT NOT NULL,
    student_id INT NOT NULL,
    status ENUM('present','absent','late'),
    notes TEXT,

    CONSTRAINT fk_attendance_session
        FOREIGN KEY(session_id)
        REFERENCES sessions(session_id),

    CONSTRAINT fk_attendance_student
        FOREIGN KEY(student_id)
        REFERENCES students(student_id)
);



CREATE TABLE assignments (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    program_id INT NOT NULL,
    title VARCHAR(100),
    day_number INT,
    due_date DATE,
    max_points INT,

    CONSTRAINT fk_assignment_program
        FOREIGN KEY(program_id)
        REFERENCES programs(program_id)
);



CREATE TABLE submissions (
    submission_id INT PRIMARY KEY AUTO_INCREMENT,
    assignment_id INT NOT NULL,
    student_id INT NOT NULL,
    github_link VARCHAR(255),
    submitted_at DATE,
    score INT,
    feedback TEXT,

    CONSTRAINT fk_submission_assignment
        FOREIGN KEY(assignment_id)
        REFERENCES assignments(assignment_id),

    CONSTRAINT fk_submission_student
        FOREIGN KEY(student_id)
        REFERENCES students(student_id)
);



-- Insert Students

INSERT INTO students
(first_name,last_name,email,city)
VALUES
('Rijon','Tahiri','rijon@gmail.com','Vushtrri'),
('Ardit','Krasniqi','ardit@gmail.com','Prishtina'),
('Era','Hoxha','era@gmail.com','Peja'),
('Dren','Berisha','dren@gmail.com','Prizren'),
('Luan','Gashi','luan@gmail.com','Ferizaj'),
('Sara','Rama','sara@gmail.com','Gjilan');



-- Insert Program

INSERT INTO programs
(program_name,program_type,start_date,end_date,status)
VALUES
(
'Data Engineering',
'Databricks Training',
'2026-07-01',
'2026-08-01',
'active'
);



-- Insert Enrollments

INSERT INTO enrollments
(student_id,program_id,enrollment_date,status)
VALUES
(1,1,'2026-07-01','active'),
(2,1,'2026-07-01','active'),
(3,1,'2026-07-01','active'),
(4,1,'2026-07-01','active'),
(5,1,'2026-07-01','active'),
(6,1,'2026-07-01','active');



-- Insert Sessions

INSERT INTO sessions
(program_id,session_title,session_date,session_number,topic)
VALUES

(1,'SQL Basics','2026-07-10',1,'SELECT and JOIN'),

(1,'Database Design','2026-07-15',2,'Foreign Keys'),

(1,'Python Pipeline','2026-07-20',3,'Data Processing'),

(1,'Schema Evolution','2026-07-28',4,'ALTER TABLE Views');



-- Insert Attendance

INSERT INTO attendance
(session_id,student_id,status,notes)
VALUES

(1,1,'present','Good'),

(1,2,'present','Good'),

(1,3,'absent','Missing session'),

(2,1,'present',''),

(2,4,'late','Late arrival'),

(3,5,'present',''),

(4,6,'present','');



-- Insert Assignments

INSERT INTO assignments
(program_id,title,day_number,due_date,max_points)
VALUES

(1,'SQL Queries',6,'2026-07-12',100),

(1,'Database Design',13,'2026-07-18',100),

(1,'Python Pipeline',10,'2026-07-22',100),

(1,'Schema Evolution',17,'2026-07-28',100);



-- Insert Submissions

INSERT INTO submissions
(
assignment_id,
student_id,
github_link,
submitted_at,
score,
feedback
)
VALUES

(1,1,'github.com/rijon/sql','2026-07-12',95,'Excellent work'),

(1,2,'github.com/ardit/sql','2026-07-12',80,NULL),

(2,3,'github.com/era/db','2026-07-18',70,'Needs improvement'),

(3,4,'github.com/dren/python','2026-07-22',88,NULL),

(4,5,'github.com/luan/schema','2026-07-28',92,'Good'),

(4,6,'github.com/sara/schema','2026-07-28',60,NULL);



-- Verification

SELECT * FROM students;

SELECT * FROM programs;

SELECT * FROM enrollments;

SELECT * FROM sessions;

SELECT * FROM attendance;

SELECT * FROM assignments;

SELECT * FROM submissions;