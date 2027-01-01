
USE IBM;
GO

-- Verify transaction practice table exists

IF OBJECT_ID('dbo.AdvTransactionAccounts', 'U') IS NULL
BEGIN
    THROW 50010, 'Run the Transactions sample-data script first.', 1;
END;
GO

-- 1. Display accounts before transaction

SELECT *
FROM dbo.AdvTransactionAccounts;
GO

-- 2. Transaction with TRY...CATCH

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.AdvTransactionAccounts
    SET Balance = Balance - 1000
    WHERE AccountID = 1;

    UPDATE dbo.AdvTransactionAccounts
    SET Balance = Balance + 1000
    WHERE AccountID = 2;

    COMMIT TRANSACTION;

    PRINT 'Transaction committed successfully.';

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

    PRINT 'Transaction rolled back.';

END CATCH;
GO

-- 3. Verify account balances

SELECT *
FROM dbo.AdvTransactionAccounts;
GO

-- 4. Demonstrate rollback after an error

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.AdvTransactionAccounts
    SET Balance = Balance - 500
    WHERE AccountID = 1;

    -- Intentional divide-by-zero error

    DECLARE @Result INT;
    SET @Result = 100 / 0;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        XACT_STATE() AS TransactionState;

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'Transaction rolled back due to an error.';

END CATCH;
GO

-- 5. Verify rollback

SELECT *
FROM dbo.AdvTransactionAccounts;
GO

SELECT @@TRANCOUNT AS ActiveTransactionCount;
GO
