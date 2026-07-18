-- ===========================================
-- RIGHT JOIN
-- ===========================================

USE sql_backend;

-- Department with Employees

SELECT
d.department_name,
e.name
FROM employee e
RIGHT JOIN department d
ON e.department_id = d.department_id;

-- Departments without Employees

SELECT
d.department_name
FROM employee e
RIGHT JOIN department d
ON e.department_id = d.department_id
WHERE e.id IS NULL;

-- Replace NULL

SELECT
d.department_name,
IFNULL(e.name,'No Employee') AS employee_name
FROM employee e
RIGHT JOIN department d
ON e.department_id = d.department_id;