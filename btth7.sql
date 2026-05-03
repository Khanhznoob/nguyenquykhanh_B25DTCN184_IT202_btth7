CREATE DATABASE edu_learning_management;
USE edu_learning_management;

CREATE TABLE students (
    id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100),
    age INT
);

CREATE TABLE courses (
    id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100)
);

CREATE TABLE enrollments (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    score FLOAT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO students 
VALUES
('SV001', 'Nguyen Van A', 20),
('SV002', 'Tran Thi B', 19),
('SV003', 'Le Van C', 18),
('SV004', 'Pham Thi D', 21),
('SV005', 'Hoang Van E', 19);

INSERT INTO courses 
VALUES
('C001', 'Tiếng Anh Giao Tiếp'),
('C002', 'Triết học'),
('C003', 'Tin học');

INSERT INTO enrollments 
VALUES
('SV001', 'C001', 8),
('SV002', 'C001', 9),
('SV003', 'C001', 9),
('SV001', 'C002', 7),
('SV004', 'C003', 6);

SELECT *
FROM students
WHERE age < (
    SELECT age FROM students WHERE id = 'SV001'
);

SELECT s.full_name, s.id, e.score
FROM students s, enrollments e, courses c
WHERE s.id = e.student_id
AND e.course_id = c.id
AND c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(score)
    FROM enrollments e2, courses c2
    WHERE e2.course_id = c2.id
    AND c2.course_name = 'Tiếng Anh Giao Tiếp'
);

SELECT *
FROM students s
WHERE NOT EXISTS (
    SELECT * 
    FROM enrollments e
    WHERE e.student_id = s.id
);

DELETE FROM enrollments
WHERE course_id = (
    SELECT id 
    FROM courses 
    WHERE course_name = 'Triết học'
);

DELETE FROM courses
WHERE course_name = 'Triết học';