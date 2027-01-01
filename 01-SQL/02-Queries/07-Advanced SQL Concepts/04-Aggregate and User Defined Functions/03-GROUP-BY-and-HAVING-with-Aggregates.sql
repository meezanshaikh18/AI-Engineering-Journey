
USE IBM;
GO

-- 1. Count employees in each department

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY DepartmentID;
GO

-- 2. Calculate average salary by department

SELECT
    DepartmentID,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID;
GO

-- 3. Calculate total salary by department

SELECT
    DepartmentID,
    SUM(Salary) AS TotalDepartmentSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID;
GO

-- 4. GROUP BY with department names

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees,
    AVG(E.Salary) AS AverageSalary
FROM dbo.AdvDepartments AS D
LEFT JOIN dbo.AdvEmployees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;
GO

-- 5. HAVING: Departments with more than one employee

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY DepartmentID
HAVING COUNT(*) > 1;
GO

-- 6. HAVING: Departments with average salary above 40000

SELECT
    DepartmentID,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID
HAVING AVG(Salary) > 40000;
GO

-- 7. WHERE and HAVING together

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
WHERE Salary >= 35000
GROUP BY DepartmentID
HAVING COUNT(*) >= 2;
GO

-- 8. GROUP BY multiple columns

SELECT
    DepartmentID,
    City,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY DepartmentID, City
ORDER BY DepartmentID, City;
GO

-- 9. GROUP BY with ORDER BY

SELECT
    DepartmentID,
    SUM(Salary) AS TotalSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID
ORDER BY TotalSalary DESC;
GO
