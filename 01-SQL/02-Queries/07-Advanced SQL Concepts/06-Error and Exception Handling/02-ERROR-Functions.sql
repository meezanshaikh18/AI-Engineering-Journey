
USE IBM;
GO

-- 1. ERROR_NUMBER()

BEGIN TRY
    DECLARE @Result INT;
    SET @Result = 100 / 0;
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNumber;
END CATCH;
GO

-- 2. ERROR_MESSAGE()

BEGIN TRY
    DECLARE @Result INT;
    SET @Result = 100 / 0;
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

-- 3. ERROR_SEVERITY()

BEGIN TRY
    DECLARE @Result INT;
    SET @Result = 100 / 0;
END TRY
BEGIN CATCH
    SELECT ERROR_SEVERITY() AS ErrorSeverity;
END CATCH;
GO

-- 4. ERROR_STATE()

BEGIN TRY
    DECLARE @Result INT;
    SET @Result = 100 / 0;
END TRY
BEGIN CATCH
    SELECT ERROR_STATE() AS ErrorState;
END CATCH;
GO

-- 5. ERROR_LINE()

BEGIN TRY
    DECLARE @Result INT;
    SET @Result = 100 / 0;
END TRY
BEGIN CATCH
    SELECT ERROR_LINE() AS ErrorLine;
END CATCH;
GO

-- 6. ERROR_PROCEDURE()

CREATE OR ALTER PROCEDURE dbo.usp_Adv_ErrorFunctionDemo
AS
BEGIN
    BEGIN TRY
        DECLARE @Result INT;
        SET @Result = 100 / 0;
    END TRY
    BEGIN CATCH
        SELECT
            ERROR_NUMBER() AS ErrorNumber,
            ERROR_MESSAGE() AS ErrorMessage,
            ERROR_SEVERITY() AS ErrorSeverity,
            ERROR_STATE() AS ErrorState,
            ERROR_LINE() AS ErrorLine,
            ERROR_PROCEDURE() AS ErrorProcedure;
    END CATCH;
END;
GO

EXEC dbo.usp_Adv_ErrorFunctionDemo;
GO
