-- ===========================================
-- Multiple Row SubQuery
-- ===========================================

USE sql_backend;

-- Departments located in Delhi

SELECT department_id
FROM department
WHERE location = 'Delhi';

-- Employees working in Delhi departments

SELECT
id,
name,
department_id
FROM employee
WHERE department_id IN
(
    SELECT department_id
    FROM department
    WHERE location = 'Delhi'
);

-- Employees NOT working in Delhi departments

SELECT
id,
name,
department_id
FROM employee
WHERE department_id NOT IN
(
    SELECT department_id
    FROM department
    WHERE location = 'Delhi'
);

-- Products belonging to Electronics categories

SELECT *
FROM products
WHERE category_id IN
(
    SELECT category_id
    FROM category
    WHERE parent = 'Electronics'
);