
-- ============================================
-- AGGREGATE FUNCTIONS
-- ============================================

-- 1. COUNT()
SELECT COUNT(*) AS TotalEmployees
FROM JoinEmployees;

-- 2. SUM()
SELECT SUM(Salary) AS TotalSalary
FROM JoinEmployees;

-- 3. AVG()
SELECT AVG(Salary) AS AverageSalary
FROM JoinEmployees;

-- 4. MAX()
SELECT MAX(Salary) AS HighestSalary
FROM JoinEmployees;

-- 5. MIN()
SELECT MIN(Salary) AS LowestSalary
FROM JoinEmployees;

-- 6. GROUP BY with COUNT()
SELECT
    DepartmentID,
    COUNT(*) AS EmployeeCount
FROM JoinEmployees
GROUP BY DepartmentID;
