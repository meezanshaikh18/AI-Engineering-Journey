
USE IBM;
GO

-- 1. Demonstrate SAVE TRANSACTION

BEGIN TRANSACTION;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance + 1000
WHERE AccountID = 1;

-- Create a savepoint

SAVE TRANSACTION SavePoint_A;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance + 2000
WHERE AccountID = 2;

-- Check changes

SELECT * FROM dbo.AdvTransactionAccounts;

-- Roll back only the second update

ROLLBACK TRANSACTION SavePoint_A;

SELECT * FROM dbo.AdvTransactionAccounts;

-- Commit the first update

COMMIT TRANSACTION;
GO

-- 2. Demonstrate nested transaction counters

BEGIN TRANSACTION;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance + 500
WHERE AccountID = 3;

SELECT @@TRANCOUNT AS TransactionCount;

BEGIN TRANSACTION;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance + 500
WHERE AccountID = 4;

SELECT @@TRANCOUNT AS TransactionCount;

-- Inner COMMIT only decreases the transaction count

COMMIT TRANSACTION;

SELECT @@TRANCOUNT AS TransactionCount;

-- Outer COMMIT completes the transaction

COMMIT TRANSACTION;

SELECT @@TRANCOUNT AS TransactionCount;
GO

-- Verify final data

SELECT * FROM dbo.AdvTransactionAccounts;
GO
