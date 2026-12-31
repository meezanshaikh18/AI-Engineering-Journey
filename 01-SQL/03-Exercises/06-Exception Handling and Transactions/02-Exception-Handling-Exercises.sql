
USE IBM;
GO

-- ============================================
-- Q1. Handle a division-by-zero error.
-- ============================================

BEGIN TRY
    DECLARE @Result DECIMAL(10,2);

    SET @Result = 100 / 0;

    SELECT @Result AS Result;
END TRY
BEGIN CATCH
    PRINT 'An error occurred.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO


-- ============================================
-- Q2. Display the error message.
-- ============================================

BEGIN TRY
    DECLARE @Number INT;

    SET @Number = 10 / 0;

    SELECT @Number AS Result;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO


-- ============================================
-- Q3. Display the error number.
-- ============================================

BEGIN TRY
    DECLARE @Number2 INT;

    SET @Number2 = 10 / 0;

    SELECT @Number2 AS Result;
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNumber;
END CATCH;
GO


-- ============================================
-- Q4. Display the error line.
-- ============================================

BEGIN TRY
    DECLARE @Number3 INT;

    SET @Number3 = 10 / 0;

    SELECT @Number3 AS Result;
END TRY
BEGIN CATCH
    SELECT ERROR_LINE() AS ErrorLine;
END CATCH;
GO


-- ============================================
-- Q5. Generate a custom error if account
--     does not exist.
-- ============================================

BEGIN TRY

    DECLARE @AccountID INT = 999;

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.TransactionAccounts
        WHERE AccountID = @AccountID
    )
    BEGIN
        THROW 51010, 'The requested account does not exist.', 1;
    END;

    SELECT *
    FROM dbo.TransactionAccounts
    WHERE AccountID = @AccountID;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- ============================================
-- Q6. Handle insufficient balance during
--     a withdrawal.
-- ============================================

BEGIN TRY

    DECLARE @WithdrawAccountID INT = 105;
    DECLARE @WithdrawAmount DECIMAL(12,2) = 20000;

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.TransactionAccounts
        WHERE AccountID = @WithdrawAccountID
    )
    BEGIN
        THROW 51011, 'Account does not exist.', 1;
    END;

    IF
    (
        SELECT Balance
        FROM dbo.TransactionAccounts
        WHERE AccountID = @WithdrawAccountID
    ) < @WithdrawAmount
    BEGIN
        THROW 51012, 'Insufficient account balance.', 1;
    END;

    UPDATE dbo.TransactionAccounts
    SET Balance = Balance - @WithdrawAmount
    WHERE AccountID = @WithdrawAccountID;

    SELECT *
    FROM dbo.TransactionAccounts
    WHERE AccountID = @WithdrawAccountID;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO


-- ============================================
-- Q7. Display error message, number,
--     severity and state.
-- ============================================

BEGIN TRY

    DECLARE @TestNumber INT;

    SET @TestNumber = 10 / 0;

    SELECT @TestNumber AS Result;

END TRY
BEGIN CATCH

    SELECT
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_SEVERITY() AS ErrorSeverity,
        ERROR_STATE() AS ErrorState;

END CATCH;
GO


-- ============================================
-- Q8. Rethrow an error using THROW.
-- ============================================

BEGIN TRY

    DECLARE @TestValue INT;

    SET @TestValue = 10 / 0;

    SELECT @TestValue AS Result;

END TRY
BEGIN CATCH

    PRINT 'Error caught. Rethrowing the original error.';

    THROW;

END CATCH;
GO
