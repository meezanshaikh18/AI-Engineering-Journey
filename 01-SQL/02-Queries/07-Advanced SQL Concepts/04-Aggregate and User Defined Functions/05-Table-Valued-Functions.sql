
USE IBM;
GO

-- 1. Inline table-valued function:
-- Return employees belonging to a department

CREATE OR ALTER FUNCTION dbo.fn_AdvEmployeesByDepartment
(
    @DepartmentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        EmployeeID,
        EmployeeName,
        DepartmentID,
        Salary,
        City
    FROM dbo.AdvEmployees
    WHERE DepartmentID = @DepartmentID
);
GO

-- Execute the function

SELECT *
FROM dbo.fn_AdvEmployeesByDepartment(101);
GO

-- 2. Inline table-valued function:
-- Return employees earning above a given salary

CREATE OR ALTER FUNCTION dbo.fn_AdvEmployeesAboveSalary
(
    @MinimumSalary DECIMAL(10,2)
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        EmployeeID,
        EmployeeName,
        Salary,
        City
    FROM dbo.AdvEmployees
    WHERE Salary > @MinimumSalary
);
GO

-- Execute the function

SELECT *
FROM dbo.fn_AdvEmployeesAboveSalary(45000);
GO

-- 3. Use a table-valued function with ORDER BY

SELECT *
FROM dbo.fn_AdvEmployeesAboveSalary(40000)
ORDER BY Salary DESC;
GO

-- 4. Use a table-valued function with JOIN

SELECT
    F.EmployeeID,
    F.EmployeeName,
    D.DepartmentName,
    F.Salary
FROM dbo.fn_AdvEmployeesByDepartment(101) AS F
INNER JOIN dbo.AdvDepartments AS D
    ON F.DepartmentID = D.DepartmentID;
GO

-- 5. Use a table-valued function with COUNT

SELECT COUNT(*) AS TotalEmployees
FROM dbo.fn_AdvEmployeesByDepartment(101);
GO
