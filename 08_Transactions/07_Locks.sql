-- ==========================================
-- Database Locks Example
-- ==========================================

USE sql_backend;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    holder_name VARCHAR(100),
    balance DECIMAL(10,2)
);

INSERT INTO accounts VALUES
(1,'Vijay',10000),
(2,'Rahul',5000);

-- Transaction 1

START TRANSACTION;

-- Acquire an exclusive row lock
SELECT *
FROM accounts
WHERE id = 1
FOR UPDATE;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

COMMIT;

-- Shared Lock (MySQL 8+)
START TRANSACTION;

SELECT *
FROM accounts
WHERE id = 2
FOR SHARE;

COMMIT;

-- Table Lock Example

LOCK TABLES accounts WRITE;

-- Perform operations

UNLOCK TABLES;