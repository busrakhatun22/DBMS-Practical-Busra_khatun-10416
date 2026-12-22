-- Name: Busra Khatun
-- Roll Number: RU-25-10416
-- Unit Number: 4
-- Question Number: 4.1
-- Practical Title: Functional Dependency & Candidate-Key Analyzer
-- Database: PostgreSQL


DROP TABLE IF EXISTS university_record;
CREATE TABLE university_record (
    student_id INT,
    student_name VARCHAR(60),
    dept_id INT,
    dept_name VARCHAR(60),
    course_id INT,
    course_name VARCHAR(60),
    faculty_id INT,
    faculty_name VARCHAR(60),
    grade CHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO university_record VALUES
(101, 'Asha', 1, 'CSE', 201, 'DBMS', 11, 'Dr Rao', 'A'),
(101, 'Asha', 1, 'CSE', 202, 'Java', 12, 'Prof Sen', 'B'),
(102, 'Ravi', 1, 'CSE', 201, 'DBMS', 11, 'Dr Rao', 'B');

SELECT * FROM university_record;

-- Example SQL grouping shows the composite key is unique:
SELECT student_id, course_id, COUNT(*)
FROM university_record
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;

-- Partial dependencies: Student_ID -> Student_Name, Dept_ID;
-- Course_ID -> Course_Name, Faculty_ID.
-- Transitive dependencies: Student_ID -> Dept_ID -> Dept_Name;
-- Course_ID -> Faculty_ID -> Faculty_Name.
-- A superkey is any set containing the candidate key, such as
-- (Student_ID, Course_ID, Student_Name). A candidate key is minimal.
