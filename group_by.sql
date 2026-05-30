CREATE DATABASE IF NOT EXISTS coding;

USE coding;

CREATE TABLE IF NOT EXISTS student(
	id INT PRIMARY KEY,
    name varchar(50),
    age INT NOT NULL,
    city VARCHAR(50)
);

INSERT INTO student VALUES(1,"GANESH",20, "Mandur");
INSERT INTO student VALUES(2, "Gaurav", 20, "Danoli");
INSERT INTO student VALUES(3,"Sachin",20, "Gova");
INSERT INTO student VALUES(4, "Viraj", 20, "Kolhapur");
INSERT INTO student VALUES(5,"Aakash",20, "Malshiras");
INSERT INTO student VALUES(6, "Pranav", 20,"Warana");
SELECT * FROM student;

SELECT city , count(name) FROM student GROUP BY city;
SELECT DISTINCT city, name FROM student;
SELECT city ,count(age)
FROM student 
where name = "Ganesh" AND name = "Gaurav"
GROUP BY city 
HAVING count(age)>0
ORDER BY city ASC;
    


