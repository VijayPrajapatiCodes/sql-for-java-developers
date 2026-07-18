-- ==========================================
-- Updateable Views
-- ==========================================

USE sql_backend;

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

INSERT INTO employee VALUES
(1,'Vijay','IT',60000),
(2,'Rahul','HR',45000);

-- Updateable View

CREATE VIEW employee_view AS
SELECT
    id,
    name,
    salary
FROM employee;

-- UPDATE

UPDATE employee_view
SET salary = 70000
WHERE id = 1;

-- INSERT

INSERT INTO employee_view
(id,name,salary)
VALUES
(3,'Aman',50000);

-- DELETE

DELETE FROM employee_view
WHERE id = 3;

-- Read-Only View

CREATE VIEW department_report AS
SELECT
    department,
    AVG(salary) AS avg_salary
FROM employee
GROUP BY department;

-- This will fail

UPDATE department_report
SET avg_salary = 60000;

-- WITH CHECK OPTION

CREATE OR REPLACE VIEW it_employees AS
SELECT *
FROM employee
WHERE department = 'IT'
WITH CHECK OPTION;

-- This will fail because the row would leave the view

UPDATE it_employees
SET department = 'HR'
WHERE id = 1;