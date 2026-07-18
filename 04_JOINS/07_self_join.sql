-- ===========================================
-- SELF JOIN
-- ===========================================

USE sql_backend;

CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO employee VALUES
(1,'Amit',NULL),
(2,'Vijay',1),
(3,'Rahul',1),
(4,'Neha',2),
(5,'Rohit',2);

-- Employee → Manager

SELECT
e.name AS employee_name,
m.name AS manager_name
FROM employee e
LEFT JOIN employee m
ON e.manager_id = m.id;

-- Employees without Manager (CEO)

SELECT
e.name
FROM employee e
LEFT JOIN employee m
ON e.manager_id = m.id
WHERE m.id IS NULL;