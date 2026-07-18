-- ===========================================
-- Single Row SubQuery
-- ===========================================

USE sql_backend;

-- Highest Salary

SELECT *
FROM employee
WHERE salary =
(
    SELECT MAX(salary)
    FROM employee
);

-- Lowest Salary

SELECT *
FROM employee
WHERE salary =
(
    SELECT MIN(salary)
    FROM employee
);

-- Above Average Salary

SELECT
name,
salary
FROM employee
WHERE salary >
(
    SELECT AVG(salary)
    FROM employee
);

-- Below Average Salary

SELECT
name,
salary
FROM employee
WHERE salary <
(
    SELECT AVG(salary)
    FROM employee
);

-- Same Department as Rahul

SELECT *
FROM employee
WHERE department_id =
(
    SELECT department_id
    FROM employee
    WHERE name = 'Rahul'
);

-- Salary greater than or equal to average

SELECT *
FROM employee
WHERE salary >=
(
    SELECT AVG(salary)
    FROM employee
);