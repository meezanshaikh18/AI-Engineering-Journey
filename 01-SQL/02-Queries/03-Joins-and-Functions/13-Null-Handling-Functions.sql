
-- ============================================
-- NULL HANDLING FUNCTIONS
-- ============================================

-- 1. ISNULL()
SELECT
    EmployeeName,
    ISNULL(City, 'Not Available') AS CityName
FROM JoinEmployees;

-- 2. COALESCE()
SELECT
    EmployeeName,
    COALESCE(City, 'Not Available') AS CityName
FROM JoinEmployees;

-- 3. ISNULL() with numeric values
SELECT
    EmployeeName,
    ISNULL(DepartmentID, 0) AS DepartmentID
FROM JoinEmployees;

-- 4. Find NULL values
SELECT *
FROM JoinEmployees
WHERE City IS NULL;

-- 5. Find NOT NULL values
SELECT *
FROM JoinEmployees
WHERE City IS NOT NULL;
