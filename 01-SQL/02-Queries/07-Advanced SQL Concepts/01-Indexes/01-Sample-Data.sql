
USE IBM;
GO

-- ============================================
-- CREATE SAMPLE TABLE
-- ============================================

IF OBJECT_ID('dbo.IndexEmployees', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.IndexEmployees
    (
        EmployeeID INT NOT NULL,
        EmployeeName VARCHAR(100) NOT NULL,
        Department VARCHAR(50),
        Salary DECIMAL(10,2),
        City VARCHAR(50)
    );

    PRINT 'IndexEmployees table created successfully.';
END
ELSE
BEGIN
    PRINT 'IndexEmployees table already exists.';
END;
GO

-- ============================================
-- INSERT SAMPLE RECORDS
-- ============================================

IF NOT EXISTS (SELECT 1 FROM dbo.IndexEmployees)
BEGIN
    INSERT INTO dbo.IndexEmployees
    (EmployeeID, EmployeeName, Department, Salary, City)
    VALUES
    (1, 'Amit', 'IT', 45000, 'Mumbai'),
    (2, 'Priya', 'HR', 35000, 'Pune'),
    (3, 'Rahul', 'Finance', 55000, 'Nagpur'),
    (4, 'Sneha', 'IT', 60000, 'Mumbai'),
    (5, 'Arjun', 'HR', 40000, 'Nashik'),
    (6, 'Neha', 'Finance', 50000, 'Pune'),
    (7, 'Rohan', 'Marketing', 30000, 'Mumbai'),
    (8, 'Kavita', 'IT', 65000, 'Nagpur'),
    (9, 'Varun', 'Sales', 42000, 'Pune'),
    (10, 'Anjali', 'Finance', 52000, 'Mumbai');

    PRINT 'Sample records inserted successfully.';
END
ELSE
BEGIN
    PRINT 'Sample records already exist.';
END;
GO

-- ============================================
-- DISPLAY SAMPLE DATA
-- ============================================

SELECT *
FROM dbo.IndexEmployees
ORDER BY EmployeeID;
GO

-- ============================================
-- COUNT TOTAL EMPLOYEES
-- ============================================

SELECT COUNT(*) AS TotalEmployees
FROM dbo.IndexEmployees;
GO

-- ============================================
-- CHECK TABLE STRUCTURE
-- ============================================

EXEC sp_help 'dbo.IndexEmployees';
GO
