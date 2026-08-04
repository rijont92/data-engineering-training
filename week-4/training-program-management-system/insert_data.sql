-- PROGRAMS
INSERT INTO programs
(program_name, description, start_date, end_date, program_status)
VALUES
('Data Engineering',
'Python, SQL, Databricks, ETL and Data Pipelines',
'2026-07-01',
'2026-09-30',
'active'),

('Full Stack Development',
'Frontend and Backend Web Development',
'2026-07-15',
'2026-11-15',
'active');



-- STAFF
INSERT INTO staff
(first_name,last_name,email,role)
VALUES
('Korab','Duklini','korab@unity.com','instructor'),
('Egzon','Uka','egzon@unity.com','mentor'),
('Drin','Fejzullahu','drin@unity.com','support');


-- PROGRAM STAFF
INSERT INTO program_staff
(program_id,staff_id,assigned_role)
VALUES
(1,1,'Lead Instructor'),
(1,2,'Mentor'),
(2,3,'Support'),
(2,1,'Instructor');



-- STUDENTS
INSERT INTO students
(first_name,last_name,date_of_birth,email,phone,city,registration_date,student_status)
VALUES
('Rijon','Tahiri','2009-02-10','rijon@gmail.com','049111111','VUSHTRRI','2026-07-01','active'),
('Erlis','Bunjaku','2008-08-12','erlis@gmail.com','049111112','Prishtina','2026-07-01','active'),
('Leard','Kalludra','2008-04-05','leard@gmail.com','049111113','Mitrovica','2026-07-01','active'),
('Melos','Beqiri','2008-11-20','melos@gmail.com','049111114','Peja','2026-07-01','active'),
('Ensar','Aliu','2008-07-18','ensar@gmail.com','049111115','Gjilan','2026-07-01','active'),
('Urim','Avdiu','2008-06-09','urim.wrong@gmail.com','049111116','Prizren','2026-07-02','active'),
('Rijad','Shtitarica','2008-01-15','rijad@gmail.com','049111117','Ferizaj','2026-07-02','active'),
('Yllza','Azemi','2008-09-03','yllza@gmail.com','049111118','Prishtina','2026-07-02','active'),
('Eliesa','Krasniqi','2008-12-01','eliesa@gmail.com','049111119','Vushtrri','2026-07-02','active'),
('Amar','Fejzullahu','2008-03-11','amar@gmail.com','049111120','Mitrovica','2026-07-03','dropped');



-- ENROLLMENTS
INSERT INTO enrollments
(student_id,program_id,enrollment_date,enrollment_status)
VALUES
(1,1,'2026-07-01','active'),
(2,1,'2026-07-01','active'),
(3,1,'2026-07-01','active'),
(4,1,'2026-07-01','active'),
(5,1,'2026-07-01','active'),
(6,2,'2026-07-02','active'),
(7,2,'2026-07-02','active'),
(8,2,'2026-07-02','active'),
(9,2,'2026-07-02','active'),
(10,1,'2026-07-03','dropped');



-- SESSIONS
INSERT INTO sessions
(program_id,session_title,session_date,topic)
VALUES
(1,'Introduction to Data Engineering','2026-07-05 10:00:00','Introduction'),
(1,'SQL Foundations','2026-07-07 10:00:00','SQL'),
(1,'Python ETL','2026-07-09 10:00:00','Python'),
(2,'React Basics','2026-07-06 14:00:00','React'),
(2,'REST APIs','2026-07-08 14:00:00','Backend');



-- ATTENDANCE
INSERT INTO attendance
(student_id,session_id,attendance_status,notes)
VALUES
(1,1,'present',NULL),
(2,1,'present',NULL),
(3,1,'late','Arrived 15 minutes late'),
(4,1,'present',NULL),
(5,1,'absent','Sick'),

(1,2,'present',NULL),
(2,2,'late','Traffic'),
(3,2,'present',NULL),
(4,2,'absent','Family emergency'),
(5,2,'present',NULL),

(1,3,'present',NULL),
(2,3,'present',NULL),
(3,3,'present',NULL),
(4,3,'late','Late arrival'),
(5,3,'present',NULL),

