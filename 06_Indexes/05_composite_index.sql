-- ==========================================
-- Composite Index
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);

-- Create Composite Index

CREATE INDEX idx_department_salary
ON employee(department_id, salary);

-- Uses Composite Index

EXPLAIN
SELECT *
FROM employee
WHERE department_id = 101;

-- Uses Composite Index

EXPLAIN
SELECT *
FROM employee
WHERE department_id = 101
AND salary > 60000;

-- Usually cannot fully benefit from this composite index

EXPLAIN
SELECT *
FROM employee
WHERE salary > 60000;

-- ORDER BY optimization

EXPLAIN
SELECT *
FROM employee
WHERE department_id = 101
ORDER BY salary;