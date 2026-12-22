-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 3
-- Question Number: 3.1
-- Practical Title: Academic Records: DDL, DML & Constraints
-- Database: PostgreSQL

DROP TABLE IF EXISTS enrollment, course, faculty, student, department CASCADE;

CREATE TABLE department (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) UNIQUE NOT NULL
);
CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 16),
    department_id INT REFERENCES department(department_id)
);
CREATE TABLE faculty (
    faculty_id SERIAL PRIMARY KEY,
    faculty_name VARCHAR(60) NOT NULL,
    department_id INT REFERENCES department(department_id)
);
CREATE TABLE course (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(60) NOT NULL,
    department_id INT REFERENCES department(department_id),
    faculty_id INT REFERENCES faculty(faculty_id)
);
CREATE TABLE enrollment (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES student(student_id),
    course_id INT REFERENCES course(course_id),
    grade VARCHAR(2) CHECK (grade IN ('A', 'B', 'C', 'D', 'F')),
    UNIQUE (student_id, course_id)
);

INSERT INTO department (department_name) VALUES ('CSE'), ('ECE'), ('ME');
INSERT INTO student (student_name, email, age, department_id) VALUES
('Aarav', 'aarav@example.com', 19, 1),
('Diya', 'diya@example.com', 20, 1),
('Ishaan', 'ishaan@example.com', 18, 2),
('Sara', 'sara@example.com', 19, 2),
('Kabir', 'kabir@example.com', 21, 3),
('Anaya', 'anaya@example.com', 20, 3),
('Rohan', 'rohan@example.com', 18, 1),
('Meera', 'meera@example.com', 19, 2);

INSERT INTO faculty (faculty_name, department_id) VALUES
('Dr. Rao', 1), ('Prof. Sen', 1), ('Dr. Das', 2), ('Prof. Roy', 3);
INSERT INTO course (course_name, department_id, faculty_id) VALUES
('DBMS', 1, 1), ('Java', 1, 2), ('Networks', 1, 1),
('Digital Logic', 2, 3), ('Electronics', 2, 3), ('Mechanics', 3, 4);
INSERT INTO enrollment (student_id, course_id, grade) VALUES
(1,1,'A'), (1,2,'B'), (2,1,'B'), (3,4,'A'), (4,5,'B'), (5,6,'A'),
(6,6,'B'), (7,1,'C'), (7,3,'B'), (8,4,'A'), (2,2,'A'), (3,5,'B');

-- ALTER example
ALTER TABLE student ADD COLUMN city VARCHAR(40) DEFAULT 'Bhilai';
UPDATE student SET city = 'Raipur' WHERE student_id = 2;

-- DELETE example: delete a student with no enrolment only if one exists.
-- This sample has enrolments for all students, so use a safe conditional delete:
DELETE FROM student
WHERE student_id = 999;

SELECT COUNT(*) AS student_count FROM student;
SELECT COUNT(*) AS department_count FROM department;
SELECT COUNT(*) AS faculty_count FROM faculty;
SELECT COUNT(*) AS course_count FROM course;
SELECT COUNT(*) AS enrollment_count FROM enrollment;

-- Constraint demonstrations (run individually; expected to fail):
-- INSERT INTO student (student_name, email, age, department_id)
-- VALUES ('Bad Age', 'bad@example.com', 12, 1);
-- INSERT INTO student (student_name, email, age, department_id)
-- VALUES ('Bad Department', 'baddept@example.com', 20, 999);
