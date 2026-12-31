
-- ==========================================
-- Date-Time Data Types
-- Database: SQL Server
-- ==========================================

CREATE TABLE DateTimeDataTypes (
    DateOnly DATE,
    TimeOnly TIME,
    DateAndTime DATETIME,
    PreciseDateTime DATETIME2,
    SmallDateTime SMALLDATETIME
);

-- Insert sample data
INSERT INTO DateTimeDataTypes
VALUES (
    '2026-12-31',
    '14:30:00',
    '2026-12-31T14:30:00',
    '2026-12-31T14:30:00.1234567',
    '2026-12-31T14:30:00'
);

-- Retrieve records
SELECT * FROM DateTimeDataTypes;

-- Inspect table column types
EXEC sp_help 'DateTimeDataTypes';

-- Clean up after testing
DROP TABLE DateTimeDataTypes;
