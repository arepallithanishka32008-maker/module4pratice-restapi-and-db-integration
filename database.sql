CREATE DATABASE studentdb;
USE studentdb;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    branch VARCHAR(50) NOT NULL
);

INSERT INTO students VALUES
(101, 'ABC', 'CSE'),
(102, 'DEF', 'ECE');

SELECT * FROM students;
