
USE IBM;
GO

-- 1. Basic TRY...CATCH

BEGIN TRY
    PRINT 'TRY block started.';

    DECLARE @Result INT;
    SET @Result = 100 / 0;

    PRINT 'This statement will not execute.';
END TRY
BEGIN CATCH
    PRINT 'An error occurred.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- 2. TRY...CATCH with successful execution

BEGIN TRY
    DECLARE @Number1 INT = 100;
    DECLARE @Number2 INT = 10;
    DECLARE @Result2 INT;

    SET @Result2 = @Number1 / @Number2;

    SELECT @Result2 AS DivisionResult;
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;
GO

-- 3. TRY...CATCH with table data

BEGIN TRY
    SELECT *
    FROM dbo.AdvEmployees;

    PRINT 'Employee records retrieved successfully.';
END TRY
BEGIN CATCH
    PRINT 'Unable to retrieve employee records.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO
