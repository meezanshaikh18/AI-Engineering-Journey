
USE IBM;
GO

-- Q1. Create Unique Index on EmployeeName

CREATE UNIQUE NONCLUSTERED INDEX
IX_IndexEmployees_EmployeeName
ON dbo.IndexEmployees(EmployeeName);
GO

-- Q2. Search employee using EmployeeName

SELECT *
FROM dbo.IndexEmployees
WHERE EmployeeName = 'Amit';
GO

-- Q3. Check unique index details

SELECT
    name AS IndexName,
    is_unique AS IsUnique,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.IndexEmployees')
AND is_unique = 1;
GO

-- Q4. Test duplicate value
-- Expected: Duplicate key error.
-- Keep this statement commented until you intentionally
-- want to test the uniqueness constraint.

-- INSERT INTO dbo.IndexEmployees
-- (EmployeeID, EmployeeName, Department, Salary, City)
-- VALUES (11, 'Amit', 'IT', 50000, 'Pune');
-- GO
