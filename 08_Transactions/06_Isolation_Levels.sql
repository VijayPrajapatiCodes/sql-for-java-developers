-- ==========================================
-- Isolation Level Examples
-- ==========================================

USE sql_backend;

-- Check current isolation level
SELECT @@transaction_isolation;

-- Set isolation level for next transaction
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT * FROM accounts WHERE id = 1;

COMMIT;

-- Change session isolation level
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Verify again
SELECT @@transaction_isolation;