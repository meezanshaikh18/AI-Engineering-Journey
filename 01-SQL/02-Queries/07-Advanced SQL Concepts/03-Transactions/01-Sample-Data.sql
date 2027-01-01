
USE IBM;
GO

-- Create a separate accounts table

IF OBJECT_ID('dbo.AdvTransactionAccounts', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.AdvTransactionAccounts
    (
        AccountID INT PRIMARY KEY,
        AccountHolder VARCHAR(100) NOT NULL,
        Balance DECIMAL(12,2) NOT NULL
    );
END;
GO

-- Insert sample records only when the table is empty

IF NOT EXISTS (SELECT 1 FROM dbo.AdvTransactionAccounts)
BEGIN
    INSERT INTO dbo.AdvTransactionAccounts
        (AccountID, AccountHolder, Balance)
    VALUES
        (1, 'Amit', 50000),
        (2, 'Priya', 40000),
        (3, 'Rahul', 30000),
        (4, 'Sneha', 60000);
END;
GO

-- Display account records

SELECT *
FROM dbo.AdvTransactionAccounts
ORDER BY AccountID;
GO

-- Check total balance

SELECT SUM(Balance) AS TotalBalance
FROM dbo.AdvTransactionAccounts;
GO
