-- ===========================================
-- MULTI TABLE JOIN
-- ===========================================

USE sql_backend;

SELECT
e.name,
d.department_name,
p.project_name,
s.salary
FROM employee e
INNER JOIN department d
ON e.department_id = d.department_id
INNER JOIN project p
ON e.project_id = p.project_id
INNER JOIN salary s
ON e.id = s.employee_id;

-- Amazon Order Report

SELECT
o.order_id,
c.customer_name,
p.product_name,
pay.payment_status
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products p
ON o.product_id = p.product_id
JOIN payments pay
ON o.payment_id = pay.payment_id;