-- ==========================================
-- View vs Table Demonstration
-- ==========================================

USE sql_backend;

-- Base Table

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

INSERT INTO employee VALUES
(1,'Vijay','IT',60000),
(2,'Rahul','HR',45000);

-- View

CREATE VIEW employee_basic AS
SELECT
    id,
    name,
    department
FROM employee;

SELECT * FROM employee;
SELECT * FROM employee_basic;

-- Summary Table (Materialized View Concept)

CREATE TABLE department_report AS
SELECT
    department,
    AVG(salary) AS avg_salary
FROM employee
GROUP BY department;

SELECT * FROM department_report;

-- Update Base Table

UPDATE employee
SET salary = 70000
WHERE id = 1;

-- View shows latest data automatically

SELECT * FROM employee_basic;

-- Summary Table still has old data until refreshed

SELECT * FROM department_report;