-- ===========================================
-- INNER JOIN
-- ===========================================

USE sql_backend;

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
(4,'Neha',105);

-- Employee + Department

SELECT
e.name,
d.department_name
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id;

-- Employee Count by Department

SELECT
d.department_name,
COUNT(*) AS total_employees
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id
GROUP BY d.department_name;

-- Average Salary by Department
-- (Assuming salary column exists)

SELECT
d.department_name,
AVG(e.salary) AS average_salary
FROM employee e
INNER JOIN department d
ON e.department_id=d.department_id
GROUP BY d.department_name;