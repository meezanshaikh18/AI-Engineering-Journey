
/*
=========================================================
SQL PRACTICAL: STORED PROCEDURES WITHOUT PARAMETERS
=========================================================

Database: IBM
Table: dbo.VSPEmployees

Topics:
1. Create a Stored Procedure
2. Execute a Stored Procedure
3. Create a Procedure with Selected Columns
4. Alter a Stored Procedure
5. Drop a Stored Procedure

=========================================================
*/

USE IBM;
GO

-- STEP 1: CREATE A STORED PROCEDURE

CREATE OR ALTER PROCEDURE dbo.GetAllEmployees
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees;
END;
GO

-- STEP 2: EXECUTE THE STORED PROCEDURE

EXEC dbo.GetAllEmployees;
GO

-- STEP 3: CREATE A PROCEDURE TO DISPLAY SELECTED COLUMNS

CREATE OR ALTER PROCEDURE dbo.GetEmployeeDetails
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Department,
        Salary
    FROM dbo.VSPEmployees;
END;
GO

-- Execute the procedure

EXEC dbo.GetEmployeeDetails;
GO

-- STEP 4: ALTER AN EXISTING STORED PROCEDURE

ALTER PROCEDURE dbo.GetAllEmployees
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Department,
        Salary,
        City
    FROM dbo.VSPEmployees
    ORDER BY EmployeeID ASC;
END;
GO

-- Execute the updated procedure

EXEC dbo.GetAllEmployees;
GO

-- STEP 5: DROP A STORED PROCEDURE

DROP PROCEDURE IF EXISTS dbo.GetEmployeeDetails;
GO

-- Verify that the procedure has been removed

SELECT *
FROM sys.procedures
WHERE name = 'GetEmployeeDetails';
GO

-- END OF STORED PROCEDURES WITHOUT PARAMETERS
