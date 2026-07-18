-- ===========================================
-- ORDER BY Examples
-- ===========================================

USE sql_backend;

-- Age Ascending

SELECT *
FROM student
ORDER BY age ASC;

-- Age Descending

SELECT *
FROM student
ORDER BY age DESC;

-- Name Ascending

SELECT *
FROM student
ORDER BY name ASC;

-- Multiple Sorting

SELECT *
FROM employee
ORDER BY department ASC, salary DESC;