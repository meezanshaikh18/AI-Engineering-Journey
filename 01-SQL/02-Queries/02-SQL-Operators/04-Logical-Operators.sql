-- AND: Both conditions must be TRUE
SELECT * FROM Employees
WHERE Department = 'IT' AND Salary > 45000;

-- OR: At least one condition must be TRUE
SELECT * FROM Employees
WHERE Department = 'HR' OR Department = 'Finance';

-- NOT: Reverses a condition
SELECT * FROM Employees
WHERE NOT Department = 'IT';