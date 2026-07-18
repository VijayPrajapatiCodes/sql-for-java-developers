-- ==========================================
-- Introduction to Views
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

INSERT INTO employee
VALUES
(1,'Vijay','IT',60000),
(2,'Rahul','HR',45000),
(3,'Neha','IT',70000);

-- Create View

CREATE VIEW employee_basic AS
SELECT
    id,
    name,
    department
FROM employee;

-- Query View

SELECT *
FROM employee_basic;

-- View reflects latest data

INSERT INTO employee
VALUES
(4,'Aman','Finance',55000);

SELECT *
FROM employee_basic;

-- Remove View

DROP VIEW employee_basic;