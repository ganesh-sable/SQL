CREATE DATABASE IF NOT EXISTS state;

USE state;

CREATE TABLE IF NOT EXISTS info
(
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(50) UNIQUE
 );

INSERT INTO info(name) VALUES("Maharashtra");
INSERT INTO info(name) VALUES("Karnataka");
INSERT INTO info(name) VALUES("Kearal");
INSERT INTO info(name) VALUES("Gujrat");
INSERT INTO info(name) VALUES("Delhi");

SELECT * FROM info;

CREATE TABLE IF NOT EXISTS donation(
id INT AUTO_INCREMENT PRIMARY KEY,
sid INT,
city VARCHAR(50),
money INT,
FOREIGN KEY (sid) REFERENCES info(id)
);

INSERT INTO donation(sid, city, money) VALUES(1, "Mumbai", 25000);
INSERT INTO donation(sid, city, money) VALUES(2, "Bengaluru", 23000);
INSERT INTO donation(sid, city, money) VALUES(3, "Kochi", 18000);
INSERT INTO donation(sid, city, money) VALUES(4, "Ahmedabad", 24000);
INSERT INTO donation(sid, city, money) VALUES(5, "New delhi", 21000);

SELECT * FROM donation;
SELECT * FROM donation WHERE money > 22000;
SELECT * FROM donation WHERE money <= 20000;
SELECT * FROM donation WHERE money > 22000 AND city ="Mumbai";
SELECT * FROM donation WHERE money BETWEEN 10000 AND 20000;
SELECT * FROM donation WHERE city IN ("Mumbai", "Bengaluru");
SELECT * FROM donation LIMIT 3;
