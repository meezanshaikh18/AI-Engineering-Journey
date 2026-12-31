
/*
=========================================================
SQL PRACTICAL: VIEWS AND STORED PROCEDURES
=========================================================

File: 01-Sample-Data.sql
Database: IBM
Table: VSPEmployees

Purpose:
Create sample employee data for practicing
Views and Stored Procedures.

=========================================================
*/

USE IBM;
GO

-- STEP 1: Create the employee table if it does not exist

IF OBJECT_ID('dbo.VSPEmployees', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.VSPEmployees
    (
        EmployeeID INT PRIMARY KEY,
        EmployeeName VARCHAR(50) NOT NULL,
        Department VARCHAR(50),
        Salary DECIMAL(10,2),
        Age INT,
        City VARCHAR(50)
    );

    PRINT 'VSPEmployees table created successfully.';
END
ELSE
BEGIN
    PRINT 'VSPEmployees table already exists.';
END;
GO

-- STEP 2: Insert sample records only if the table is empty

IF NOT EXISTS (SELECT 1 FROM dbo.VSPEmployees)
BEGIN
    INSERT INTO dbo.VSPEmployees
    (
        EmployeeID,
        EmployeeName,
        Department,
        Salary,
        Age,
        City
    )
    VALUES
        (1, 'Amit',   'IT',        45000, 25, 'Mumbai'),
        (2, 'Priya',  'HR',        35000, 28, 'Pune'),
        (3, 'Rahul',  'Finance',   55000, 30, 'Nagpur'),
        (4, 'Sneha',  'IT',        60000, 27, 'Mumbai'),
        (5, 'Arjun',  'HR',        40000, 24, 'Nashik'),
        (6, 'Neha',   'Finance',   50000, 29, NULL),
        (7, 'Rohan',  'Marketing', 30000, 26, 'Pune'),
        (8, 'Kavita', 'IT',        65000, 32, 'Mumbai');

    PRINT 'Sample records inserted successfully.';
END
ELSE
BEGIN
    PRINT 'Sample records already exist. No duplicate records inserted.';
END;
GO

-- STEP 3: Display all employee records

SELECT *
FROM dbo.VSPEmployees
ORDER BY EmployeeID ASC;
GO

-- STEP 4: Verify total employee records

SELECT COUNT(*) AS TotalEmployees
FROM dbo.VSPEmployees;
GO

-- STEP 5: Verify table structure

EXEC sp_help 'dbo.VSPEmployees';
GO

-- END OF SAMPLE DATA
