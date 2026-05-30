CREATE DATABASE IF NOT EXISTS school;

USE school;

CREATE TABLE IF NOT EXISTS student(
	rollno INT PRIMARY KEY,
    name varchar(50),
    marks INT,
    grade VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO student
(rollno, name, marks, grade, city)
VALUES 
(101, "Ganesh", 97, "A", "Mandur"),
(102, "Gaurav", 90, "A", "Danoli"),
(103,"Sachin",80, "B", "Gova"),
(104, "Viraj",85,"B", "Kolhapur"),
(105,"Aakash",79, "B", "Malshiras"),
(106, "Pranav", 95, "A", "Warana");

SELECT * FROM student;
SELECT DISTINCT city FROM student;

SET SQL_SAFE_UPDATES = 0;

UPDATE student
SET grade = "O"
WHERE grade = "A" ;

UPDATE student
SET marks = marks +1;

UPDATE student 
SET marks = 12
WHERE rollno = 105;

SELECT * FROM student;

DELETE FROM student
WHERE marks <35;

SELECT * FROM student;