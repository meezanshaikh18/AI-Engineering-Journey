-- Select the existing database shown in your SSMS screenshot
USE IBM;
GO

-- Confirm the current database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- Check whether the required tables exist
SELECT
    TABLE_CATALOG AS DatabaseName,
    TABLE_SCHEMA AS SchemaName,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME IN ('JoinEmployees', 'JoinDepartments');
GO

-- Display employee records
SELECT *
FROM dbo.JoinEmployees;
GO

-- 1. Sort employees by salary (Ascending)
SELECT *
FROM dbo.JoinEmployees
ORDER BY Salary ASC;
GO

-- 2. Sort employees by salary (Descending)
SELECT *
FROM dbo.JoinEmployees
ORDER BY Salary DESC;
GO

-- 3. Sort employees by name (Ascending)
SELECT *
FROM dbo.JoinEmployees
ORDER BY EmployeeName ASC;
GO

-- 4. Sort employees by name (Descending)
SELECT *
FROM dbo.JoinEmployees
ORDER BY EmployeeName DESC;
GO

-- 5. Sort employees by age (Ascending)
SELECT *
FROM dbo.JoinEmployees
ORDER BY Age ASC;
GO

-- 6. Sort by DepartmentID, then Salary
SELECT *
FROM dbo.JoinEmployees
ORDER BY DepartmentID ASC, Salary DESC;
GO

-- 7. Sort using a calculated column (Annual Salary)
SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    Salary * 12 AS AnnualSalary
FROM dbo.JoinEmployees
ORDER BY AnnualSalary DESC;
GO

-- 8. Display the top 3 highest-paid employees
SELECT TOP 3 *
FROM dbo.JoinEmployees
ORDER BY Salary DESC;
GO

-- 9. Display the top 3 lowest-paid employees
SELECT TOP 3 *
FROM dbo.JoinEmployees
ORDER BY Salary ASC;
GO

-- 10. Sort employees by DepartmentID
SELECT *
FROM dbo.JoinEmployees
ORDER BY DepartmentID ASC;
GO

-- 11. Sort by Salary (Descending)
-- If salaries are equal, sort names alphabetically
SELECT *
FROM dbo.JoinEmployees
ORDER BY Salary DESC, EmployeeName ASC;
GO