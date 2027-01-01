
USE IBM;
GO

-- 1. UNION combines results and removes duplicates

SELECT City
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION

SELECT City
FROM dbo.AdvEmployees
WHERE DepartmentID = 102;
GO

-- 2. UNION ALL combines results and keeps duplicates

SELECT City
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION ALL

SELECT City
FROM dbo.AdvEmployees
WHERE DepartmentID = 102;
GO

-- 3. UNION with employee names

SELECT EmployeeName
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION

SELECT EmployeeName
FROM dbo.AdvEmployees
WHERE DepartmentID = 102;
GO

-- 4. UNION ALL with employee names

SELECT EmployeeName
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION ALL

SELECT EmployeeName
FROM dbo.AdvEmployees
WHERE DepartmentID = 102;
GO

-- 5. UNION with multiple columns

SELECT
    EmployeeName,
    City
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION

SELECT
    EmployeeName,
    City
FROM dbo.AdvEmployees
WHERE DepartmentID = 102;
GO

-- 6. UNION ALL with multiple columns

SELECT
    EmployeeName,
    City
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION ALL

SELECT
    EmployeeName,
    City
FROM dbo.AdvEmployees
WHERE DepartmentID = 102;
GO

-- 7. UNION with ORDER BY

SELECT City
FROM dbo.AdvEmployees
WHERE DepartmentID = 101

UNION

SELECT City
FROM dbo.AdvEmployees
WHERE DepartmentID = 102
ORDER BY City;
GO
