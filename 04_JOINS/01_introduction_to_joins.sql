-- ===========================================
-- Introduction to SQL JOINS
-- ===========================================

USE sql_backend;

-- Employee Table

CREATE TABLE department(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT
);

INSERT INTO department VALUES
(101,'IT'),
(102,'HR'),
(103,'Finance');

INSERT INTO employee VALUES
(1,'Vijay',101),
(2,'Rahul',102),
(3,'Aman',101),
(4,'Neha',103);

-- First JOIN

SELECT
e.name,
d.department_name
FROM employee e
JOIN department d
ON e.department_id = d.department_id;