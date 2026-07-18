-- ==========================================
-- EXPLAIN Examples
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    department_id INT
);

CREATE INDEX idx_email
ON employee(email);

CREATE INDEX idx_salary
ON employee(salary);

-- Primary Key Lookup

EXPLAIN
SELECT *
FROM employee
WHERE id = 10;

-- Secondary Index Lookup

EXPLAIN
SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';

-- Range Scan

EXPLAIN
SELECT *
FROM employee
WHERE salary BETWEEN 50000 AND 70000;

-- Full Table Scan

EXPLAIN
SELECT *
FROM employee;

-- ORDER BY

EXPLAIN
SELECT *
FROM employee
ORDER BY salary;

-- Composite Index Example

CREATE INDEX idx_department_salary
ON employee(department_id, salary);

EXPLAIN
SELECT *
FROM employee
WHERE department_id = 101
AND salary > 50000;