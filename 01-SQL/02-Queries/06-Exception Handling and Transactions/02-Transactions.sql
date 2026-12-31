
/*
=========================================================
SQL PRACTICAL: TRANSACTIONS
=========================================================

Database: IBM
Table: dbo.TransactionAccounts

Topics:
01. BEGIN TRANSACTION
02. COMMIT TRANSACTION
03. ROLLBACK TRANSACTION
04. SAVE TRANSACTION
05. Account Transfer
06. Verify Transaction Results

=========================================================
*/

USE IBM;
GO

-- STEP 1: VIEW INITIAL ACCOUNT DATA

SELECT *
FROM dbo.TransactionAccounts
ORDER BY AccountID;
GO


-- =======================================================
-- QUERY 01: BEGIN TRANSACTION
-- Temporarily update an account balance.
-- =======================================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = 26000
WHERE AccountID = 101;

-- View the temporary change

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID = 101;

-- Undo the change so the original balance is preserved

ROLLBACK TRANSACTION;
GO


-- =======================================================
-- QUERY 02: COMMIT TRANSACTION
-- Set Account 101 balance to 26000 and save the change.
-- This operation is repeatable.
-- =======================================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = 26000
WHERE AccountID = 101;

COMMIT TRANSACTION;
GO

-- Verify committed balance

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID = 101;
GO


-- =======================================================
-- QUERY 03: ROLLBACK TRANSACTION
-- Change Account 102 balance temporarily and undo it.
-- =======================================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = 35000
WHERE AccountID = 102;

-- View the temporary balance

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID = 102;

ROLLBACK TRANSACTION;
GO

-- Verify original balance is preserved

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID = 102;
GO


-- =======================================================
-- QUERY 04: SAVE TRANSACTION
-- Create a savepoint and roll back only the later change.
-- =======================================================

BEGIN TRANSACTION;

-- First update

UPDATE dbo.TransactionAccounts
SET Balance = 26000
WHERE AccountID = 101;

-- Create savepoint

SAVE TRANSACTION FirstUpdate;

-- Second update

UPDATE dbo.TransactionAccounts
SET Balance = 32000
WHERE AccountID = 102;

-- Undo only the second update

ROLLBACK TRANSACTION FirstUpdate;

-- Save the first update

COMMIT TRANSACTION;
GO

-- Verify both account balances

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102)
ORDER BY AccountID;
GO


-- =======================================================
-- QUERY 05: ACCOUNT TRANSFER
-- Transfer 5000 from Account 101 to Account 102.
-- The final balances are set to fixed values so that
-- rerunning the script does not repeatedly transfer money.
-- =======================================================

BEGIN TRANSACTION;

UPDATE dbo.TransactionAccounts
SET Balance = 21000
WHERE AccountID = 101;

UPDATE dbo.TransactionAccounts
SET Balance = 35000
WHERE AccountID = 102;

COMMIT TRANSACTION;
GO

-- Verify account transfer results

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102)
ORDER BY AccountID;
GO


-- =======================================================
-- QUERY 06: VERIFY TOTAL BALANCE
-- =======================================================

SELECT
    COUNT(*) AS TotalAccounts,
    SUM(Balance) AS TotalBalance
FROM dbo.TransactionAccounts;
GO


/*
=========================================================
END OF TRANSACTIONS PRACTICAL
=========================================================
*/
