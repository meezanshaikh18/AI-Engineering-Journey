
/*
=========================================================
SQL PRACTICAL: STORED PROCEDURES WITH PARAMETERS
=========================================================

Database: IBM
Table: dbo.VSPEmployees

Topics:
1. Procedure with One Parameter
2. Execute with Different Parameter Values
3. Procedure with Multiple Parameters
4. Procedure with Default Parameter Value
5. Alter a Parameterized Procedure
6. Drop a Stored Procedure

=========================================================
*/

USE IBM;
GO

-- STEP 1: CREATE A PROCEDURE WITH ONE PARAMETER

CREATE OR ALTER PROCEDURE dbo.GetEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE EmployeeID = @EmployeeID;
END;
GO

-- STEP 2: EXECUTE WITH DIFFERENT PARAMETER VALUES

EXEC dbo.GetEmployeeByID @EmployeeID = 1;
GO

EXEC dbo.GetEmployeeByID @EmployeeID = 3;
GO

EXEC dbo.GetEmployeeByID @EmployeeID = 5;
GO

-- STEP 3: CREATE A PROCEDURE WITH MULTIPLE PARAMETERS

CREATE OR ALTER PROCEDURE dbo.GetEmployeesBySalary
    @MinSalary DECIMAL(10,2),
    @MaxSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE Salary BETWEEN @MinSalary AND @MaxSalary
    ORDER BY Salary ASC;
END;
GO

-- Execute with minimum and maximum salary

EXEC dbo.GetEmployeesBySalary
    @MinSalary = 35000,
    @MaxSalary = 50000;
GO

-- STEP 4: CREATE A PROCEDURE WITH DEFAULT PARAMETER VALUE

CREATE OR ALTER PROCEDURE dbo.GetEmployeesByCity
    @City VARCHAR(50) = 'Mumbai'
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE City = @City;
END;
GO

-- Execute using the default city

EXEC dbo.GetEmployeesByCity;
GO

-- Execute using a different city

EXEC dbo.GetEmployeesByCity @City = 'Pune';
GO

-- STEP 5: ALTER AN EXISTING PARAMETERIZED PROCEDURE

ALTER PROCEDURE dbo.GetEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Department,
        Salary,
        City
    FROM dbo.VSPEmployees
    WHERE EmployeeID = @EmployeeID;
END;
GO

-- Execute the updated procedure

EXEC dbo.GetEmployeeByID @EmployeeID = 2;
GO

-- STEP 6: DROP STORED PROCEDURES

DROP PROCEDURE IF EXISTS dbo.GetEmployeeByID;
GO

DROP PROCEDURE IF EXISTS dbo.GetEmployeesBySalary;
GO

DROP PROCEDURE IF EXISTS dbo.GetEmployeesByCity;
GO

-- Verify that the procedures have been removed

SELECT *
FROM sys.procedures
WHERE name IN
(
    'GetEmployeeByID',
    'GetEmployeesBySalary',
    'GetEmployeesByCity'
);
GO

-- END OF STORED PROCEDURES WITH PARAMETERS
