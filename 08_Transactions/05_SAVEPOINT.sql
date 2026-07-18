-- ==========================================
-- SAVEPOINT Example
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

-- Withdraw

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

SAVEPOINT after_withdraw;

-- Deposit

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

-- Something goes wrong

ROLLBACK TO SAVEPOINT after_withdraw;

-- Continue transaction

UPDATE accounts
SET balance = balance + 500
WHERE id = 2;

COMMIT;

SET autocommit = 1;

SELECT * FROM accounts;