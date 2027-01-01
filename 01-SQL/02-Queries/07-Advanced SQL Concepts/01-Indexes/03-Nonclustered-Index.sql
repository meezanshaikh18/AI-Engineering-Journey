
USE IBM;
GO

-- Q1. Create Nonclustered Index

CREATE NONCLUSTERED INDEX IX_IndexEmployees_Department
ON dbo.IndexEmployees(Department);
GO

-- Q2. Search employees by Department

SELECT *
FROM dbo.IndexEmployees
WHERE Department = 'IT';
GO

-- Q3. Search employees by Salary

SELECT *
FROM dbo.IndexEmployees
WHERE Salary > 45000;
GO

-- Q4. Create Nonclustered Index with INCLUDE

CREATE NONCLUSTERED INDEX IX_IndexEmployees_Department_Include
ON dbo.IndexEmployees(Department)
INCLUDE (EmployeeName, Salary);
GO

-- Q5. Query using Department and included columns

SELECT EmployeeName, Salary
FROM dbo.IndexEmployees
WHERE Department = 'Finance';
GO

-- Q6. Inspect Nonclustered Indexes

SELECT
    name AS IndexName,
    type_desc AS IndexType
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.IndexEmployees')
AND type = 2;
GO
