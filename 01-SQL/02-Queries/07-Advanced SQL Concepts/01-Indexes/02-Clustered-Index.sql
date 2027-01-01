
USE IBM;
GO

-- Q1. Create Clustered Index

CREATE CLUSTERED INDEX IX_IndexEmployees_EmployeeID
ON dbo.IndexEmployees(EmployeeID);
GO

-- Q2. Search employee using EmployeeID

SELECT *
FROM dbo.IndexEmployees
WHERE EmployeeID = 3;
GO

-- Q3. Retrieve EmployeeID range

SELECT *
FROM dbo.IndexEmployees
WHERE EmployeeID BETWEEN 1 AND 5;
GO

-- Q4. Display index information

EXEC sp_helpindex 'dbo.IndexEmployees';
GO

-- Q5. Inspect Clustered Index

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique,
    is_primary_key AS IsPrimaryKey
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.IndexEmployees')
AND type = 1;
GO
