
/*
=========================================================
SQL EXERCISES: PART C
STORED PROCEDURES WITH PARAMETERS
=========================================================

Database: IBM
Table: dbo.VSPEmployees

Exercises:
11. Employee by ID
12. Employees by Department
13. Salary Range
14. Default Parameter
15. Alter a Parameterized Procedure

=========================================================
*/

USE IBM;
GO

-- Verify the database
SELECT DB_NAME() AS CurrentDatabase;
GO


-- =======================================================
-- EXERCISE 11: EMPLOYEE BY ID
-- Question:
-- Create a Stored Procedure named FindEmployeeByID
-- that accepts EmployeeID as an input parameter
-- and returns the matching employee.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.FindEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE EmployeeID = @EmployeeID;
END;
GO

-- Execute with different EmployeeID values

EXEC dbo.FindEmployeeByID @EmployeeID = 1;
GO

EXEC dbo.FindEmployeeByID @EmployeeID = 3;
GO

EXEC dbo.FindEmployeeByID @EmployeeID = 5;
GO


-- =======================================================
-- EXERCISE 12: EMPLOYEES BY DEPARTMENT
-- Question:
-- Create a Stored Procedure named
-- FindEmployeesByDepartment that accepts a Department
-- parameter and returns matching employees.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.FindEmployeesByDepartment
    @Department VARCHAR(50)
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE Department = @Department;
END;
GO

-- Execute with different department values

EXEC dbo.FindEmployeesByDepartment @Department = 'IT';
GO

EXEC dbo.FindEmployeesByDepartment @Department = 'HR';
GO

EXEC dbo.FindEmployeesByDepartment @Department = 'Finance';
GO


-- =======================================================
-- EXERCISE 13: SALARY RANGE
-- Question:
-- Create a Stored Procedure named
-- FindEmployeesBySalaryRange that accepts minimum
-- and maximum salary parameters.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.FindEmployeesBySalaryRange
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

-- Execute with salary range

EXEC dbo.FindEmployeesBySalaryRange
    @MinSalary = 35000,
    @MaxSalary = 50000;
GO


-- =======================================================
-- EXERCISE 14: DEFAULT PARAMETER
-- Question:
-- Create a Stored Procedure named FindEmployeesByCity
-- with a default City parameter of Mumbai.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.FindEmployeesByCity
    @City VARCHAR(50) = 'Mumbai'
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE City = @City;
END;
GO

-- Execute without passing a parameter
-- Default city: Mumbai

EXEC dbo.FindEmployeesByCity;
GO

-- Execute with a different city

EXEC dbo.FindEmployeesByCity @City = 'Pune';
GO

EXEC dbo.FindEmployeesByCity @City = 'Nagpur';
GO


-- =======================================================
-- EXERCISE 15: ALTER A PARAMETERIZED PROCEDURE
-- Question:
-- Modify FindEmployeeByID to return EmployeeID,
-- EmployeeName, Department, Salary and City.
-- =======================================================

ALTER PROCEDURE dbo.FindEmployeeByID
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

-- Execute the updated Stored Procedure

EXEC dbo.FindEmployeeByID @EmployeeID = 2;
GO


/*
=========================================================
END OF PART C
=========================================================
*/
