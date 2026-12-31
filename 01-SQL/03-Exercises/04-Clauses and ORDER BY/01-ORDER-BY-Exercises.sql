
/*
=========================================================
SQL EXERCISES: CLAUSES AND ORDER BY
=========================================================

Table: JoinEmployees
Database: IBM

Exercises:
01. Ascending Order
02. Descending Order
03. Sort Employee Names
04. Sort by Age
05. Multiple Column Sorting
06. ORDER BY with Column Alias
07. Three Highest-Paid Employees
08. Three Lowest-Paid Employees
09. Sort NULL Values
10. Multiple Sorting Conditions

=========================================================
*/

USE IBM;
GO

-- STEP 1: Confirm current database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- STEP 2: Find the actual location of JoinEmployees
SELECT
    TABLE_CATALOG AS DatabaseName,
    TABLE_SCHEMA AS SchemaName,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'JoinEmployees';
GO

-- STEP 3: Check whether the table exists
IF OBJECT_ID('dbo.JoinEmployees', 'U') IS NULL
BEGIN
    PRINT 'ERROR: dbo.JoinEmployees was not found in IBM.';
    PRINT 'Check the table-location result above before running exercises.';
END
ELSE
BEGIN

    -- EXERCISE 01: ASCENDING ORDER
    -- Display employees from lowest to highest salary.

    SELECT *
    FROM dbo.JoinEmployees
    ORDER BY Salary ASC;


    -- EXERCISE 02: DESCENDING ORDER
    -- Display employees from highest to lowest salary.

    SELECT *
    FROM dbo.JoinEmployees
    ORDER BY Salary DESC;


    -- EXERCISE 03: SORT EMPLOYEE NAMES
    -- Display employee names alphabetically.

    SELECT *
    FROM dbo.JoinEmployees
    ORDER BY EmployeeName ASC;


    -- EXERCISE 04: SORT BY AGE
    -- Display employees from youngest to oldest.

    SELECT *
    FROM dbo.JoinEmployees
    ORDER BY Age ASC;


    -- EXERCISE 05: MULTIPLE COLUMN SORTING
    -- DepartmentID ascending, Salary descending.

    SELECT *
    FROM dbo.JoinEmployees
    ORDER BY DepartmentID ASC, Salary DESC;


    -- EXERCISE 06: ORDER BY WITH COLUMN ALIAS
    -- Calculate annual salary and sort highest first.

    SELECT
        EmployeeID,
        EmployeeName,
        Salary,
        Salary * 12 AS AnnualSalary
    FROM dbo.JoinEmployees
    ORDER BY AnnualSalary DESC;


    -- EXERCISE 07: THREE HIGHEST-PAID EMPLOYEES

    SELECT TOP 3
        EmployeeID,
        EmployeeName,
        Salary
    FROM dbo.JoinEmployees
    ORDER BY Salary DESC;


    -- EXERCISE 08: THREE LOWEST-PAID EMPLOYEES

    SELECT TOP 3
        EmployeeID,
        EmployeeName,
        Salary
    FROM dbo.JoinEmployees
    ORDER BY Salary ASC;


    -- EXERCISE 09: SORT NULL VALUES
    -- Observe how NULL City values appear.

    SELECT
        EmployeeName,
        City
    FROM dbo.JoinEmployees
    ORDER BY City ASC;


    -- EXERCISE 10: MULTIPLE SORTING CONDITIONS
    -- Salary descending, EmployeeName ascending.

    SELECT *
    FROM dbo.JoinEmployees
    ORDER BY Salary DESC, EmployeeName ASC;

END;
GO

/*
=========================================================
END OF SQL EXERCISES
=========================================================
*/
