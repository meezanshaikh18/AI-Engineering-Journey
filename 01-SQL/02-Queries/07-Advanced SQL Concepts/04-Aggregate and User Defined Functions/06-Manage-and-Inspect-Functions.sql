
USE IBM;
GO

-- 1. Display user-defined functions

SELECT
    name AS FunctionName,
    type_desc AS FunctionType,
    create_date,
    modify_date
FROM sys.objects
WHERE type IN ('FN', 'IF', 'TF')
AND schema_id = SCHEMA_ID('dbo')
ORDER BY name;
GO

-- 2. Inspect scalar functions

SELECT
    name AS ScalarFunction
FROM sys.objects
WHERE type = 'FN'
AND schema_id = SCHEMA_ID('dbo');
GO

-- 3. Inspect inline table-valued functions

SELECT
    name AS InlineTableValuedFunction
FROM sys.objects
WHERE type = 'IF'
AND schema_id = SCHEMA_ID('dbo');
GO

-- 4. Display function definitions

SELECT
    O.name AS FunctionName,
    M.definition AS FunctionDefinition
FROM sys.objects AS O
INNER JOIN sys.sql_modules AS M
    ON O.object_id = M.object_id
WHERE O.type IN ('FN', 'IF', 'TF')
AND O.schema_id = SCHEMA_ID('dbo')
ORDER BY O.name;
GO

-- 5. Inspect a particular scalar function

EXEC sp_help 'dbo.fn_AdvAnnualSalary';
GO

-- 6. Inspect a particular table-valued function

EXEC sp_help 'dbo.fn_AdvEmployeesByDepartment';
GO

-- 7. Display function parameters

SELECT
    O.name AS FunctionName,
    P.name AS ParameterName,
    TYPE_NAME(P.user_type_id) AS DataType,
    P.max_length
FROM sys.objects AS O
INNER JOIN sys.parameters AS P
    ON O.object_id = P.object_id
WHERE O.type IN ('FN', 'IF', 'TF')
AND O.schema_id = SCHEMA_ID('dbo')
ORDER BY O.name, P.parameter_id;
GO

-- 8. Optional: Drop functions
-- Uncomment only when you intentionally want to delete them.

-- DROP FUNCTION IF EXISTS dbo.fn_AdvAnnualSalary;
-- DROP FUNCTION IF EXISTS dbo.fn_AdvCalculateBonus;
-- DROP FUNCTION IF EXISTS dbo.fn_AdvSalaryWithBonus;
-- DROP FUNCTION IF EXISTS dbo.fn_AdvEmployeesByDepartment;
-- DROP FUNCTION IF EXISTS dbo.fn_AdvEmployeesAboveSalary;
