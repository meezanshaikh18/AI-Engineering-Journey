
/*
=========================================================
SQL EXERCISES: PART B
STORED PROCEDURES WITHOUT PARAMETERS
=========================================================

Database: IBM
Table: dbo.VSPEmployees

Exercises:
07. Retrieve All Employees
08. Retrieve Selected Columns
09. Department-Wise Employees
10. Alter a Stored Procedure

=========================================================
*/

USE IBM;
GO

-- Verify the database
SELECT DB_NAME() AS CurrentDatabase;
GO


-- =======================================================
-- EXERCISE 07: RETRIEVE ALL EMPLOYEES
-- Question:
-- Create a Stored Procedure named GetAllEmployeeRecords
-- that retrieves all employee records.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.GetAllEmployeeRecords
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees;
END;
GO

-- Execute the Stored Procedure

EXEC dbo.GetAllEmployeeRecords;
GO


-- =======================================================
-- EXERCISE 08: RETRIEVE SELECTED COLUMNS
-- Question:
-- Create a Stored Procedure named
-- GetEmployeeNamesAndSalaries that displays
-- EmployeeName and Salary.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.GetEmployeeNamesAndSalaries
AS
BEGIN
    SELECT
        EmployeeName,
        Salary
    FROM dbo.VSPEmployees;
END;
GO

-- Execute the Stored Procedure

EXEC dbo.GetEmployeeNamesAndSalaries;
GO


-- =======================================================
-- EXERCISE 09: DEPARTMENT-WISE EMPLOYEES
-- Question:
-- Create a Stored Procedure named GetITEmployees
-- that retrieves employees belonging to the IT department.
-- =======================================================

CREATE OR ALTER PROCEDURE dbo.GetITEmployees
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    WHERE Department = 'IT';
END;
GO

-- Execute the Stored Procedure

EXEC dbo.GetITEmployees;
GO


-- =======================================================
-- EXERCISE 10: ALTER A STORED PROCEDURE
-- Question:
-- Modify GetAllEmployeeRecords to display employees
-- in ascending order of EmployeeID.
-- =======================================================

ALTER PROCEDURE dbo.GetAllEmployeeRecords
AS
BEGIN
    SELECT *
    FROM dbo.VSPEmployees
    ORDER BY EmployeeID ASC;
END;
GO

-- Execute the updated Stored Procedure

EXEC dbo.GetAllEmployeeRecords;
GO


/*
=========================================================
END OF PART B
=========================================================
*/
