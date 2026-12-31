-- BETWEEN: Values within a range
SELECT * FROM Employees
WHERE Salary BETWEEN 35000 AND 50000;

-- IN: Match any value in a list
SELECT * FROM Employees
WHERE City IN ('Mumbai', 'Pune');

-- LIKE: Pattern matching
SELECT * FROM Employees
WHERE EmployeeName LIKE 'A%';

-- IS NULL: Find NULL values
SELECT * FROM Employees
WHERE City IS NULL;

-- IS NOT NULL: Find non-NULL values
SELECT * FROM Employees
WHERE City IS NOT NULL;