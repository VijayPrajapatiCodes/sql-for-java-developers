-- ==========================================
-- Clustered vs Non-Clustered Index
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    salary DECIMAL(10,2)
);

-- Secondary Index

CREATE INDEX idx_email
ON employee(email);

-- Uses Clustered Index (Primary Key)

SELECT *
FROM employee
WHERE id = 5;

-- Uses Secondary Index

SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';

-- Execution Plan

EXPLAIN
SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';