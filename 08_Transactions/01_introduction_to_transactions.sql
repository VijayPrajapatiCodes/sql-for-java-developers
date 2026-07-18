-- ==========================================
-- Introduction to Transactions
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

-- Check Initial Data

SELECT * FROM accounts;

-- Start Transaction

START TRANSACTION;

-- Deduct from Vijay

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

-- Add to Rahul

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

-- Save Changes

COMMIT;

-- Verify Final Data

SELECT * FROM accounts;