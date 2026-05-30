CREATE DATABASE IF NOT EXISTS company;
USE company;

CREATE TABLE IF NOT EXISTS student(
id INT PRIMARY KEY,
name VARCHAR(50)
);

INSERT INTO student(id, name)
VALUES
(101, "GANESH"),
(102, "GAURAV"),
(103, "SAHIL"),
(104, "MAHESH");


CREATE TABLE IF NOT EXISTS course(
cid INT PRIMARY KEY,
name VARCHAR(50)
);

INSERT INTO course(cid, name)
VALUES
(102, "MATHS"),
(104,"SCIENCE"),
(105,"PHYSIC");


SELECT * FROM student;
SELECT * FROM course;

SELECT * FROM student
INNER JOIN course
ON student.id = course.cid;

SELECT * FROM student
LEFT JOIN course
ON student.id = course.cid;

SELECT * FROM student AS s
RIGHT JOIN course AS c
ON s.id = c.cid;


SELECT * FROM student
LEFT JOIN course
ON student.id = course.cid
UNION
SELECT * FROM student AS s
RIGHT JOIN course AS c
ON s.id = c.cid;





