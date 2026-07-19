-- ==========================================
-- View Security Examples
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2),
    password VARCHAR(100)
);

INSERT INTO employee VALUES
(1,'Vijay','IT',60000,'abc123'),
(2,'Rahul','HR',50000,'xyz456');


-- Public View (Hide Sensitive Data)

CREATE VIEW employee_public AS
SELECT
    id,
    name,
    department
FROM employee;

SELECT * FROM employee_public;

-- HR Only View

CREATE VIEW hr_employees AS
SELECT
    id,
    name,
    department,
    salary
FROM employee
WHERE department = 'HR';

SELECT * FROM hr_employees;

-- View with SQL SECURITY DEFINER

CREATE
SQL SECURITY DEFINER
VIEW employee_safe AS
SELECT
    id,
    name,
    department
FROM employee;

SHOW CREATE VIEW employee_safe;