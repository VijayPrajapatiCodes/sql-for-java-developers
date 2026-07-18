-- ===========================================
-- ANY & ALL
-- ===========================================

USE sql_backend;

-- Salary greater than ANY salary in department 101

SELECT
id,
name,
salary
FROM employee
WHERE salary > ANY
(
    SELECT salary
    FROM employee
    WHERE department_id = 101
);

-- Salary greater than ALL salaries in department 101

SELECT
id,
name,
salary
FROM employee
WHERE salary > ALL
(
    SELECT salary
    FROM employee
    WHERE department_id = 101
);

-- Salary less than ALL salaries in department 102

SELECT
id,
name,
salary
FROM employee
WHERE salary < ALL
(
    SELECT salary
    FROM employee
    WHERE department_id = 102
);

-- Salary greater than ANY salary in department 102

SELECT
id,
name,
salary
FROM employee
WHERE salary > ANY
(
    SELECT salary
    FROM employee
    WHERE department_id = 102
);