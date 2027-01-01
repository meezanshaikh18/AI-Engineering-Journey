
USE IBM;
GO

-- 1. Procedure with one input parameter

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT *
    FROM dbo.AdvEmployees
    WHERE EmployeeID = @EmployeeID;
END;
GO

-- Execute using a parameter

EXEC dbo.usp_Adv_GetEmployeeByID
    @EmployeeID = 3;
GO

-- 2. Procedure with department name parameter

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeesByDepartment
    @DepartmentName VARCHAR(50)
AS
BEGIN
    SELECT
        E.EmployeeID,
        E.EmployeeName,
        D.DepartmentName,
        E.Salary
    FROM dbo.AdvEmployees AS E
    INNER JOIN dbo.AdvDepartments AS D
        ON E.DepartmentID = D.DepartmentID
    WHERE D.DepartmentName = @DepartmentName;
END;
GO

-- Execute the procedure

EXEC dbo.usp_Adv_GetEmployeesByDepartment
    @DepartmentName = 'IT';
GO

-- 3. Procedure with multiple parameters

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeesBySalaryRange
    @MinimumSalary DECIMAL(10,2),
    @MaximumSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM dbo.AdvEmployees
    WHERE Salary BETWEEN @MinimumSalary AND @MaximumSalary
    ORDER BY Salary;
END;
GO

-- Execute the procedure

EXEC dbo.usp_Adv_GetEmployeesBySalaryRange
    @MinimumSalary = 35000,
    @MaximumSalary = 55000;
GO

-- 4. Procedure with a default parameter

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeesByCity
    @City VARCHAR(50) = 'Mumbai'
AS
BEGIN
    SELECT *
    FROM dbo.AdvEmployees
    WHERE City = @City;
END;
GO

-- Execute using the default parameter

EXEC dbo.usp_Adv_GetEmployeesByCity;
GO

-- Execute using a different parameter

EXEC dbo.usp_Adv_GetEmployeesByCity
    @City = 'Pune';
GO

-- 5. Procedure with an OUTPUT parameter

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeeCount
    @TotalEmployees INT OUTPUT
AS
BEGIN
    SELECT @TotalEmployees = COUNT(*)
    FROM dbo.AdvEmployees;
END;
GO

-- Execute and retrieve the OUTPUT value

DECLARE @EmployeeCount INT;

EXEC dbo.usp_Adv_GetEmployeeCount
    @TotalEmployees = @EmployeeCount OUTPUT;

SELECT @EmployeeCount AS TotalEmployees;
GO
