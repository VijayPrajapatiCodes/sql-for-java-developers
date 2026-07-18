-- ===========================================
-- Date Functions
-- ===========================================

USE sql_backend;

-- Current Date

SELECT CURDATE();

-- Current Time

SELECT CURTIME();

-- Current Date & Time

SELECT NOW();

-- Extract Year

SELECT YEAR(order_date)
FROM orders;

-- Extract Month

SELECT MONTH(order_date)
FROM orders;

-- Extract Day

SELECT DAY(order_date)
FROM orders;

-- Date Difference

SELECT DATEDIFF(CURDATE(),'2026-07-10');

-- Add 10 Days

SELECT DATE_ADD(CURDATE(), INTERVAL 10 DAY);

-- Subtract 30 Days

SELECT DATE_SUB(CURDATE(), INTERVAL 30 DAY);