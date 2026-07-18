-- ==========================================
-- B+Tree Index Examples
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT
);

-- Secondary B+Tree Index

CREATE INDEX idx_salary
ON employee(salary);

-- Equality Search

SELECT *
FROM employee
WHERE salary = 60000;

-- Range Search

SELECT *
FROM employee
WHERE salary BETWEEN 50000 AND 70000;

-- ORDER BY

SELECT *
FROM employee
ORDER BY salary;

-- Check Execution Plan

EXPLAIN
SELECT *
FROM employee
WHERE salary BETWEEN 50000 AND 70000;