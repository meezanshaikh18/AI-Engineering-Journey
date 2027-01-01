
USE IBM;
GO

-- Verify employee table

IF OBJECT_ID('dbo.AdvEmployees', 'U') IS NULL
BEGIN
    THROW 50001, 'AdvEmployees table does not exist. Run the previous sample-data script first.', 1;
END;
GO

-- Verify department table

IF OBJECT_ID('dbo.AdvDepartments', 'U') IS NULL
BEGIN
    THROW 50002, 'AdvDepartments table does not exist. Run the previous sample-data script first.', 1;
END;
GO

-- Display employee records

SELECT *
FROM dbo.AdvEmployees
ORDER BY EmployeeID;
GO

-- Display department records

SELECT *
FROM dbo.AdvDepartments
ORDER BY DepartmentID;
GO

-- Verify record counts

SELECT COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees;

SELECT COUNT(*) AS TotalDepartments
FROM dbo.AdvDepartments;
GO
