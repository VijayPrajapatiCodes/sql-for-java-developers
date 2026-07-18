-- ==========================================
-- How Index Works
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);

-- Query using Primary Key Index

SELECT *
FROM employee
WHERE id = 100;

-- Create Secondary Index

CREATE INDEX idx_employee_email
ON employee(email);

-- Query using Email Index

SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';

-- Check Query Execution Plan

EXPLAIN
SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';