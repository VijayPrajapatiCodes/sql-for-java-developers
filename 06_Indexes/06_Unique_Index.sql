-- ==========================================
-- Unique Index
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

-- Create Unique Index

CREATE UNIQUE INDEX idx_email
ON employee(email);

-- Insert Data

INSERT INTO employee
VALUES
(1,'Vijay','vijay@gmail.com'),
(2,'Rahul','rahul@gmail.com');

-- Duplicate Entry (Will Fail)

INSERT INTO employee
VALUES
(3,'Neha','rahul@gmail.com');

-- View Indexes

SHOW INDEX
FROM employee;

-- Execution Plan

EXPLAIN
SELECT *
FROM employee
WHERE email='rahul@gmail.com';