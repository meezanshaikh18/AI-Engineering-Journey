
USE IBM;
GO

-- 1. Raise a custom message

BEGIN TRY
    RAISERROR('This is a custom error message.', 16, 1);
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

-- 2. RAISERROR with formatting

DECLARE @EmployeeName VARCHAR(100) = 'Amit';

RAISERROR(
    'Employee name: %s',
    10,
    1,
    @EmployeeName
);
GO

-- 3. RAISERROR with a salary condition

DECLARE @Salary DECIMAL(10,2) = 20000;

BEGIN TRY
    IF @Salary < 30000
    BEGIN
        RAISERROR('Salary is below the minimum limit.', 16, 1);
    END;

    PRINT 'Salary is acceptable.';
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS ErrorMessage;
END CATCH;
GO

-- 4. RAISERROR with NOWAIT

RAISERROR('Processing SQL operation...', 10, 1) WITH NOWAIT;
GO

PRINT 'Operation completed.';
GO
