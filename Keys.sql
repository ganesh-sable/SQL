CREATE DATABASE IF NOT EXISTS project;

USE project;

CREATE TABLE IF NOT EXISTS profile(
id INT PRIMARY KEY,
roll_no INT UNIQUE,
name VARCHAR(50),
college VARCHAR(50),
marks INT NOT NULL
);

INSERT INTO profile VALUES(1,122,"Ganesh","TKIET", 34);
INSERT INTO profile VALUES(2,120, "Gaurav","TKIET", 38);
INSERT INTO profile VALUES(3,127, "Sachin","TKIET", 29);
INSERT INTO profile VALUES(4,118, "Viraj","TKIET", 40);

SELECT * FROM profile;

SELECT * FROM profile ORDER BY marks ASC;
SELECT * FROM profile ORDER BY marks DESC;

CREATE TABLE IF NOT EXISTS skills(
id INT AUTO_INCREMENT PRIMARY KEY,
cus_id INT,
FOREIGN KEY (cus_id) references profile(id),
skills varchar(50) NOT NULL
);

INSERT INTO skills(cus_id, skills) VALUES(1, "pandas");
INSERT INTO skills(cus_id, skills) VALUES(1, "Matplotlib");
INSERT INTO skills(cus_id, skills) VALUES(1, "Numpy");
select *from skills;




