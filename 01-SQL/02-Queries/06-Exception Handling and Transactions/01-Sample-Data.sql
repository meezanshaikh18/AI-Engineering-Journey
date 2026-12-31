
/*
=========================================================
SQL PRACTICAL: EXCEPTION HANDLING AND TRANSACTIONS
=========================================================

File: 01-Sample-Data.sql
Database: IBM
Table: TransactionAccounts

Purpose:
Create sample account data for practising
Transactions and Exception Handling.

=========================================================
*/

USE IBM;
GO

-- STEP 1: CREATE THE ACCOUNTS TABLE

IF OBJECT_ID('dbo.TransactionAccounts', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.TransactionAccounts
    (
        AccountID INT PRIMARY KEY,
        AccountHolder VARCHAR(50) NOT NULL,
        Balance DECIMAL(12,2) NOT NULL
            CHECK (Balance >= 0)
    );

    PRINT 'TransactionAccounts table created successfully.';
END
ELSE
BEGIN
    PRINT 'TransactionAccounts table already exists.';
END;
GO

-- STEP 2: INSERT SAMPLE RECORDS
-- Insert records only if the table is empty.

IF NOT EXISTS (SELECT 1 FROM dbo.TransactionAccounts)
BEGIN
    INSERT INTO dbo.TransactionAccounts
    (
        AccountID,
        AccountHolder,
        Balance
    )
    VALUES
        (101, 'Amit',   25000.00),
        (102, 'Priya',  30000.00),
        (103, 'Rahul',  45000.00),
        (104, 'Sneha',  20000.00),
        (105, 'Arjun',  15000.00);

    PRINT 'Sample account records inserted successfully.';
END
ELSE
BEGIN
    PRINT 'Account records already exist. No duplicate records inserted.';
END;
GO

-- STEP 3: DISPLAY ALL ACCOUNT RECORDS

SELECT *
FROM dbo.TransactionAccounts
ORDER BY AccountID ASC;
GO

-- STEP 4: VERIFY TOTAL ACCOUNTS

SELECT COUNT(*) AS TotalAccounts
FROM dbo.TransactionAccounts;
GO

-- STEP 5: VERIFY TOTAL BALANCE

SELECT SUM(Balance) AS TotalBalance
FROM dbo.TransactionAccounts;
GO

-- STEP 6: VERIFY TABLE STRUCTURE

EXEC sp_help 'dbo.TransactionAccounts';
GO

-- END OF SAMPLE DATA
