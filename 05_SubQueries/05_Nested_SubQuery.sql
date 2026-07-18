-- ===========================================
-- Nested SubQuery
-- ===========================================

USE sql_backend;

-- Employees in Delhi departments earning above average salary

SELECT *
FROM employee
WHERE department_id IN
(
    SELECT department_id
    FROM department
    WHERE location = 'Delhi'
)
AND salary >
(
    SELECT AVG(salary)
    FROM employee
);

-- Highest paid employee in HR department

SELECT *
FROM employee
WHERE salary =
(
    SELECT MAX(salary)
    FROM employee
    WHERE department_id =
    (
        SELECT department_id
        FROM department
        WHERE department_name = 'HR'
    )
);

-- Most expensive Electronics product

SELECT *
FROM products
WHERE price =
(
    SELECT MAX(price)
    FROM products
    WHERE category_id =
    (
        SELECT category_id
        FROM category
        WHERE category_name = 'Electronics'
    )
);0