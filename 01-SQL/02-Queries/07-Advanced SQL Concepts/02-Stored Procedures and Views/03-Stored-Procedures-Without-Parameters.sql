
USE IBM;
GO

-- 1. Create a procedure to retrieve all employees

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetAllEmployees
AS
BEGIN
    SELECT *
    FROM dbo.AdvEmployees
    ORDER BY EmployeeID;
END;
GO

-- Execute the procedure

EXEC dbo.usp_Adv_GetAllEmployees;
GO

-- 2. Create a procedure to retrieve employee details with department names

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeeDetails
AS
BEGIN
    SELECT
        E.EmployeeID,
        E.EmployeeName,
        D.DepartmentName,
        E.Salary,
        E.City
    FROM dbo.AdvEmployees AS E
    INNER JOIN dbo.AdvDepartments AS D
        ON E.DepartmentID = D.DepartmentID;
END;
GO

-- Execute the procedure

EXEC dbo.usp_Adv_GetEmployeeDetails;
GO

-- 3. Create a procedure to retrieve IT employees

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetITEmployees
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Salary,
        City
    FROM dbo.AdvEmployees
    WHERE DepartmentID = 101;
END;
GO

-- Execute the procedure

EXEC dbo.usp_Adv_GetITEmployees;
GO

-- 4. Create a procedure to calculate total employees

CREATE OR ALTER PROCEDURE dbo.usp_Adv_GetEmployeeSummary
AS
BEGIN
    SELECT
        COUNT(*) AS TotalEmployees,
        AVG(Salary) AS AverageSalary,
        MAX(Salary) AS HighestSalary,
        MIN(Salary) AS LowestSalary
    FROM dbo.AdvEmployees;
END;
GO

-- Execute the procedure

EXEC dbo.usp_Adv_GetEmployeeSummary;
GO
