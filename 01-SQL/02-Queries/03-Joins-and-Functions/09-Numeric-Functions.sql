
-- ============================================
-- NUMERIC FUNCTIONS
-- ============================================

-- 1. ABS()
SELECT ABS(-250) AS Result;

-- 2. ROUND()
SELECT ROUND(125.678, 2) AS Result;

-- 3. CEILING()
SELECT CEILING(12.3) AS Result;

-- 4. FLOOR()
SELECT FLOOR(12.9) AS Result;

-- 5. POWER()
SELECT POWER(2, 3) AS Result;

-- 6. SQRT()
SELECT SQRT(25) AS Result;

-- 7. Numeric functions with employee data
SELECT
    EmployeeName,
    Salary,
    ROUND(Salary / 12, 2) AS MonthlyAverage
FROM JoinEmployees;
