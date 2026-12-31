
-- ============================================================
-- SQL FUNCTIONS EXERCISES - SOLUTIONS
-- Topic: Joins and Functions
-- Database: SQL Server
-- ============================================================


-- ============================================================
-- EXERCISE 01: UPPER()
-- Question:
-- Display all employee names in uppercase.
-- ============================================================

SELECT
    EmployeeName,
    UPPER(EmployeeName) AS UppercaseName
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 02: LOWER()
-- Question:
-- Display all employee names in lowercase.
-- ============================================================

SELECT
    EmployeeName,
    LOWER(EmployeeName) AS LowercaseName
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 03: LEN()
-- Question:
-- Display each employee's name and its character length.
-- ============================================================

SELECT
    EmployeeName,
    LEN(EmployeeName) AS NameLength
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 04: SUBSTRING()
-- Question:
-- Display the first three characters of every employee name.
-- ============================================================

SELECT
    EmployeeName,
    SUBSTRING(EmployeeName, 1, 3) AS ShortName
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 05: SALARY CALCULATION
-- Question:
-- Calculate each employee's annual salary by multiplying
-- their monthly salary by 12.
-- ============================================================

SELECT
    EmployeeName,
    Salary AS MonthlySalary,
    Salary * 12 AS AnnualSalary
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 06: HIGHEST AND LOWEST SALARY
-- Question:
-- Find the highest and lowest employee salaries.
-- ============================================================

SELECT
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 07: AVERAGE SALARY
-- Question:
-- Calculate the average salary of all employees.
-- ============================================================

SELECT
    AVG(Salary) AS AverageSalary
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 08: CURRENT DATE AND TIME
-- Question:
-- Display the current system date and time.
-- ============================================================

SELECT
    GETDATE() AS CurrentDateTime;


-- ============================================================
-- EXERCISE 09: DATE EXTRACTION
-- Question:
-- Extract the year, month and day from a given date.
-- ============================================================

SELECT
    YEAR('2026-12-31') AS YearValue,
    MONTH('2026-12-31') AS MonthValue,
    DAY('2026-12-31') AS DayValue;


-- ============================================================
-- EXERCISE 10: ISNULL()
-- Question:
-- Replace NULL city values with 'Not Available'.
-- ============================================================

SELECT
    EmployeeName,
    ISNULL(City, 'Not Available') AS CityName
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 11: CAST()
-- Question:
-- Convert employee salary values into VARCHAR.
-- ============================================================

SELECT
    EmployeeName,
    Salary,
    CAST(Salary AS VARCHAR(20)) AS SalaryText
FROM JoinEmployees;


-- ============================================================
-- EXERCISE 12: COUNT()
-- Question:
-- Count the number of employees in each department.
-- ============================================================

SELECT
    D.DepartmentID,
    D.DepartmentName,
    COUNT(E.EmployeeID) AS EmployeeCount
FROM JoinDepartments AS D
LEFT JOIN JoinEmployees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY
    D.DepartmentID,
    D.DepartmentName;


-- ============================================================
-- END OF SQL FUNCTIONS EXERCISES
-- ============================================================
