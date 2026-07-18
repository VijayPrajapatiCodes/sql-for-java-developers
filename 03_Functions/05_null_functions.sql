-- ===========================================
-- NULL Functions
-- ===========================================

USE sql_backend;

-- Find NULL Emails

SELECT *
FROM employee
WHERE email IS NULL;

-- Find Non NULL Emails

SELECT *
FROM employee
WHERE email IS NOT NULL;

-- Replace NULL

SELECT
name,
IFNULL(email,'Not Available') AS Email
FROM employee;

-- First Non NULL Value

SELECT
name,
COALESCE(phone,email,'No Contact') AS Contact
FROM employee;

-- NULLIF Example

SELECT NULLIF(100,100);

SELECT NULLIF(100,50);

-- Divide by Zero Protection

SELECT
salary / NULLIF(total_employee,0)
FROM company_report;