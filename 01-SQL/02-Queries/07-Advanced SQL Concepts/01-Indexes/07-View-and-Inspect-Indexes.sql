
USE IBM;
GO

-- Q1. View all indexes on the table

EXEC sp_helpindex 'dbo.IndexEmployees';
GO

-- Q2. View index names and types

SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique,
    is_primary_key AS IsPrimaryKey,
    has_filter AS HasFilter
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.IndexEmployees')
AND index_id > 0;
GO

-- Q3. View index columns

SELECT
    I.name AS IndexName,
    C.name AS ColumnName,
    IC.key_ordinal AS KeyPosition,
    IC.is_included_column AS IsIncludedColumn
FROM sys.indexes AS I
INNER JOIN sys.index_columns AS IC
    ON I.object_id = IC.object_id
    AND I.index_id = IC.index_id
INNER JOIN sys.columns AS C
    ON IC.object_id = C.object_id
    AND IC.column_id = C.column_id
WHERE I.object_id = OBJECT_ID('dbo.IndexEmployees')
ORDER BY I.name, IC.key_ordinal, C.name;
GO

-- Q4. View index usage statistics

SELECT
    I.name AS IndexName,
    ISNULL(S.user_seeks, 0) AS UserSeeks,
    ISNULL(S.user_scans, 0) AS UserScans,
    ISNULL(S.user_lookups, 0) AS UserLookups,
    ISNULL(S.user_updates, 0) AS UserUpdates
FROM sys.indexes AS I
LEFT JOIN sys.dm_db_index_usage_stats AS S
    ON I.object_id = S.object_id
    AND I.index_id = S.index_id
    AND S.database_id = DB_ID()
WHERE I.object_id = OBJECT_ID('dbo.IndexEmployees')
AND I.index_id > 0;
GO

-- Q5. View index storage information

SELECT
    I.name AS IndexName,
    SUM(PS.row_count) AS RowCount,
    SUM(PS.used_page_count) * 8 AS UsedSpaceKB
FROM sys.indexes AS I
INNER JOIN sys.dm_db_partition_stats AS PS
    ON I.object_id = PS.object_id
    AND I.index_id = PS.index_id
WHERE I.object_id = OBJECT_ID('dbo.IndexEmployees')
AND I.index_id > 0
GROUP BY I.name;
GO

-- Q6. View table index information

EXEC sp_help 'dbo.IndexEmployees';
GO
