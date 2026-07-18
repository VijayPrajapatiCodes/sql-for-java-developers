-- ===========================================
-- HAVING Clause
-- ===========================================

USE sql_backend;

-- Departments having more than 2 employees

SELECT department,
COUNT(*) AS total_employees
FROM employee
GROUP BY department
HAVING COUNT(*) > 2;

-- Departments with average salary > 45000

SELECT department,
AVG(salary) AS average_salary
FROM employee
GROUP BY department
HAVING AVG(salary) > 45000;

-- Departments with total salary > 100000

SELECT department,
SUM(salary) AS total_salary
FROM employee
GROUP BY department
HAVING SUM(salary) > 100000;

-- Departments with maximum salary > 55000

SELECT department,
MAX(salary)
FROM employee
GROUP BY department
HAVING MAX(salary) > 55000;

-- WHERE + HAVING

SELECT department,
AVG(salary)
FROM employee
WHERE salary > 30000
GROUP BY department
HAVING AVG(salary) > 45000;