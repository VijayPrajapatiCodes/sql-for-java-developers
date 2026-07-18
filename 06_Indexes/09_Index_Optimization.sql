-- ==========================================
-- Index Optimization Examples
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2),
    gender CHAR(1)
);

-- Good Indexes

CREATE UNIQUE INDEX idx_email
ON employee(email);

CREATE INDEX idx_department_salary
ON employee(department_id, salary);

-- JOIN Optimization

EXPLAIN
SELECT *
FROM employee e
JOIN department d
ON e.department_id = d.id;

-- ORDER BY Optimization

EXPLAIN
SELECT *
FROM employee
ORDER BY salary;

-- GROUP BY Optimization

EXPLAIN
SELECT department_id,
COUNT(*)
FROM employee
GROUP BY department_id;

-- Bad Example (Leading Wildcard)

EXPLAIN
SELECT *
FROM employee
WHERE name LIKE '%Rahul';

-- Better Example

EXPLAIN
SELECT *
FROM employee
WHERE name LIKE 'Rahul%';

-- Function on Indexed Column

EXPLAIN
SELECT *
FROM employee
WHERE UPPER(email) = 'ABC@GMAIL.COM';