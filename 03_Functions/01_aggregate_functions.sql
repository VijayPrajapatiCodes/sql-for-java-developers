-- ===========================================
-- Aggregate Functions
-- ===========================================

USE sql_backend;

-- Count Employees

SELECT COUNT(*)
FROM employee;

-- Total Salary

SELECT SUM(salary)
FROM employee;

-- Average Salary

SELECT AVG(salary)
FROM employee;

-- Highest Salary

SELECT MAX(salary)
FROM employee;

-- Lowest Salary

SELECT MIN(salary)
FROM employee;