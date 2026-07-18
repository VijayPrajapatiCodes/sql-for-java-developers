-- ==========================================
-- Deadlock Demonstration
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

-- ==========================
-- Session 1
-- ==========================

START TRANSACTION;

UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;

-- (Pause here before updating id=2)

UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;

COMMIT;

-- ==========================
-- Session 2 (Run simultaneously)
-- ==========================

START TRANSACTION;

UPDATE accounts
SET balance = balance - 500
WHERE id = 2;

-- (Pause here before updating id=1)

UPDATE accounts
SET balance = balance + 500
WHERE id = 1;

COMMIT;

-- Check latest deadlock information
SHOW ENGINE INNODB STATUS;