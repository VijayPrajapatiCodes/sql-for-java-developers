USE sql_backend;

-- Count Employees

SELECT department,
COUNT(*)
FROM employee
GROUP BY department;

-- Average Salary

SELECT department,
AVG(salary)
FROM employee
GROUP BY department;

-- Highest Salary

SELECT department,
MAX(salary)
FROM employee
GROUP BY department;

-- Lowest Salary

SELECT department,
MIN(salary)
FROM employee
GROUP BY department;

-- Total Salary

SELECT department,
SUM(salary)
FROM employee
GROUP BY department;