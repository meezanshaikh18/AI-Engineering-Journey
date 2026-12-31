-- Equal to (=)
SELECT * FROM Employees
WHERE Department = 'IT';

-- Not equal to (<>)
SELECT * FROM Employees
WHERE Department <> 'HR';

-- Greater than (>)
SELECT * FROM Employees
WHERE Salary > 45000;

-- Less than (<)
SELECT * FROM Employees
WHERE Age < 28;

-- Greater than or equal to (>=)
SELECT * FROM Employees
WHERE Salary >= 50000;

-- Less than or equal to (<=)
SELECT * FROM Employees
WHERE Age <= 25;