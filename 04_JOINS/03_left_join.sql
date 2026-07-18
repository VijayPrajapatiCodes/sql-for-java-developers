-- ===========================================
-- LEFT JOIN
-- ===========================================

USE sql_backend;

SELECT
e.name,
d.department_name
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id;

-- Employees without Department

SELECT
e.name
FROM employee e
LEFT JOIN department d
ON e.department_id=d.department_id
WHERE d.department_id IS NULL;

-- Employee + Salary

SELECT
e.name,
s.salary
FROM employee e
LEFT JOIN salary s
ON e.id=s.id;