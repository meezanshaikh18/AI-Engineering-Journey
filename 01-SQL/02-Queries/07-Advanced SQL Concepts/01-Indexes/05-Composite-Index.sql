
USE IBM;
GO

-- Q1. Create Composite Index

CREATE NONCLUSTERED INDEX
IX_IndexEmployees_Department_Salary
ON dbo.IndexEmployees(Department, Salary);
GO

-- Q2. Search using Department

SELECT *
FROM dbo.IndexEmployees
WHERE Department = 'IT';
GO

-- Q3. Search using Department and Salary

SELECT *
FROM dbo.IndexEmployees
WHERE Department = 'IT'
AND Salary > 45000;
GO

-- Q4. Search using Department and Salary range

SELECT *
FROM dbo.IndexEmployees
WHERE Department = 'Finance'
AND Salary BETWEEN 45000 AND 60000;
GO

-- Q5. Inspect Composite Index

SELECT
    I.name AS IndexName,
    C.name AS ColumnName,
    IC.key_ordinal AS KeyPosition
FROM sys.indexes AS I
INNER JOIN sys.index_columns AS IC
    ON I.object_id = IC.object_id
    AND I.index_id = IC.index_id
INNER JOIN sys.columns AS C
    ON IC.object_id = C.object_id
    AND IC.column_id = C.column_id
WHERE I.object_id = OBJECT_ID('dbo.IndexEmployees')
AND I.name = 'IX_IndexEmployees_Department_Salary'
AND IC.key_ordinal > 0
ORDER BY IC.key_ordinal;
GO
