
USE IBM;
GO

-- 1. Display all views in the current database

SELECT
    name AS ViewName,
    create_date,
    modify_date
FROM sys.views
WHERE schema_id = SCHEMA_ID('dbo')
ORDER BY name;
GO

-- 2. Display all stored procedures

SELECT
    name AS ProcedureName,
    create_date,
    modify_date
FROM sys.procedures
WHERE schema_id = SCHEMA_ID('dbo')
ORDER BY name;
GO

-- 3. View the definition of a view

SELECT OBJECT_DEFINITION(
    OBJECT_ID('dbo.vw_AdvEmployeeDetails')
) AS ViewDefinition;
GO

-- 4. View the definition of a stored procedure

SELECT OBJECT_DEFINITION(
    OBJECT_ID('dbo.usp_Adv_GetAllEmployees')
) AS ProcedureDefinition;
GO

-- 5. Get information about a view

EXEC sp_help 'dbo.vw_AdvEmployeeDetails';
GO

-- 6. Get information about a stored procedure

EXEC sp_help 'dbo.usp_Adv_GetAllEmployees';
GO

-- 7. Display objects created in this practice

SELECT
    name AS ObjectName,
    type_desc AS ObjectType,
    create_date,
    modify_date
FROM sys.objects
WHERE schema_id = SCHEMA_ID('dbo')
AND name LIKE '%Adv%'
ORDER BY type_desc, name;
GO

-- 8. Display stored procedure definitions

SELECT
    P.name AS ProcedureName,
    M.definition AS ProcedureDefinition
FROM sys.procedures AS P
INNER JOIN sys.sql_modules AS M
    ON P.object_id = M.object_id
WHERE P.schema_id = SCHEMA_ID('dbo')
AND P.name LIKE 'usp_Adv%';
GO

-- 9. Optional: DROP examples
-- Uncomment only when you intentionally want to delete these objects.

-- DROP VIEW IF EXISTS dbo.vw_AdvITEmployees;
-- DROP PROCEDURE IF EXISTS dbo.usp_Adv_GetITEmployees;
