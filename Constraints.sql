CREATE DATABASE IF NOT EXISTS fruits;

USE fruits;

CREATE TABLE IF NOT EXISTS name(
id INT PRIMARY KEY,
f_name VARCHAR(50),
age INT NOT NULL,
CONSTRAINT age_check CHECK (age>=18 AND name = "Apple")
);

INSERT INTO name VALUES(1, "Banana", 20);
INSERT INTO name VALUES(1, "Apple", 20);
INSERT INTO name VALUES(1, "Orange", 20);
INSERT INTO name VALUES(1, "Apple", 20);

SELECT * FROM name;
 