(6,4,'present',NULL),
(7,4,'present',NULL),
(8,4,'late','Internet issues'),
(9,4,'absent','No notice'),

(6,5,'present',NULL),
(7,5,'late','Late'),
(8,5,'present',NULL),
(9,5,'present',NULL);



-- ASSIGNMENTS
INSERT INTO assignments
(program_id,title,description,due_date,assignment_type)
VALUES
(1,'SQL Reporting Challenge','Create business reports using SQL','2026-07-10','Practice'),
(1,'Python ETL Pipeline','Build an ETL pipeline','2026-07-15','Project'),
(1,'Database Design','Normalize a training database','2026-07-18','Project'),
(2,'React Portfolio','Create a React portfolio website','2026-07-12','Practice'),
(2,'Full Stack CRUD App','Develop a CRUD application','2026-07-20','Project');



-- SUBMISSIONS
INSERT INTO submissions
(student_id,assignment_id,github_url,submitted_at,score,feedback,submission_status)
VALUES

(1,1,'https://github.com/rijon/sql-report','2026-07-09 18:00:00',98,'Excellent work','reviewed'),
(2,1,'https://github.com/erlis/sql','2026-07-10 19:00:00',91,'Very good','reviewed'),
(3,1,'https://github.com/leard/sql','2026-07-10 20:00:00',75,NULL,'reviewed'),
(4,1,'https://github.com/melos/sql','2026-07-10 18:30:00',52,'Needs improvement','reviewed'),
(5,1,'https://github.com/ensar/sql','2026-07-11 10:00:00',35,'Practice more JOINs','reviewed'),

(1,2,'https://github.com/rijon/etl','2026-07-15 15:00:00',100,'Outstanding','reviewed'),
(2,2,'https://github.com/erlis/etl','2026-07-15 16:00:00',82,'Good job','reviewed'),
(3,2,'https://github.com/leard/etl','2026-07-15 18:00:00',68,NULL,'reviewed'),
(5,2,'https://github.com/ensar/etl','2026-07-16 10:00:00',45,'Pipeline incomplete','reviewed'),

(1,3,'https://github.com/rijon/db','2026-07-18 17:00:00',95,'Excellent database design','reviewed'),
(2,3,'https://github.com/erlis/db','2026-07-18 18:00:00',87,NULL,'reviewed'),
(4,3,'https://github.com/melos/db','2026-07-18 19:00:00',61,'Normalization can improve','reviewed'),

(6,4,'https://github.com/urim/react','2026-07-12 15:00:00',93,'Great UI','reviewed'),
(7,4,'https://github.com/rijad/react','2026-07-12 16:00:00',81,'Nice work','reviewed'),
(8,4,'https://github.com/yllza/react','2026-07-12 17:00:00',69,NULL,'reviewed'),

(6,5,'https://github.com/urim/crud','2026-07-20 16:00:00',97,'Excellent project','reviewed'),
(7,5,'https://github.com/rijad/crud','2026-07-20 17:00:00',84,'Well structured','reviewed'),
(9,5,'https://github.com/eliesa/crud','2026-07-20 18:00:00',56,'Backend needs improvement','reviewed');



-- REVIEWS
INSERT INTO reviews
(student_id,reviewer_id,program_id,review_date,review_score,comments,readiness_status)
VALUES
(1,1,1,'2026-07-25',96,'Ready for internship','ready'),
(2,2,1,'2026-07-25',88,'Strong SQL skills','ready'),
(3,2,1,'2026-07-25',74,'Needs more Python practice','needs_practice'),
(4,1,1,'2026-07-25',63,'Attendance should improve','needs_support'),
(5,2,1,'2026-07-25',49,'Requires additional mentoring','needs_support'),
(6,3,2,'2026-07-25',92,'Very good progress','ready'),
(7,3,2,'2026-07-25',84,'Consistent performance','ready'),
(8,3,2,'2026-07-25',70,NULL,'needs_practice'),
(9,3,2,'2026-07-25',60,'Backend skills need improvement','needs_support');

SELECT * FROM students;