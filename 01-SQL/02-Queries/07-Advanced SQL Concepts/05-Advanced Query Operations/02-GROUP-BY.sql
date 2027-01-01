
USE IBM;
GO

-- 1. Group employees by department

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY DepartmentID;
GO

-- 2. Group employees by city

SELECT
    City,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY City;
GO

-- 3. Calculate average salary by department

SELECT
    DepartmentID,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID;
GO

-- 4. Calculate total salary by department

SELECT
    DepartmentID,
    SUM(Salary) AS TotalSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID;
GO

-- 5. Group using department names

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees,
    AVG(E.Salary) AS AverageSalary
FROM dbo.AdvDepartments AS D
LEFT JOIN dbo.AdvEmployees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;
GO

-- 6. Group by multiple columns

SELECT
    DepartmentID,
    City,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY DepartmentID, City;
GO

-- 7. Group and sort results

SELECT
    DepartmentID,
    MAX(Salary) AS HighestSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID
ORDER BY HighestSalary DESC;
GO
