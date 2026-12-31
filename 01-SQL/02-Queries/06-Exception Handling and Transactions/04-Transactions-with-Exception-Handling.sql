
/*
=========================================================
SQL PRACTICAL: TRANSACTIONS WITH EXCEPTION HANDLING
=========================================================

Database: IBM
Table: dbo.TransactionAccounts

Topics:
01. Successful Transaction with TRY...CATCH
02. Transaction with ROLLBACK
03. Handling Insufficient Balance
04. XACT_STATE()
05. Transaction with THROW
06. Complete Account Transfer Example

=========================================================
*/

USE IBM;
GO


-- =======================================================
-- QUERY 01: SUCCESSFUL TRANSACTION WITH TRY...CATCH
-- Update account balances and commit the transaction.
-- =======================================================

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.TransactionAccounts
    SET Balance = 27000
    WHERE AccountID = 101;

    UPDATE dbo.TransactionAccounts
    SET Balance = 34000
    WHERE AccountID = 102;

    COMMIT TRANSACTION;

    PRINT 'Transaction completed successfully.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO

-- Verify balances

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID IN (101, 102)
ORDER BY AccountID;
GO


-- =======================================================
-- QUERY 02: TRANSACTION WITH ROLLBACK
-- Demonstrate how an error causes changes to be undone.
-- =======================================================

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.TransactionAccounts
    SET Balance = 40000
    WHERE AccountID = 103;

    -- Generate an error intentionally

    THROW 50002, 'Transaction failed. Rolling back changes.', 1;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO

-- Verify original balance is preserved

SELECT *
FROM dbo.TransactionAccounts
WHERE AccountID = 103;
GO


-- =======================================================
-- QUERY 03: HANDLE INSUFFICIENT BALANCE
-- Prevent withdrawal when balance is insufficient.
-- =======================================================

BEGIN TRY

    DECLARE @AccountID INT = 105;
    DECLARE @WithdrawalAmount DECIMAL(12,2) = 20000;
    DECLARE @CurrentBalance DECIMAL(12,2);

    BEGIN TRANSACTION;

    SELECT @CurrentBalance = Balance
    FROM dbo.TransactionAccounts
    WHERE AccountID = @AccountID;

    IF @CurrentBalance IS NULL
    BEGIN
        THROW 50003, 'Account does not exist.', 1;
    END;

    IF @CurrentBalance < @WithdrawalAmount
    BEGIN
        THROW 50004, 'Insufficient account balance.', 1;
    END;

    UPDATE dbo.TransactionAccounts
    SET Balance = Balance - @WithdrawalAmount
    WHERE AccountID = @AccountID;

    COMMIT TRANSACTION;

    PRINT 'Withdrawal completed successfully.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- =======================================================
-- QUERY 04: XACT_STATE()
-- Check the state of a transaction after an error.
-- =======================================================

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.TransactionAccounts
    SET Balance = 50000
    WHERE AccountID = 104;

    -- Generate an error

    THROW 50005, 'Testing transaction state.', 1;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    SELECT
        XACT_STATE() AS TransactionState,
        ERROR_MESSAGE() AS ErrorMessage;

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

END CATCH;
GO


-- =======================================================
-- QUERY 05: TRANSACTION WITH THROW
-- Check account existence and raise a custom error
-- when the account cannot be found.
-- =======================================================

BEGIN TRY

    BEGIN TRANSACTION;

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.TransactionAccounts
        WHERE AccountID = 999
    )
    BEGIN
        THROW 50006, 'The specified account was not found.', 1;
    END;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- =======================================================
-- QUERY 06: COMPLETE ACCOUNT TRANSFER EXAMPLE
-- Transfer 5000 from Account 101 to Account 102.
-- This example rolls back after showing the result,
-- preserving the original balances.
-- =======================================================

BEGIN TRY

    DECLARE @FromAccount INT = 101;
    DECLARE @ToAccount INT = 102;
    DECLARE @TransferAmount DECIMAL(12,2) = 5000;
    DECLARE @SenderBalance DECIMAL(12,2);

    BEGIN TRANSACTION;

    -- Check sender account

    SELECT @SenderBalance = Balance
    FROM dbo.TransactionAccounts
    WHERE AccountID = @FromAccount;

    IF @SenderBalance IS NULL
    BEGIN
        THROW 50007, 'Sender account does not exist.', 1;
    END;

    -- Check receiver account

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.TransactionAccounts
        WHERE AccountID = @ToAccount
    )
    BEGIN
        THROW 50008, 'Receiver account does not exist.', 1;
    END;

    -- Check transfer amount

    IF @TransferAmount <= 0
    BEGIN
        THROW 50009, 'Transfer amount must be greater than zero.', 1;
    END;

    -- Check available balance

    IF @SenderBalance < @TransferAmount
    BEGIN
        THROW 50010, 'Insufficient balance for transfer.', 1;
    END;

    -- Deduct amount from sender

    UPDATE dbo.TransactionAccounts
    SET Balance = Balance - @TransferAmount
    WHERE AccountID = @FromAccount;

    -- Add amount to receiver

    UPDATE dbo.TransactionAccounts
    SET Balance = Balance + @TransferAmount
    WHERE AccountID = @ToAccount;

    PRINT 'Transfer successful inside the transaction.';

    -- Display temporary transaction results

    SELECT *
    FROM dbo.TransactionAccounts
    WHERE AccountID IN (@FromAccount, @ToAccount)
    ORDER BY AccountID;

    -- Roll back to preserve the original sample data
    ROLLBACK TRANSACTION;

    PRINT 'Demonstration rolled back. Original balances preserved.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- =======================================================
-- FINAL VERIFICATION
-- =======================================================

SELECT *
FROM dbo.TransactionAccounts
ORDER BY AccountID;
GO

SELECT
    COUNT(*) AS TotalAccounts,
    SUM(Balance) AS TotalBalance
FROM dbo.TransactionAccounts;
GO


/*
=========================================================
END OF TRANSACTIONS WITH EXCEPTION HANDLING
=========================================================
*/
