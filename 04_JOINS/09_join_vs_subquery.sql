-- ===========================================
-- JOIN vs SUBQUERY
-- ===========================================

USE sql_backend;

-- JOIN Example

SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id;

-- Employees earning above average salary

SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);

-- Employee with highest salary

SELECT *
FROM employee
WHERE salary =
(
SELECT MAX(salary)
FROM employee
);

-- Department-wise average salary

SELECT
d.department_name,
AVG(s.salary)
FROM employee e
JOIN department d
ON e.department_id = d.department_id
JOIN salary s
ON e.id = s.employee_id
GROUP BY d.department_name;

-- Correlated Subquery

SELECT
e.name,
e.salary
FROM employee e
WHERE e.salary >
(
SELECT AVG(e2.salary)
FROM employee e2
WHERE e2.department_id = e.department_id
);