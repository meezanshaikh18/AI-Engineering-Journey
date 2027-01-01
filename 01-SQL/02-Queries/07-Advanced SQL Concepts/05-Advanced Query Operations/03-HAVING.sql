
USE IBM;
GO

-- 1. Departments having more than one employee

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees
GROUP BY DepartmentID
HAVING COUNT(*) > 1;
GO

-- 2. Departments having average salary above 40000

SELECT
    DepartmentID,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID
HAVING AVG(Salary) > 40000;
GO

-- 3. Departments having total salary above 100000

SELECT
    DepartmentID,
    SUM(Salary) AS TotalSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID
HAVING SUM(Salary) > 100000;
GO

-- 4. HAVING with multiple conditions

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
GROUP BY DepartmentID
HAVING COUNT(*) >= 2
   AND AVG(Salary) > 40000;
GO

-- 5. WHERE and HAVING together

SELECT
    DepartmentID,
    COUNT(*) AS TotalEmployees,
    AVG(Salary) AS AverageSalary
FROM dbo.AdvEmployees
WHERE Salary >= 35000
GROUP BY DepartmentID
HAVING COUNT(*) >= 2;
GO

-- 6. HAVING with department names

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM dbo.AdvDepartments AS D
INNER JOIN dbo.AdvEmployees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
HAVING COUNT(E.EmployeeID) >= 2;
GO
