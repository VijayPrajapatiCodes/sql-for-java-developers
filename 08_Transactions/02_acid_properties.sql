-- ==========================================
-- ACID Properties Demonstration
-- ==========================================

USE sql_backend;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    holder_name VARCHAR(100),
    balance DECIMAL(10,2) CHECK (balance >= 0)
);

INSERT INTO accounts VALUES
(1,'Vijay',10000),
(2,'Rahul',5000);

-- Start Transaction

START TRANSACTION;

-- Atomicity

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

-- Save changes

COMMIT;

SELECT * FROM accounts;