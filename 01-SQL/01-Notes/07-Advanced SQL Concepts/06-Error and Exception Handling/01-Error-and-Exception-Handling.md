# Error and Exception Handling in SQL Server

## 1. Introduction

Error and Exception Handling is used to detect, manage and respond to errors that occur during SQL execution.

SQL Server provides TRY...CATCH blocks and error functions to handle many execution errors.

## 2. Why Is Error Handling Important?

- Helps prevent unexpected application failures.
- Makes error messages easier to understand.
- Supports controlled transaction rollback.
- Helps with debugging.
- Improves database reliability.

## 3. TRY...CATCH

TRY...CATCH is used to handle many run-time errors in SQL Server.

Syntax:

```sql
BEGIN TRY
    -- Statements that may cause an error
END TRY
BEGIN CATCH
    -- Error handling statements
END CATCH;
```

Example:

```sql
BEGIN TRY
    DECLARE @Result INT;

    SET @Result = 10 / 0;
END TRY
BEGIN CATCH
    PRINT 'An error occurred.';
    PRINT ERROR_MESSAGE();
END CATCH;
```

The division-by-zero error transfers execution to the CATCH block.

## 4. Error Functions

SQL Server provides functions that return information about the error caught by a CATCH block.

### A. ERROR_MESSAGE()

Returns the error message.

```sql
SELECT ERROR_MESSAGE() AS ErrorMessage;
```

### B. ERROR_NUMBER()

Returns the error number.

```sql
SELECT ERROR_NUMBER() AS ErrorNumber;
```

### C. ERROR_LINE()

Returns the line number where the error occurred.

```sql
SELECT ERROR_LINE() AS ErrorLine;
```

### D. ERROR_SEVERITY()

Returns the severity of the error.

```sql
SELECT ERROR_SEVERITY() AS ErrorSeverity;
```

### E. ERROR_STATE()

Returns the error state number.

```sql
SELECT ERROR_STATE() AS ErrorState;
```

### F. ERROR_PROCEDURE()

Returns the name of the stored procedure or trigger where the error occurred, if applicable.

```sql
SELECT ERROR_PROCEDURE() AS ErrorProcedure;
```

## 5. THROW Statement

THROW is used to raise a new exception or rethrow an existing exception.

### Raising a custom error

```sql
THROW 51001, 'Custom error occurred.', 1;
```

For a new error, the error number must be at least 50000.

### Rethrowing an existing error

```sql
BEGIN TRY
    DECLARE @Number INT = 10 / 0;
END TRY
BEGIN CATCH
    PRINT 'Error caught.';
    THROW;
END CATCH;
```

THROW without arguments rethrows the original exception from the CATCH block.

## 6. TRY...CATCH with Transactions

Transactions can be combined with exception handling.

Example:

```sql
BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE Employees
    SET Salary = Salary + 1000
    WHERE EmployeeID = 1;

    UPDATE Employees
    SET Salary = Salary + 1000
    WHERE EmployeeID = 2;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
```

If a catchable error occurs, the CATCH block checks the transaction state and rolls back the active transaction.

## 7. XACT_STATE()

XACT_STATE() identifies the current transaction state.

| Value | Meaning |
|---|---|
| 1 | Active and committable transaction |
| 0 | No active transaction |
| -1 | Active but uncommittable transaction |

When XACT_STATE() is -1, the transaction cannot be committed and must be rolled back.

## 8. RAISERROR vs THROW

| Feature | RAISERROR | THROW |
|---|---|---|
| Purpose | Raises an error | Raises or rethrows an error |
| Custom message | Supported | Supported |
| New error number | Can use message IDs or custom numbers | New error number must be 50000 or higher |
| Rethrow original error | Not directly equivalent | THROW; |
| Recommended for new code | Generally prefer THROW | Preferred for new error-handling code |

## 9. Common Errors

### Division by zero

```sql
SELECT 10 / 0;
```

### Invalid object name

Occurs when SQL Server cannot find the specified table or view in the current database and schema.

### Primary key violation

Occurs when an INSERT or UPDATE attempts to create a duplicate primary key.

### Foreign key violation

Occurs when a relationship constraint is violated.

### Data type conversion error

Occurs when a value cannot be converted to the required data type.

## 10. Limitations of TRY...CATCH

TRY...CATCH does not catch every possible error.

Some errors, including certain compilation errors and connection-ending errors, cannot be handled by the same TRY...CATCH scope.

The behaviour also depends on error severity, execution context and where the error occurs.

## 11. Important Points

- TRY contains statements that may generate errors.
- CATCH handles eligible execution errors.
- ERROR_MESSAGE returns the message.
- ERROR_NUMBER returns the number.
- THROW raises or rethrows an error.
- XACT_STATE checks transaction state.
- Transactions should be handled carefully when errors occur.

## 12. Common Mistakes

1. Forgetting END TRY or END CATCH.
2. Using THROW without the required semicolon before it when the preceding statement requires termination.
3. Forgetting to roll back an uncommittable transaction.
4. Assuming every SQL Server error is caught by TRY...CATCH.
5. Confusing ERROR_STATE with XACT_STATE.
6. Ignoring the original error when rethrowing.

## 13. Key Takeaways

Error handling makes database operations more reliable. TRY...CATCH, THROW and error functions provide a structured way to respond to execution errors.

## 14. Quick Revision

| Keyword / Function | Purpose |
|---|---|
| TRY | Execute protected statements |
| CATCH | Handle eligible errors |
| THROW | Raise or rethrow an error |
| ERROR_MESSAGE | Get error message |
| ERROR_NUMBER | Get error number |
| ERROR_LINE | Get error line |
| ERROR_SEVERITY | Get error severity |
| ERROR_STATE | Get error state |
| ERROR_PROCEDURE | Get procedure or trigger name |
| XACT_STATE | Check transaction state |
