SET FOREIGN_KEY_CHECKS = 0;



DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS programs;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS program_staff;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS sessions;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS submissions;
DROP TABLE IF EXISTS reviews;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE students(
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATETIME NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE CHECK (email LIKE '%_@_%._%'),
    phone VARCHAR(15) NOT NULL,
    city VARCHAR(50) NOT NULL,
    registration_date DATETIME NOT NULL,
    student_status TEXT NOT NULL CHECK(student_status IN ('active','inactive','dropped','completed'))
	
);


CREATE TABLE programs (
    program_id INT AUTO_INCREMENT PRIMARY KEY,
    program_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    program_status VARCHAR(20) NOT NULL,

    CHECK (program_status IN ('active','completed','upcoming'))
);


CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE CHECK (email LIKE '%_@_%._%'),
    role VARCHAR(20) NOT NULL,

    CHECK (role IN ('instructor','mentor','support'))
);

CREATE TABLE program_staff (
    program_staff_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT NOT NULL,
    staff_id INT NOT NULL,
    assigned_role VARCHAR(30) NOT NULL,

    UNIQUE(program_id, staff_id),

    CHECK (assigned_role IN ('Lead Instructor','Instructor','Mentor','Support')),

    CONSTRAINT fk_programstaff_program
        FOREIGN KEY (program_id)
        REFERENCES programs(program_id),

    CONSTRAINT fk_programstaff_staff
        FOREIGN KEY (staff_id)
        REFERENCES staff(staff_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    program_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    enrollment_status VARCHAR(20) NOT NULL,

    UNIQUE(student_id, program_id),

    CHECK (enrollment_status IN ('active','completed','dropped')),

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_enrollment_program
        FOREIGN KEY (program_id)
        REFERENCES programs(program_id)
);


CREATE TABLE sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT NOT NULL,
    session_title VARCHAR(100) NOT NULL,
    session_date DATETIME NOT NULL,
    topic VARCHAR(100) NOT NULL,

    CONSTRAINT fk_session_program
        FOREIGN KEY (program_id)
        REFERENCES programs(program_id)
);



CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    session_id INT NOT NULL,
    attendance_status VARCHAR(20) NOT NULL,
    notes VARCHAR(255),

    UNIQUE(student_id, session_id),

    CHECK (attendance_status IN ('present','absent','late','excused')),

    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_attendance_session
        FOREIGN KEY (session_id)
        REFERENCES sessions(session_id)
);

CREATE TABLE assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    program_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    due_date DATE NOT NULL,
    assignment_type VARCHAR(30) NOT NULL,

    CHECK (assignment_type IN ('Practice','Project')),

    CONSTRAINT fk_assignment_program
        FOREIGN KEY (program_id)
        REFERENCES programs(program_id)
);



CREATE TABLE submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    assignment_id INT NOT NULL,
    github_url VARCHAR(255),
    submitted_at DATETIME,
    score DECIMAL(5,2),
    feedback TEXT,
    submission_status VARCHAR(20) NOT NULL,

    UNIQUE(student_id, assignment_id),

    CHECK (score >= 0 AND score <= 100),

    CHECK (submission_status IN ('submitted','reviewed','pending')),

    CONSTRAINT fk_submission_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_submission_assignment
        FOREIGN KEY (assignment_id)
        REFERENCES assignments(assignment_id)
);



CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    reviewer_id INT NOT NULL,
    program_id INT NOT NULL,
    review_date DATE NOT NULL,
    review_score DECIMAL(5,2),

    comments TEXT,

    readiness_status VARCHAR(30) NOT NULL,

    CHECK (review_score >= 0 AND review_score <= 100),

    CHECK (readiness_status IN ('ready','needs_practice','needs_support')),

    CONSTRAINT fk_review_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_review_staff
        FOREIGN KEY (reviewer_id)
        REFERENCES staff(staff_id),

    CONSTRAINT fk_review_program
        FOREIGN KEY (program_id)
        REFERENCES programs(program_id)
);