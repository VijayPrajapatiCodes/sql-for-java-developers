-- ===========================================
-- Introduction to SubQueries
-- ===========================================

USE sql_backend;

-- Average Salary

SELECT AVG(salary)
FROM employee;

-- Employees earning above average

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

-- SubQuery in SELECT

SELECT
name,
salary,
(
    SELECT AVG(salary)
    FROM employee
) AS average_salary
FROM employee;

-- SubQuery in FROM

SELECT *
FROM
(
    SELECT
    id,
    name,
    salary
    FROM employee
    WHERE salary > 50000
) AS high_salary;

-- SubQuery in HAVING

SELECT
department_id,
AVG(salary) AS avg_salary
FROM employee
GROUP BY department_id
HAVING AVG(salary) >
(
    SELECT AVG(salary)
    FROM employee
);

-- SubQuery in UPDATE

UPDATE employee
SET bonus = 5000
WHERE salary >
(
    SELECT AVG(salary)
    FROM employee
);

-- SubQuery in DELETE

DELETE FROM employee
WHERE salary <
(
    SELECT AVG(salary)
    FROM employee
);