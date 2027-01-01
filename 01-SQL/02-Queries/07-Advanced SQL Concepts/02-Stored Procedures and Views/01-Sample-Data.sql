
USE IBM;
GO

-- ============================================
-- Q1. CREATE DEPARTMENTS TABLE
-- ============================================

IF OBJECT_ID('dbo.AdvDepartments', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.AdvDepartments
    (
        DepartmentID INT PRIMARY KEY,
        DepartmentName VARCHAR(50) NOT NULL
    );

    PRINT 'AdvDepartments table created.';
END;
GO

-- ============================================
-- Q2. CREATE EMPLOYEES TABLE
-- ============================================

IF OBJECT_ID('dbo.AdvEmployees', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.AdvEmployees
    (
        EmployeeID INT PRIMARY KEY,
        EmployeeName VARCHAR(100) NOT NULL,
        DepartmentID INT,
        Salary DECIMAL(10,2),
        City VARCHAR(50),

        CONSTRAINT FK_AdvEmployees_Departments
        FOREIGN KEY (DepartmentID)
        REFERENCES dbo.AdvDepartments(DepartmentID)
    );

    PRINT 'AdvEmployees table created.';
END;
GO

-- ============================================
-- Q3. INSERT DEPARTMENT RECORDS
-- ============================================

IF NOT EXISTS (SELECT 1 FROM dbo.AdvDepartments)
BEGIN
    INSERT INTO dbo.AdvDepartments
    (DepartmentID, DepartmentName)
    VALUES
    (101, 'IT'),
    (102, 'HR'),
    (103, 'Finance'),
    (104, 'Marketing');

    PRINT 'Department records inserted.';
END;
GO

-- ============================================
-- Q4. INSERT EMPLOYEE RECORDS
-- ============================================

IF NOT EXISTS (SELECT 1 FROM dbo.AdvEmployees)
BEGIN
    INSERT INTO dbo.AdvEmployees
    (EmployeeID, EmployeeName, DepartmentID, Salary, City)
    VALUES
    (1, 'Amit', 101, 45000, 'Mumbai'),
    (2, 'Priya', 102, 35000, 'Pune'),
    (3, 'Rahul', 103, 55000, 'Nagpur'),
    (4, 'Sneha', 101, 60000, 'Mumbai'),
    (5, 'Arjun', 102, 40000, 'Nashik'),
    (6, 'Neha', 103, 50000, 'Pune'),
    (7, 'Rohan', 104, 30000, 'Mumbai'),
    (8, 'Kavita', 101, 65000, 'Nagpur');

    PRINT 'Employee records inserted.';
END;
GO

-- ============================================
-- Q5. DISPLAY EMPLOYEES
-- ============================================

SELECT *
FROM dbo.AdvEmployees
ORDER BY EmployeeID;
GO

-- ============================================
-- Q6. DISPLAY DEPARTMENTS
-- ============================================

SELECT *
FROM dbo.AdvDepartments
ORDER BY DepartmentID;
GO

-- ============================================
-- Q7. CHECK RECORD COUNTS
-- ============================================

SELECT COUNT(*) AS TotalEmployees
FROM dbo.AdvEmployees;

SELECT COUNT(*) AS TotalDepartments
FROM dbo.AdvDepartments;
GO
