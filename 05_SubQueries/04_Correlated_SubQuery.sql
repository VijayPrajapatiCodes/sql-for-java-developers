-- ===========================================
-- Correlated SubQuery
-- ===========================================

USE sql_backend;

-- Employees earning above their department average

SELECT
e.id,
e.name,
e.salary,
e.department_id
FROM employee e
WHERE e.salary >
(
    SELECT AVG(e2.salary)
    FROM employee e2
    WHERE e2.department_id = e.department_id
);

-- Same query using JOIN (often better for performance)

SELECT
e.name,
e.salary,
d.avg_salary
FROM employee e
JOIN
(
    SELECT
    department_id,
    AVG(salary) AS avg_salary
    FROM employee
    GROUP BY department_id
) d
ON e.department_id = d.department_id
WHERE e.salary > d.avg_salary;