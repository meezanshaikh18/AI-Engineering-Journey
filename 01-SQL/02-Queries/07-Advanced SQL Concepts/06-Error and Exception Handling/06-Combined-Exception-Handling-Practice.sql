
USE IBM;
GO

-- 1. Validate employee ID

DECLARE @EmployeeID INT = 3;

BEGIN TRY

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.AdvEmployees
        WHERE EmployeeID = @EmployeeID
    )
    BEGIN
        THROW 50011, 'Employee does not exist.', 1;
    END;

    SELECT *
    FROM dbo.AdvEmployees
    WHERE EmployeeID = @EmployeeID;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO

-- 2. Validate salary

DECLARE @NewSalary DECIMAL(10,2) = 25000;

BEGIN TRY

    IF @NewSalary <= 0
    BEGIN
        THROW 50012, 'Salary must be greater than zero.', 1;
    END;

    PRINT 'Salary validation successful.';

END TRY
BEGIN CATCH

    SELECT ERROR_MESSAGE() AS ValidationError;

END CATCH;
GO

-- 3. Handle missing employee

DECLARE @SearchEmployeeID INT = 999;

BEGIN TRY

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.AdvEmployees
        WHERE EmployeeID = @SearchEmployeeID
    )
    BEGIN
        THROW 50013, 'Requested employee was not found.', 1;
    END;

    SELECT *
    FROM dbo.AdvEmployees
    WHERE EmployeeID = @SearchEmployeeID;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
GO

-- 4. Create a procedure with error handling

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeeSafe
    @EmployeeID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        IF NOT EXISTS
        (
            SELECT 1
            FROM dbo.AdvEmployees
            WHERE EmployeeID = @EmployeeID
        )
        BEGIN
            THROW 50014, 'Employee ID not found.', 1;
        END;

        SELECT *
        FROM dbo.AdvEmployees
        WHERE EmployeeID = @EmployeeID;

    END TRY
    BEGIN CATCH

        SELECT
            ERROR_NUMBER() AS ErrorNumber,
            ERROR_MESSAGE() AS ErrorMessage,
            ERROR_LINE() AS ErrorLine,
            ERROR_PROCEDURE() AS ErrorProcedure;

    END CATCH;
END;
GO

-- Execute with an existing employee

EXEC dbo.usp_Adv_GetEmployeeSafe
    @EmployeeID = 3;
GO

-- Execute with a non-existing employee

EXEC dbo.usp_Adv_GetEmployeeSafe
    @EmployeeID = 999;
GO
