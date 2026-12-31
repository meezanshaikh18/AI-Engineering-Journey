
-- ============================================
-- SQL JOINS AND FUNCTIONS
-- File: 01-Sample-Data.sql
-- ============================================

-- Create Departments table
CREATE TABLE JoinDepartments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

-- Create Employees table
CREATE TABLE JoinEmployees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT NULL,
    Salary DECIMAL(10,2),
    Age INT,
    City VARCHAR(50),
    ManagerID INT NULL
);

-- Insert department records
INSERT INTO JoinDepartments
(DepartmentID, DepartmentName)
VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(105, 'Marketing');

-- Insert employee records
INSERT INTO JoinEmployees
(EmployeeID, EmployeeName, DepartmentID, Salary, Age, City, ManagerID)
VALUES
(1, 'Amit', 101, 45000, 25, 'Mumbai', NULL),
(2, 'Priya', 102, 35000, 28, 'Pune', 1),
(3, 'Rahul', 103, 55000, 30, 'Nagpur', 1),
(4, 'Sneha', NULL, 60000, 27, 'Mumbai', 2),
(5, 'Arjun', 102, 40000, 24, 'Nashik', 2),
(6, 'Neha', 101, 50000, 29, NULL, 1);

-- Verify employee records
SELECT * FROM JoinEmployees;

-- Verify department records
SELECT * FROM JoinDepartments;
