-- 1. Addition (+)
SELECT EmployeeName, Salary, Salary + 5000 AS UpdatedSalary
FROM Employees;

-- 2. Subtraction (-)
SELECT EmployeeName, Salary, Salary - 5000 AS ReducedSalary
FROM Employees;

-- 3. Multiplication (*)
SELECT EmployeeName, Salary, Salary * 12 AS AnnualSalary
FROM Employees;

-- 4. Division (/)
SELECT EmployeeName, Salary, Salary / 2 AS HalfSalary
FROM Employees;

-- 5. Modulus (%)
SELECT EmployeeID, EmployeeName, EmployeeID % 2 AS Remainder
FROM Employees;