
-- ==========================================
-- Character Data Types
-- Database: SQL Server
-- ==========================================

CREATE TABLE CharacterDataTypes (
    FixedCode CHAR(10),
    VariableName VARCHAR(100),
    UnicodeCode NCHAR(10),
    UnicodeName NVARCHAR(100)
);

-- Insert sample data
INSERT INTO CharacterDataTypes
VALUES (
    'ABC',
    'Rahul Sharma',
    N'ABC',
    N'प्रिया शर्मा'
);

-- Retrieve records
SELECT * FROM CharacterDataTypes;

-- Inspect table column types
EXEC sp_help 'CharacterDataTypes';

-- Clean up after testing
DROP TABLE CharacterDataTypes;
