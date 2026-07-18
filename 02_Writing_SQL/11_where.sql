-- ===========================================
-- WHERE Clause Examples
-- ===========================================

USE sql_backend;

-- Equal

SELECT *
FROM student
WHERE age = 21;

-- Greater Than

SELECT *
FROM student
WHERE age > 20;

-- AND

SELECT *
FROM student
WHERE city='Lucknow'
AND age>20;

-- OR

SELECT *
FROM student
WHERE city='Lucknow'
OR city='Delhi';

-- IN

SELECT *
FROM student
WHERE city IN ('Lucknow','Delhi','Kanpur');

-- BETWEEN

SELECT *
FROM student
WHERE age BETWEEN 20 AND 22;

-- LIKE

SELECT *
FROM student
WHERE name LIKE 'V%';

-- IS NULL

SELECT *
FROM student
WHERE email IS NULL;