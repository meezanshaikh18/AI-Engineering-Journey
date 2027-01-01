
USE IBM;
GO

-- 1. Display accounts before testing

SELECT * FROM dbo.AdvTransactionAccounts;
GO

-- 2. Handle an error using TRY...CATCH

BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE dbo.AdvTransactionAccounts
    SET Balance = Balance - 1000
    WHERE AccountID = 1;

    -- Intentional error: division by zero

    DECLARE @Result INT;
    SET @Result = 100 / 0;

    UPDATE dbo.AdvTransactionAccounts
    SET Balance = Balance + 1000
    WHERE AccountID = 2;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        XACT_STATE() AS TransactionState;

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT 'Transaction rolled back because an error occurred.';

END CATCH;
GO

-- 3. Verify that balances were restored

SELECT * FROM dbo.AdvTransactionAccounts;
GO

-- 4. Check whether a transaction remains active

SELECT @@TRANCOUNT AS ActiveTransactionCount;
GO
