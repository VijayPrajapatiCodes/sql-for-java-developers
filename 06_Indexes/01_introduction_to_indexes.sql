-- ==========================================
-- Introduction to Indexes
-- ==========================================

USE sql_backend;

-- Create Employee Table

CREATE TABLE employee (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2)
);

-- Query Without Index

SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';

-- Create Index

CREATE INDEX idx_employee_email
ON employee(email);

-- Same Query (Now Index Can Be Used)

SELECT *
FROM employee
WHERE email = 'rahul@gmail.com';

-- View Indexes

SHOW INDEX FROM employee;

-- Drop Index

DROP INDEX idx_employee_email
ON employee;