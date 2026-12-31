
/*
=========================================================
SQL EXERCISES: PART A — VIEWS
=========================================================

Database: IBM
Table: dbo.VSPEmployees

Exercises:
01. Create a View
02. Select Specific Columns
03. View with WHERE Condition
04. High Salary Employees
05. Alter a View
06. Drop a View

=========================================================
*/

USE IBM;
GO

-- Verify the database
SELECT DB_NAME() AS CurrentDatabase;
GO


-- =======================================================
-- EXERCISE 01: CREATE A VIEW
-- Question:
-- Create a View named AllEmployeesView that displays
-- all employee records.
-- =======================================================

CREATE OR ALTER VIEW dbo.AllEmployeesView
AS
SELECT *
FROM dbo.VSPEmployees;
GO

-- Execute the View

SELECT *
FROM dbo.AllEmployeesView;
GO


-- =======================================================
-- EXERCISE 02: SELECT SPECIFIC COLUMNS
-- Question:
-- Create a View named EmployeeBasicDetails that displays
-- EmployeeID, EmployeeName, Department and Salary.
-- =======================================================

CREATE OR ALTER VIEW dbo.EmployeeBasicDetails
AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM dbo.VSPEmployees;
GO

-- Execute the View

SELECT *
FROM dbo.EmployeeBasicDetails;
GO


-- =======================================================
-- EXERCISE 03: VIEW WITH WHERE CONDITION
-- Question:
-- Create a View named ITEmployeesView that displays
-- only employees belonging to the IT department.
-- =======================================================

CREATE OR ALTER VIEW dbo.ITEmployeesView
AS
SELECT *
FROM dbo.VSPEmployees
WHERE Department = 'IT';
GO

-- Execute the View

SELECT *
FROM dbo.ITEmployeesView;
GO


-- =======================================================
-- EXERCISE 04: HIGH SALARY EMPLOYEES
-- Question:
-- Create a View named HighSalaryView that displays
-- employees earning more than 45000.
-- =======================================================

CREATE OR ALTER VIEW dbo.HighSalaryView
AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM dbo.VSPEmployees
WHERE Salary > 45000;
GO

-- Execute the View

SELECT *
FROM dbo.HighSalaryView;
GO


-- =======================================================
-- EXERCISE 05: ALTER A VIEW
-- Question:
-- Modify EmployeeBasicDetails to include the City column.
-- =======================================================

ALTER VIEW dbo.EmployeeBasicDetails
AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary,
    City
FROM dbo.VSPEmployees;
GO

-- Verify the updated View

SELECT *
FROM dbo.EmployeeBasicDetails;
GO


-- =======================================================
-- EXERCISE 06: DROP A VIEW
-- Question:
-- Delete ITEmployeesView and verify that it no longer exists.
-- =======================================================

DROP VIEW IF EXISTS dbo.ITEmployeesView;
GO

-- Verify that the View has been removed

SELECT
    name AS RemainingView
FROM sys.views
WHERE name = 'ITEmployeesView';
GO

/*
=========================================================
END OF PART A — VIEWS EXERCISES
=========================================================
*/
