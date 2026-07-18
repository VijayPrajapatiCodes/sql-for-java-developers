-- ==========================================
-- Materialized View Simulation (MySQL)
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

INSERT INTO employee VALUES
(1,'IT',60000),
(2,'IT',70000),
(3,'HR',45000),
(4,'Sales',55000);

-- Create Summary Table

CREATE TABLE department_report AS
SELECT
    department,
    AVG(salary) AS avg_salary
FROM employee
GROUP BY department;

-- Read Report

SELECT *
FROM department_report;

-- Refresh Report

TRUNCATE TABLE department_report;

INSERT INTO department_report
SELECT
    department,
    AVG(salary)
FROM employee
GROUP BY department;