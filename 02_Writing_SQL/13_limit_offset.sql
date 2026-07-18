-- ===========================================
-- LIMIT & OFFSET Examples
-- ===========================================

USE sql_backend;

-- First 5 Students

SELECT *
FROM student
ORDER BY id
LIMIT 5;

-- Next 5 Students

SELECT *
FROM student
ORDER BY id
LIMIT 5 OFFSET 5;

-- Top 3 Oldest Students

SELECT *
FROM student
ORDER BY age DESC
LIMIT 3;

-- Youngest 2 Students

SELECT *
FROM student
ORDER BY age ASC
LIMIT 2;