
USE IBM;
GO

-- 1. Display accounts before transaction

SELECT * FROM dbo.AdvTransactionAccounts;
GO

-- 2. Begin a transaction and update balance

BEGIN TRANSACTION;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance - 5000
WHERE AccountID = 1;

UPDATE dbo.AdvTransactionAccounts
SET Balance = Balance + 5000
WHERE AccountID = 2;

-- 3. Check changes before committing

SELECT * FROM dbo.AdvTransactionAccounts;

-- 4. Commit transaction

COMMIT TRANSACTION;
GO

-- 5. Verify committed changes

SELECT * FROM dbo.AdvTransactionAccounts;
GO

-- 6. Check total balance

SELECT SUM(Balance) AS TotalBalance
FROM dbo.AdvTransactionAccounts;
GO
