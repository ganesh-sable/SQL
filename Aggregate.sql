CREATE DATABASE IF NOT EXISTS college;

USE college;

CREATE TABLE IF NOT EXISTS student (
	id INT PRIMARY KEY,
    name varchar(50),
    age INT NOT NULL
);

INSERT INTO student VALUES(1,"GANESH",20);
INSERT INTO student VALUES(2, "Gaurav", 20);
INSERT INTO student VALUES(3,"Sachin",20);
INSERT INTO student VALUES(4, "Viraj", 20);
INSERT INTO student VALUES(5,"Aakash",20);
INSERT INTO student VALUES(6, "Pranav", 20);
SELECT * FROM student;

CREATE TABLE IF NOT EXISTS test
(
id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT,
marks INT,
FOREIGN KEY (student_id) REFERENCES student(id)
);


INSERT INTO test(student_id, marks) VALUES(1, 86);
INSERT INTO test(student_id, marks)VALUES(2, 82);
INSERT INTO test(student_id, marks) VALUES(3, 83);
INSERT INTO test(student_id, marks)VALUES(4, 90);
INSERT INTO test(student_id, marks) VALUES(5, 75);
INSERT INTO test(student_id, marks)VALUES(6, 81);

SELECT * FROM test;
SELECT avg(marks) FROM test;
SELECT max(marks) FROM test;
SELECT min(marks) FROM test;
SELECT sum(marks) FROM test;
SELECT count(marks) FROM test;
    
    
    