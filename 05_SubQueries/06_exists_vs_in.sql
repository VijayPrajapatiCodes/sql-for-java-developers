-- ===========================================
-- EXISTS vs IN
-- ===========================================

USE sql_backend;

-- EXISTS

SELECT
e.id,
e.name
FROM employee e
WHERE EXISTS
(
    SELECT 1
    FROM department d
    WHERE d.department_id = e.department_id
);

-- NOT EXISTS

SELECT
e.id,
e.name
FROM employee e
WHERE NOT EXISTS
(
    SELECT 1
    FROM department d
    WHERE d.department_id = e.department_id
);

-- IN

SELECT
id,
name
FROM employee
WHERE department_id IN
(
    SELECT department_id
    FROM department
    WHERE location = 'Delhi'
);

-- EXISTS with condition

SELECT
e.name
FROM employee e
WHERE EXISTS
(
    SELECT 1
    FROM department d
    WHERE d.department_id = e.department_id
      AND d.location = 'Delhi'
);