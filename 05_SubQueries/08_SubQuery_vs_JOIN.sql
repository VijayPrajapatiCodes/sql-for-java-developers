-- ===========================================
-- SubQuery vs JOIN
-- ===========================================

USE sql_backend;

-- JOIN Example

SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id;

-- SubQuery Example

SELECT
name,
(
    SELECT department_name
    FROM department d
    WHERE d.department_id = e.department_id
) AS department_name
FROM employee e;

-- Above Average Salary (SubQuery)

SELECT
id,
name,
salary
FROM employee
WHERE salary >
(
    SELECT AVG(salary)
    FROM employee
);

-- Department-wise Average Salary (JOIN)

SELECT
d.department_name,
AVG(e.salary) AS avg_salary
FROM employee e
JOIN department d
ON e.department_id = d.department_id
GROUP BY d.department_name;