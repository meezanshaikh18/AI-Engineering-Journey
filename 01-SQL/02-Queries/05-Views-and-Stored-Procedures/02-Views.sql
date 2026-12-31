
/*
=========================================================
SQL PRACTICAL: VIEWS
=========================================================

Database: IBM
Table: dbo.VSPEmployees

Topics:
1. Create a View
2. Retrieve Data from a View
3. Create a View with WHERE
4. Alter an Existing View
5. Drop a View

=========================================================
*/

USE IBM;
GO

-- STEP 1: CREATE A VIEW

CREATE OR ALTER VIEW dbo.EmployeeView
AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM dbo.VSPEmployees;
GO

-- STEP 2: RETRIEVE DATA FROM A VIEW

SELECT *
FROM dbo.EmployeeView;
GO

-- STEP 3: CREATE A VIEW WITH WHERE CONDITION

CREATE OR ALTER VIEW dbo.HighSalaryEmployees
AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM dbo.VSPEmployees
WHERE Salary > 40000;
GO

-- Retrieve employees earning more than 40000

SELECT *
FROM dbo.HighSalaryEmployees;
GO

-- STEP 4: ALTER AN EXISTING VIEW

ALTER VIEW dbo.EmployeeView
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
FROM dbo.EmployeeView;
GO

-- STEP 5: DROP A VIEW

DROP VIEW IF EXISTS dbo.HighSalaryEmployees;
GO

-- Verify that the View has been removed

SELECT *
FROM sys.views
WHERE name = 'HighSalaryEmployees';
GO

-- END OF VIEWS PRACTICAL
