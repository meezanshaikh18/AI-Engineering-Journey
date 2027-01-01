# Stored Procedures in SQL Server

## 1. Introduction

A Stored Procedure is a precompiled database object containing one or more SQL statements that can be executed whenever required.

Stored procedures are used to perform reusable database operations.

## 2. Advantages

- Reusability of SQL code.
- Easier database maintenance.
- Support for input and output parameters.
- Can execute multiple SQL statements.
- Can implement business logic.
- Can provide controlled access to database operations.

## 3. Creating a Stored Procedure

Syntax:

```sql
CREATE PROCEDURE ProcedureName
AS
BEGIN
    SQL statements;
END;
```

Example:

```sql
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM Employees;
END;
```

Execute:

```sql
EXEC GetAllEmployees;
```

## 4. Stored Procedure with Input Parameters

Input parameters allow values to be passed when executing a procedure.

Example:

```sql
CREATE PROCEDURE GetEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE EmployeeID = @EmployeeID;
END;
```

Execute:

```sql
EXEC GetEmployeeByID @EmployeeID = 3;
```

## 5. Stored Procedure with Multiple Parameters

```sql
CREATE PROCEDURE GetEmployeesByDepartmentAndSalary
    @Department VARCHAR(50),
    @MinimumSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE Department = @Department
      AND Salary >= @MinimumSalary;
END;
```

Execute:

```sql
EXEC GetEmployeesByDepartmentAndSalary
    @Department = 'IT',
    @MinimumSalary = 40000;
```

## 6. Stored Procedure with Default Parameters

A default value is used when the caller does not supply a parameter value.

```sql
CREATE PROCEDURE GetEmployeesByCity
    @City VARCHAR(50) = 'Mumbai'
AS
BEGIN
    SELECT *
    FROM Employees
    WHERE City = @City;
END;
```

Execute with default:

```sql
EXEC GetEmployeesByCity;
```

Execute with another value:

```sql
EXEC GetEmployeesByCity @City = 'Pune';
```

## 7. Output Parameters

An OUTPUT parameter returns a value from a stored procedure to the calling code.

```sql
CREATE PROCEDURE GetEmployeeCount
    @TotalEmployees INT OUTPUT
AS
BEGIN
    SELECT @TotalEmployees = COUNT(*)
    FROM Employees;
END;
```

Execute:

```sql
DECLARE @Count INT;

EXEC GetEmployeeCount
    @TotalEmployees = @Count OUTPUT;

SELECT @Count AS TotalEmployees;
```

## 8. Altering a Stored Procedure

```sql
ALTER PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM Employees
    ORDER BY EmployeeID;
END;
```

SQL Server also supports:

```sql
CREATE OR ALTER PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM Employees;
END;
```

## 9. Deleting a Stored Procedure

```sql
DROP PROCEDURE GetAllEmployees;
```

Safer conditional deletion:

```sql
DROP PROCEDURE IF EXISTS GetAllEmployees;
```

## 10. Viewing Stored Procedures

```sql
SELECT
    name,
    create_date,
    modify_date
FROM sys.procedures;
```

View procedure definition:

```sql
EXEC sp_helptext 'GetAllEmployees';
```

## 11. Important Points

- Stored procedures are created using CREATE PROCEDURE.
- EXEC is used to execute a procedure.
- Parameters are declared using @.
- OUTPUT parameters return values.
- ALTER PROCEDURE modifies an existing procedure.
- DROP PROCEDURE deletes a procedure.
- Stored procedures can contain transactions and TRY...CATCH blocks.

## 12. Common Mistakes

1. Forgetting the @ symbol before parameter names.
2. Passing the wrong data type.
3. Forgetting OUTPUT when executing an output parameter.
4. Forgetting to specify parameter names when order is ambiguous.
5. Confusing RETURN status codes with OUTPUT parameters.
6. Assuming a procedure automatically commits every transaction.

## 13. Key Takeaways

Stored procedures help encapsulate reusable database logic. They support parameters, conditional operations, transactions and exception handling.

## 14. Quick Revision

| Command | Purpose |
|---|---|
| CREATE PROCEDURE | Create a procedure |
| EXEC | Execute a procedure |
| ALTER PROCEDURE | Modify a procedure |
| DROP PROCEDURE | Delete a procedure |
| OUTPUT | Return a parameter value |
| RETURN | Return an integer status value |
