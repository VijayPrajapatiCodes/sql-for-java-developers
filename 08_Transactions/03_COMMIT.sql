-- ==========================================
-- COMMIT Example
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

-- Disable Auto Commit

SET autocommit = 0;

-- Start Transaction

START TRANSACTION;

-- Deduct Amount

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

-- Deposit Amount

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

-- Save Changes

COMMIT;

-- Verify Data

SELECT * FROM accounts;

-- Enable Auto Commit Again

SET autocommit = 1;