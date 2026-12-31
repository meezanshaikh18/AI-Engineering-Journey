
-- ============================================================
-- SQL JOINS EXERCISES - SOLUTIONS
-- Topic: Joins and Functions
-- Database: SQL Server
-- ============================================================


-- ============================================================
-- EXERCISE 01: INNER JOIN
-- Question:
-- Display employee names and their corresponding department
-- names. Only show employees who have a matching department.
-- ============================================================

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
INNER JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;


-- ============================================================
-- EXERCISE 02: LEFT JOIN
-- Question:
-- Display all employees along with their department names.
-- Include employees who do not belong to any department.
-- ============================================================

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
LEFT JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;


-- ============================================================
-- EXERCISE 03: RIGHT JOIN
-- Question:
-- Display all departments along with their employee names.
-- Include departments that do not have any employees.
-- ============================================================

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
RIGHT JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;


-- ============================================================
-- EXERCISE 04: FULL OUTER JOIN
-- Question:
-- Display all employees and all departments, including
-- unmatched records from both tables.
-- ============================================================

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
FULL OUTER JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID;


-- ============================================================
-- EXERCISE 05: CROSS JOIN
-- Question:
-- Display every possible combination of employees
-- and departments.
-- ============================================================

SELECT
    E.EmployeeName,
    D.DepartmentName
FROM JoinEmployees AS E
CROSS JOIN JoinDepartments AS D;


-- ============================================================
-- EXERCISE 06: SELF JOIN
-- Question:
-- Display each employee's name along with their manager's name.
-- ============================================================

SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM JoinEmployees AS E
LEFT JOIN JoinEmployees AS M
    ON E.ManagerID = M.EmployeeID;


-- ============================================================
-- EXERCISE 07: FIND EMPLOYEES WITHOUT A DEPARTMENT
-- Question:
-- Display employees who do not have a matching department.
-- ============================================================

SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.DepartmentID
FROM JoinEmployees AS E
LEFT JOIN JoinDepartments AS D
    ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentID IS NULL;


-- ============================================================
-- EXERCISE 08: FIND DEPARTMENTS WITHOUT EMPLOYEES
-- Question:
-- Display departments that do not have any employees.
-- ============================================================

SELECT
    D.DepartmentID,
    D.DepartmentName
FROM JoinDepartments AS D
LEFT JOIN JoinEmployees AS E
    ON D.DepartmentID = E.DepartmentID
WHERE E.EmployeeID IS NULL;


-- ============================================================
-- END OF SQL JOINS EXERCISES
-- ============================================================
