-- ===========================================
-- String Functions
-- ===========================================

USE sql_backend;

-- Uppercase

SELECT UPPER(name)
FROM employee;

-- Lowercase

SELECT LOWER(name)
FROM employee;

-- Length

SELECT name,
LENGTH(name) AS Total_Characters
FROM employee;

-- Full Name

SELECT CONCAT(first_name,' ',last_name)
AS Full_Name
FROM employee;

-- Substring

SELECT SUBSTRING(name,1,3)
FROM employee;

-- Trim

SELECT TRIM(name)
FROM employee;

-- Replace

SELECT REPLACE(name,'a','@')
FROM employee;