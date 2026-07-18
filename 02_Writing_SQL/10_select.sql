-- ===========================================
-- SELECT Examples
-- ===========================================

USE sql_backend;

-- Select All Columns

SELECT *
FROM student;

-- Select Specific Columns

SELECT name, age
FROM student;

-- Alias

SELECT
name AS Student_Name,
age AS Student_Age
FROM student;

-- DISTINCT

SELECT DISTINCT age
FROM student;