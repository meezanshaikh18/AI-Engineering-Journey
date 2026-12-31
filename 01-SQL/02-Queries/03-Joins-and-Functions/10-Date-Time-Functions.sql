
-- ============================================
-- DATE AND TIME FUNCTIONS
-- ============================================

-- 1. GETDATE()
SELECT GETDATE() AS CurrentDateTime;

-- 2. SYSDATETIME()
SELECT SYSDATETIME() AS CurrentDateTime;

-- 3. YEAR()
SELECT YEAR('2026-12-31') AS YearValue;

-- 4. MONTH()
SELECT MONTH('2026-12-31') AS MonthValue;

-- 5. DAY()
SELECT DAY('2026-12-31') AS DayValue;

-- 6. DATEADD()
SELECT DATEADD(DAY, 7, '2026-12-31') AS NewDate;

-- 7. DATEDIFF()
SELECT
    DATEDIFF(DAY, '2026-12-01', '2026-12-31')
    AS DaysDifference;
