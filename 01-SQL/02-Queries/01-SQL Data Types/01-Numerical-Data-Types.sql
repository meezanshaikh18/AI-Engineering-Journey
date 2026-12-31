
-- ==========================================
-- Numerical Data Types
-- Database: SQL Server
-- ==========================================

CREATE TABLE NumericalDataTypes (
    ID INT,
    BigNumber BIGINT,
    SmallNumber SMALLINT,
    TinyNumber TINYINT,
    ProductPrice DECIMAL(10,2),
    Discount NUMERIC(5,2),
    Weight FLOAT,
    Rating REAL
);

-- Insert sample data
INSERT INTO NumericalDataTypes
VALUES (
    101,
    9876543210,
    1500,
    25,
    1250.50,
    10.50,
    65.789,
    4.5
);

-- Retrieve records
SELECT * FROM NumericalDataTypes;

-- Inspect table column types
EXEC sp_help 'NumericalDataTypes';

-- Clean up after testing
DROP TABLE NumericalDataTypes;
