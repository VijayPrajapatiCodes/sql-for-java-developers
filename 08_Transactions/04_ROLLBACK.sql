-- ==========================================
-- ROLLBACK Example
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

SET autocommit = 0;

START TRANSACTION;

-- Deduct Money

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

-- Deposit Money

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

-- Cancel Transaction

ROLLBACK;

-- Verify Original Data

SELECT * FROM accounts;

SET autocommit = 1;