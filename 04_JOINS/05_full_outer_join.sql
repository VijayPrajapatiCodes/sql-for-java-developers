-- ===========================================
-- FULL OUTER JOIN (MySQL Workaround)
-- ===========================================

USE sql_backend;

-- FULL OUTER JOIN using UNION

SELECT
e.name,
d.department_name
FROM employee e
LEFT JOIN department d
ON e.department_id = d.department_id

UNION

SELECT
e.name,
d.department_name
FROM employee e
RIGHT JOIN department d
ON e.department_id = d.department_id;

-- Employees without Departments

SELECT
e.name,
d.department_name
FROM employee e
LEFT JOIN department d
ON e.department_id = d.department_id
WHERE d.department_id IS NULL;

-- Departments without Employees

SELECT
e.name,
d.department_name
FROM employee e
RIGHT JOIN department d
ON e.department_id = d.department_id
WHERE e.id IS NULL;