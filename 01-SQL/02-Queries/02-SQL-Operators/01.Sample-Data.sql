CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10, 2),
    Age INT,
    City VARCHAR(50)
);

INSERT INTO Employees
(EmployeeID, EmployeeName, Department, Salary, Age, City)
VALUES
(1, 'Amit', 'IT', 45000, 25, 'Mumbai'),
(2, 'Priya', 'HR', 35000, 28, 'Pune'),
(3, 'Rahul', 'IT', 55000, 30, 'Nagpur'),
(4, 'Sneha', 'Finance', 60000, 27, 'Mumbai'),
(5, 'Arjun', 'HR', 40000, 24, 'Nashik'),
(6, 'Neha', 'IT', 50000, 29, NULL);

SELECT * FROM Employees;