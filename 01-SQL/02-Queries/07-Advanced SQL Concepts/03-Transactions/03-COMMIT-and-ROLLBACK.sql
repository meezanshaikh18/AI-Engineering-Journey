
USE IBM;
GO

-- 1. Display original data

SELECT * FROM dbo.AdvTransactionAccounts;
GO

-- 2. Demonstrate COMMIT

BEGIN TRANSACTION;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance + 2000
WHERE AccountID = 3;

SELECT * FROM dbo.AdvTransactionAccounts;

COMMIT TRANSACTION;
GO

-- Verify committed update

SELECT * FROM dbo.AdvTransactionAccounts;
GO

-- 3. Demonstrate ROLLBACK

BEGIN TRANSACTION;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance - 3000
WHERE AccountID = 4;

-- This change is visible inside the transaction

SELECT * FROM dbo.AdvTransactionAccounts;

ROLLBACK TRANSACTION;
GO

-- Verify rollback restored the previous balance

SELECT * FROM dbo.AdvTransactionAccounts;
GO
