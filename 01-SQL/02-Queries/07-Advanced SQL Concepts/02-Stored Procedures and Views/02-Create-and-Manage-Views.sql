
USE IBM;
GO

-- 1. Create a view showing employee and department details

CREATE OR ALTER VIEW dbo.vw_AdvEmployeeDetails
AS
SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName,
    E.Salary,
    E.City
FROM dbo.AdvEmployees AS E
INNER JOIN dbo.AdvDepartments AS D
    ON E.DepartmentID = D.DepartmentID;
GO

-- 2. Create a view for IT employees

CREATE OR ALTER VIEW dbo.vw_AdvITEmployees
AS
SELECT
    EmployeeID,
    EmployeeName,
    DepartmentID,
    Salary,
    City
FROM dbo.AdvEmployees
WHERE DepartmentID = 101;
GO

-- 3. Create a view for employees earning 50000 or more

CREATE OR ALTER VIEW dbo.vw_AdvHighSalaryEmployees
AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    City
FROM dbo.AdvEmployees
WHERE Salary >= 50000;
GO

-- 4. Retrieve data from views

SELECT * FROM dbo.vw_AdvEmployeeDetails;
GO

SELECT * FROM dbo.vw_AdvITEmployees;
GO

SELECT * FROM dbo.vw_AdvHighSalaryEmployees;
GO

-- 5. Apply WHERE condition on a view

SELECT *
FROM dbo.vw_AdvEmployeeDetails
WHERE City = 'Mumbai';
GO

-- 6. Modify an existing view

CREATE OR ALTER VIEW dbo.vw_AdvHighSalaryEmployees
AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    City
FROM dbo.AdvEmployees
WHERE Salary >= 45000;
GO

-- 7. Verify the modified view

SELECT * FROM dbo.vw_AdvHighSalaryEmployees;
GO
