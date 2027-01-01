# User-Defined Functions in SQL Server

## 1. Introduction

A User-Defined Function (UDF) is a function created by a database developer to perform a specific operation and return a value or table.

UDFs help organize reusable logic in SQL Server.

## 2. Types of User-Defined Functions

SQL Server supports three main types:

1. Scalar Functions
2. Inline Table-Valued Functions
3. Multi-Statement Table-Valued Functions

## 3. Scalar Function

A Scalar Function returns a single value.

Example:

```sql
CREATE FUNCTION dbo.CalculateAnnualSalary
(
    @MonthlySalary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @MonthlySalary * 12;
END;
```

Execute:

```sql
SELECT dbo.CalculateAnnualSalary(40000) AS AnnualSalary;
```

Expected result:

```text
480000.00
```

## 4. Inline Table-Valued Function

An Inline Table-Valued Function returns a table from a single SELECT statement.

Example:

```sql
CREATE FUNCTION dbo.GetEmployeesByDepartment
(
    @Department VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
    SELECT EmployeeID, EmployeeName, Department, Salary
    FROM Employees
    WHERE Department = @Department
);
```

Execute:

```sql
SELECT *
FROM dbo.GetEmployeesByDepartment('IT');
```

## 5. Multi-Statement Table-Valued Function

A Multi-Statement Table-Valued Function uses a table variable to build and return a result.

Example:

```sql
CREATE FUNCTION dbo.GetHighSalaryEmployees
(
    @MinimumSalary DECIMAL(10,2)
)
RETURNS @Result TABLE
(
    EmployeeID INT,
    EmployeeName VARCHAR(100),
    Salary DECIMAL(10,2)
)
AS
BEGIN
    INSERT INTO @Result
    SELECT EmployeeID, EmployeeName, Salary
    FROM Employees
    WHERE Salary >= @MinimumSalary;

    RETURN;
END;
```

Execute:

```sql
SELECT *
FROM dbo.GetHighSalaryEmployees(45000);
```

## 6. Altering a Function

```sql
ALTER FUNCTION dbo.CalculateAnnualSalary
(
    @MonthlySalary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @MonthlySalary * 12;
END;
```

SQL Server also supports CREATE OR ALTER FUNCTION.

## 7. Deleting a Function

```sql
DROP FUNCTION dbo.CalculateAnnualSalary;
```

Or:

```sql
DROP FUNCTION IF EXISTS dbo.CalculateAnnualSalary;
```

## 8. Stored Procedure vs User-Defined Function

| Feature | Stored Procedure | User-Defined Function |
|---|---|---|
| Main purpose | Execute database operations | Return a value or table |
| Return | Result sets, status and output parameters | Scalar value or table |
| Use in SELECT | Cannot be called like a normal scalar expression | Can be used in supported query contexts |
| DML | Can perform DML | Has restrictions on side effects and data modification |
| Parameters | Input and output | Input parameters |
| Invocation | EXEC | Function expression or FROM clause |

## 9. Important Restrictions

- Functions must return a scalar value or table according to their definition.
- T-SQL UDFs cannot modify database state through ordinary DML statements.
- UDFs cannot use dynamic SQL or temporary tables in the same way stored procedures can.
- Functions can call certain built-in functions and other permitted functions.
- Function performance depends on its implementation and usage.

## 10. Important Points

- Scalar functions return one value.
- Inline table-valued functions return a table using one SELECT statement.
- Multi-statement table-valued functions populate a return table variable.
- Functions are invoked using their names.
- Schema-qualified names such as dbo.FunctionName are recommended.

## 11. Common Mistakes

1. Forgetting the RETURNS clause.
2. Returning an incorrect data type.
3. Confusing scalar and table-valued functions.
4. Trying to modify permanent table data inside a UDF.
5. Forgetting the schema name when invoking a function.
6. Using a scalar function unnecessarily in a large row-by-row query.

## 12. Key Takeaways

User-Defined Functions allow developers to create reusable logic that returns scalar values or tables. The appropriate function type depends on the expected result.

## 13. Quick Revision

| Function Type | Return |
|---|---|
| Scalar | One value |
| Inline Table-Valued | Table from one SELECT |
| Multi-Statement Table-Valued | Table built through multiple statements |
