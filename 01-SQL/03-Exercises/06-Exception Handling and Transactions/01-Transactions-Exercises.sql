
USE IBM;
GO

-- ============================================
-- Q1. Increase AccountID 101 balance by 2000
--     and roll back the transaction.
-- ============================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 2000
WHERE AccountID = 101;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID = 101;

ROLLBACK TRANSACTION;
GO


-- ============================================
-- Q2. Decrease AccountID 102 balance by 1000
--     and commit the transaction.
-- ============================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = Balance - 1000
WHERE AccountID = 102
  AND Balance >= 1000;

IF @@ROWCOUNT = 0
BEGIN
    ROLLBACK TRANSACTION;
    THROW 51001, 'Account not found or insufficient balance.', 1;
END;

COMMIT TRANSACTION;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID = 102;
GO


-- ============================================
-- Q3. Update two accounts and roll back
--     both changes.
-- ============================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 1000
WHERE AccountID = 101;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 2000
WHERE AccountID = 102;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102);

ROLLBACK TRANSACTION;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102);
GO


-- ============================================
-- Q4. Demonstrate SAVE TRANSACTION.
--     Keep the first update and undo the second.
-- ============================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 1000
WHERE AccountID = 103;

SAVE TRANSACTION FirstUpdate;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 2000
WHERE AccountID = 104;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID IN (103, 104);

ROLLBACK TRANSACTION FirstUpdate;

COMMIT TRANSACTION;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID IN (103, 104);
GO


-- ============================================
-- Q5. Demonstrate a transfer of 5000.
--     Roll back to preserve sample data.
-- ============================================

BEGIN TRANSACTION;

DECLARE @TransferAmount DECIMAL(12,2) = 5000;

UPDATE dbo.TransactionAccounts
SET Balance = Balance - @TransferAmount
WHERE AccountID = 101
  AND Balance >= @TransferAmount;

IF @@ROWCOUNT <> 1
BEGIN
    ROLLBACK TRANSACTION;
    THROW 51002, 'Sender account not found or insufficient balance.', 1;
END;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + @TransferAmount
WHERE AccountID = 102;

IF @@ROWCOUNT <> 1
BEGIN
    ROLLBACK TRANSACTION;
    THROW 51003, 'Receiver account not found.', 1;
END;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102);

ROLLBACK TRANSACTION;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102);
GO


-- ============================================
-- Q6. Display the total balance.
-- ============================================

SELECT SUM(Balance) AS TotalBalance
FROM dbo.TransactionAccounts;
GO


-- ============================================
-- Q7. Check transaction state using XACT_STATE().
-- ============================================

BEGIN TRANSACTION;

SELECT XACT_STATE() AS TransactionState;

ROLLBACK TRANSACTION;

SELECT XACT_STATE() AS TransactionStateAfterRollback;
GO


-- ============================================
-- Q8. Demonstrate COMMIT and ROLLBACK.
--     First transaction is rolled back.
--     Second transaction is committed.
-- ============================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 500
WHERE AccountID = 105;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID = 105;

ROLLBACK TRANSACTION;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID = 105;


BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = Balance + 500
WHERE AccountID = 105;

COMMIT TRANSACTION;

SELECT * FROM dbo.TransactionAccounts
WHERE AccountID = 105;
GO
