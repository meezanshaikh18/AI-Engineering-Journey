
USE IBM;
GO

-- 1. Display all employees

SELECT *
FROM dbo.AdvEmployees;
GO

-- 2. Sort employees by salary in ascending order

SELECT *
FROM dbo.AdvEmployees
ORDER BY Salary ASC;
GO

-- 3. Sort employees by salary in descending order

SELECT *
FROM dbo.AdvEmployees
ORDER BY Salary DESC;
GO

-- 4. Sort employees alphabetically by name

SELECT *
FROM dbo.AdvEmployees
ORDER BY EmployeeName ASC;
GO

-- 5. Sort employees by city

SELECT *
FROM dbo.AdvEmployees
ORDER BY City;
GO

-- 6. Sort by multiple columns

SELECT *
FROM dbo.AdvEmployees
ORDER BY DepartmentID ASC, Salary DESC;
GO

-- 7. Sort using column position

SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM dbo.AdvEmployees
ORDER BY 3 DESC;
GO

-- 8. Sort using an alias

SELECT
    EmployeeName,
    Salary * 12 AS AnnualSalary
FROM dbo.AdvEmployees
ORDER BY AnnualSalary DESC;
GO

-- 9. Sort by department name and salary

SELECT
    E.EmployeeName,
    D.DepartmentName,
    E.Salary
FROM dbo.AdvEmployees AS E
INNER JOIN dbo.AdvDepartments AS D
    ON E.DepartmentID = D.DepartmentID
ORDER BY D.DepartmentName ASC, E.Salary DESC;
GO
