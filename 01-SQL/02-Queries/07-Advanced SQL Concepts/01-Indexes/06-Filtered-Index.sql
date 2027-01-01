
USE IBM;
GO

-- Q1. Create Filtered Index for IT employees

CREATE NONCLUSTERED INDEX IX_IndexEmployees_IT
ON dbo.IndexEmployees(EmployeeID)
WHERE Department = 'IT';
GO

-- Q2. Retrieve IT employees

SELECT *
FROM dbo.IndexEmployees
WHERE Department = 'IT';
GO

-- Q3. Retrieve IT employees with salary above 45000

SELECT *
FROM dbo.IndexEmployees
WHERE Department = 'IT'
AND Salary > 45000;
GO

-- Q4. Inspect Filtered Index

SELECT
    name AS IndexName,
    has_filter AS HasFilter,
    filter_definition AS FilterDefinition
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.IndexEmployees')
AND has_filter = 1;
GO
