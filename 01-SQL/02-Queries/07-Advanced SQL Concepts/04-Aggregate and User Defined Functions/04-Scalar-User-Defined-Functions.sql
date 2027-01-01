
USE IBM;
GO

-- 1. Function to calculate annual salary

CREATE OR ALTER FUNCTION dbo.fn_AdvAnnualSalary
(
    @MonthlySalary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @MonthlySalary * 12;
END;
GO

-- Execute the function

SELECT dbo.fn_AdvAnnualSalary(45000) AS AnnualSalary;
GO

-- 2. Function to calculate bonus

CREATE OR ALTER FUNCTION dbo.fn_AdvCalculateBonus
(
    @Salary DECIMAL(10,2),
    @BonusPercentage DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Salary * @BonusPercentage / 100;
END;
GO

-- Execute the function

SELECT dbo.fn_AdvCalculateBonus(50000, 10) AS BonusAmount;
GO

-- 3. Function to calculate salary after bonus

CREATE OR ALTER FUNCTION dbo.fn_AdvSalaryWithBonus
(
    @Salary DECIMAL(10,2),
    @BonusPercentage DECIMAL(5,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Salary +
        (@Salary * @BonusPercentage / 100);
END;
GO

-- Execute the function

SELECT dbo.fn_AdvSalaryWithBonus(50000, 10) AS SalaryAfterBonus;
GO

-- 4. Use a scalar function with table data

SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    dbo.fn_AdvAnnualSalary(Salary) AS AnnualSalary
FROM dbo.AdvEmployees;
GO

-- 5. Use a scalar function in WHERE

SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM dbo.AdvEmployees
WHERE dbo.fn_AdvAnnualSalary(Salary) > 600000;
GO
