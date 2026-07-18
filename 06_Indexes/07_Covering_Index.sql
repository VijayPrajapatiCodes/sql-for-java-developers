-- ==========================================
-- Covering Index
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);

-- Covering Index

CREATE INDEX idx_email_name
ON employee(email, name);

-- Covered Query

EXPLAIN
SELECT name
FROM employee
WHERE email = 'rahul@gmail.com';

-- Composite Covering Index

CREATE INDEX idx_department_name_salary
ON employee(department_id, name, salary);

EXPLAIN
SELECT name, salary
FROM employee
WHERE department_id = 101;

-- Not Covered

EXPLAIN
SELECT email, salary
FROM employee
WHERE name = 'Rahul';