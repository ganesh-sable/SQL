CREATE DATABASE IF NOT EXISTS university;

USE university;

CREATE TABLE IF NOT EXISTS college(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

INSERT INTO college(name, city)
VALUES
("TKIET", "Warananagar"),
("DYPatil", "Kolhapur"),
("KIT", "Kolhapur"),
("RIT", "Eshawarpur");

SELECT * FROM college;

SELECT DISTINCT city FROM college;

CREATE TABLE IF NOT EXISTS student(
    id INT AUTO_INCREMENT PRIMARY KEY,
    sid INT,
    name VARCHAR(50),
    marks INT,

    FOREIGN KEY (sid)
    REFERENCES college(id)

    ON DELETE CASCADE
    ON UPDATE CASCADE
);

INSERT INTO student(sid, name, marks)
VALUES
(1,"GANESH", 86),
(1,"GAURAV", 88),
(2,"VIRAJ", 79),
(3,"SACHIN", 70),
(4,"SAHIL", 67);

SELECT * FROM student;

ALTER TABLE student
ADD age INT;

SELECT * FROM student;

ALTER TABLE student
RENAME COLUMN name TO student_name;

ALTER TABLE student
MODIFY marks FLOAT;

CHANGE age sage FLOAT;
SELECT * FROM student;