

DROP DATABASE IF EXISTS student_records;
CREATE DATABASE student_records;
USE student_records;


-- Tables


-- Classes table
CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- Students table
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_no VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    class_id INT,
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

-- Teachers table
CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);

-- Subjects table
CREATE TABLE subjects (
    subject_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- Enrollments (Many-to-Many: students ↔ subjects)
CREATE TABLE enrollments (
    student_id INT,
    subject_id INT,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Scores table
CREATE TABLE scores (
    score_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    marks INT CHECK (marks >= 0 AND marks <= 100),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);


-- Sample Data

-- Classes
INSERT INTO classes (name) VALUES 
('Form 1A'),
('Form 2B');

-- Teachers
INSERT INTO teachers (first_name, last_name, email) VALUES
('Grace', 'Mwangi', 'grace.mwangi@example.com'),
('David', 'Otieno', 'david.otieno@example.com');

-- Subjects
INSERT INTO subjects (name, teacher_id) VALUES
('Mathematics', 1),  -- taught by Grace
('English', 2);      -- taught by David

-- Students
INSERT INTO students (admission_no, first_name, last_name, class_id) VALUES
('ADM001', 'Alice', 'Kamau', 1),
('ADM002', 'Brian', 'Mutiso', 1),
('ADM003', 'Carol', 'Omondi', 2);

-- Enrollments (who takes which subjects)
INSERT INTO enrollments (student_id, subject_id) VALUES
(1, 1), -- Alice -> Mathematics
(1, 2), -- Alice -> English
(2, 1), -- Brian -> Mathematics
(3, 2); -- Carol -> English

-- Scores
INSERT INTO scores (student_id, subject_id, marks) VALUES
(1, 1, 85), -- Alice, Math
(1, 2, 90), -- Alice, English
(2, 1, 70), -- Brian, Math
(3, 2, 88); -- Carol, English
