-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 2
-- Question Number: 2.3
-- Practical Title: Relational Algebra Query Workbench
-- Database: PostgreSQL

DROP TABLE IF EXISTS enrollment, course, department, student CASCADE;

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
CREATE TABLE course (
    course_id INT PRIMARY KEY,
    title VARCHAR(60),
    dept_id INT REFERENCES department(dept_id)
);
CREATE TABLE enrollment (
    student_id INT REFERENCES student(student_id),
    course_id INT REFERENCES course(course_id),
    grade CHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO department VALUES (1, 'CSE'), (2, 'ECE');
INSERT INTO student VALUES (101, 'Asha', 1), (102, 'Vikram', 1), (103, 'Mina', 2);
INSERT INTO course VALUES (201, 'DBMS', 1), (202, 'Java', 1), (203, 'Circuits', 2);
INSERT INTO enrollment VALUES (101, 201, 'A'), (101, 202, 'B'), (102, 201, 'B'), (103, 203, 'A');

-- 1. Students of the CSE department.
-- Relational algebra: σ Dept_Name='CSE' (STUDENT ⋈ DEPARTMENT)
SELECT s.student_id, s.name
FROM student s JOIN department d ON s.dept_id = d.dept_id
WHERE d.dept_name = 'CSE';

-- 2. Students enrolled in DBMS.
-- Relational algebra: π Student_ID, Name (STUDENT ⋈ ENROLLMENT ⋈ σ Title='DBMS'(COURSE))
SELECT DISTINCT s.student_id, s.name
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id
WHERE c.title = 'DBMS';

-- 3. Courses with no enrolments.
-- Relational algebra: COURSE - π Course_ID, Title, Dept_ID (COURSE ⋈ ENROLLMENT)
SELECT c.course_id, c.title
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
WHERE e.course_id IS NULL;

-- 4. Students enrolled in every course offered by CSE (division concept).
SELECT s.student_id, s.name
FROM student s
WHERE NOT EXISTS (
    SELECT 1 FROM course c
    WHERE c.dept_id = 1
      AND NOT EXISTS (
          SELECT 1 FROM enrollment e
          WHERE e.student_id = s.student_id AND e.course_id = c.course_id
      )
);

-- 5. Students enrolled in either DBMS or Java (union concept).
SELECT DISTINCT s.student_id, s.name
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id
WHERE c.title IN ('DBMS', 'Java');
