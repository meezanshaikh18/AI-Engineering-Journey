
USE IBM;
GO

-- 1. COUNT(): Count total employees

SELECT COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees;
GO

-- 2. SUM(): Calculate total salary

SELECT SUM(Salary) AS TotalSalary
FROM dbo.AdvEmployees;
GO

-- 3. AVG(): Calculate average salary

SELECT AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees;
GO

-- 4. MIN(): Find minimum salary

SELECT MIN(Salary) AS MinimumSalary
FROM dbo.AdvEmployees;
GO

-- 5. MAX(): Find maximum salary

SELECT MAX(Salary) AS MaximumSalary
FROM dbo.AdvEmployees;
GO

-- 6. Use multiple aggregate functions together

SELECT
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MIN(Salary) AS MinimumSalary,
    MAX(Salary) AS MaximumSalary
FROM dbo.AdvEmployees;
GO

-- 7. COUNT() ignores NULL values in a column

SELECT
    COUNT(*) AS TotalRows,
    COUNT(Salary) AS EmployeesWithSalary
FROM dbo.AdvEmployees;
GO

-- 8. DISTINCT with COUNT()

SELECT
    COUNT(DISTINCT DepartmentID) AS TotalDepartments
FROM dbo.AdvEmployees;
GO

-- 9. Aggregate functions with WHERE

SELECT
    COUNT(*) AS ITEmployees,
    AVG(Salary) AS AverageITSalary
FROM dbo.AdvEmployees
WHERE DepartmentID = 101;
GO

-- 10. Aggregate functions with ROUND()

SELECT
    ROUND(AVG(Salary), 2) AS RoundedAverageSalary
FROM dbo.AdvEmployees;
GO
