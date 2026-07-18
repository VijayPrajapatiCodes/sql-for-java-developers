-- ===========================================
-- Numeric Functions
-- ===========================================

USE sql_backend;

-- Round

SELECT ROUND(123.5678);

SELECT ROUND(123.5678,2);

-- Ceiling

SELECT CEIL(45.2);

-- Floor

SELECT FLOOR(45.9);

-- Absolute

SELECT ABS(-500);

-- Modulus

SELECT MOD(25,4);

-- Power

SELECT POWER(5,3);

-- Square Root

SELECT SQRT(81);

-- Random Number

SELECT RAND();

-- Random Integer (1-100)

SELECT FLOOR(RAND()*100)+1;

-- Round Average Salary

SELECT ROUND(AVG(salary),2)
FROM employee;