
USE IBM;
GO

-- 1. Raise a custom error using THROW

BEGIN TRY
    THROW 50001, 'This is a custom error message.', 1;
END TRY
BEGIN CATCH
    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

-- 2. THROW based on a condition

DECLARE @Age INT = 16;

BEGIN TRY
    IF @Age < 18
    BEGIN
        THROW 50002, 'Age must be 18 or above.', 1;
    END;

    PRINT 'Eligible.';
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS Message;
END CATCH;
GO

-- 3. Rethrow the original error

BEGIN TRY
    DECLARE @Result INT;
    SET @Result = 100 / 0;
END TRY
BEGIN CATCH
    PRINT 'Original error caught.';

    SELECT ERROR_MESSAGE() AS OriginalError;

    THROW;
END CATCH;
GO
