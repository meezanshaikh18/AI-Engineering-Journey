
-- ============================================
-- STRING FUNCTIONS
-- ============================================

-- 1. UPPER()
SELECT UPPER(EmployeeName) AS UppercaseName
FROM JoinEmployees;

-- 2. LOWER()
SELECT LOWER(EmployeeName) AS LowercaseName
FROM JoinEmployees;

-- 3. LEN()
SELECT
    EmployeeName,
    LEN(EmployeeName) AS NameLength
FROM JoinEmployees;

-- 4. SUBSTRING()
SELECT
    EmployeeName,
    SUBSTRING(EmployeeName, 1, 3) AS ShortName
FROM JoinEmployees;

-- 5. LTRIM()
SELECT LTRIM('   SQL Server') AS Result;

-- 6. RTRIM()
SELECT RTRIM('SQL Server   ') AS Result;

-- 7. REPLACE()
SELECT REPLACE('SQL is easy', 'easy', 'powerful') AS Result;

-- 8. CONCAT()
SELECT
    EmployeeName,
    CONCAT(EmployeeName, ' - ', City) AS EmployeeDetails
FROM JoinEmployees;
