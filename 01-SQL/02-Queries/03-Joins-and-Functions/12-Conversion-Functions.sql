
-- ============================================
-- CONVERSION FUNCTIONS
-- ============================================

-- 1. CAST()
SELECT CAST(125.75 AS INT) AS ConvertedValue;

-- 2. CONVERT()
SELECT
    CONVERT(VARCHAR(10), GETDATE(), 103)
    AS FormattedDate;

-- 3. Convert Salary into VARCHAR
SELECT
    EmployeeName,
    CAST(Salary AS VARCHAR(20)) AS SalaryText
FROM JoinEmployees;

-- 4. Convert text into INT
SELECT CAST('100' AS INT) AS ConvertedNumber;
