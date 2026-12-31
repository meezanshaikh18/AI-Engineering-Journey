

# SQL — Exception Handling and Transactions

## 1. Introduction

In SQL Server, Transactions and Exception Handling are important concepts used to maintain data accuracy, consistency and reliability.

- **Transactions** allow us to execute multiple SQL statements as a single logical unit of work.
- **Exception Handling** allows us to detect and manage errors that occur during SQL execution.

Together, they help protect database operations from unexpected failures.

## 2. What is a Transaction?

A Transaction is a group of one or more SQL statements executed as a single logical unit of work.

A transaction ensures that database operations are completed successfully or that their changes are undone if something goes wrong.

### Why Do We Use Transactions?

- To maintain data consistency.
- To prevent incomplete database operations.
- To protect data during multiple related operations.
- To undo changes when an error occurs.
- To ensure reliable database operations.

### Example

Imagine transferring ₹5,000 from Account A to Account B.

Two operations are required:

1. Deduct ₹5,000 from Account A.
2. Add ₹5,000 to Account B.

Both operations must succeed together. If one operation fails, the transaction should be rolled back to prevent an incorrect balance.

## 3. ACID Properties of Transactions

ACID represents four important properties that help maintain reliable transactions.

### A — Atomicity

Atomicity means that all operations in a transaction are treated as one unit.

Either all operations succeed or none of their changes are committed.

**Example:** If money is deducted from one account but cannot be added to another, the deduction should be undone.

### C — Consistency

Consistency ensures that a transaction takes the database from one valid state to another valid state.

Database rules and constraints must remain satisfied.

**Example:** An account balance should not violate the database's defined business rules.

### I — Isolation

Isolation ensures that concurrent transactions do not improperly interfere with one another.

Each transaction should behave as though it is executing independently, according to the selected isolation level.

**Example:** Two users updating the same account should not produce incorrect results because of conflicting operations.

### D — Durability

Durability means that once a transaction is committed, its changes are permanently recorded and survive a system failure, subject to the database's configured durability guarantees.

**Example:** After a successful bank transfer is committed, the updated balances remain saved.

## 4. Types of Transaction Control Statements

SQL Server provides transaction control statements to manage transactions.

The main statements are:

- `BEGIN TRANSACTION`
- `COMMIT TRANSACTION`
- `ROLLBACK TRANSACTION`
- `SAVE TRANSACTION`

## 5. BEGIN TRANSACTION

`BEGIN TRANSACTION` starts a new transaction.

After starting a transaction, SQL statements can be executed as part of that transaction.

### Syntax

```sql
BEGIN TRANSACTION;

-- SQL statements

```

### Example

```sql
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE AccountID = 1;
```

**Explanation:**

- `BEGIN TRANSACTION` starts the transaction.
- The UPDATE statement deducts 5000 from Account 1.
- The change is not yet committed.

## 6. COMMIT TRANSACTION

`COMMIT TRANSACTION` permanently saves the changes made during a transaction.

Once a transaction is committed, its changes cannot be undone using a normal rollback of that completed transaction.

### Syntax

```sql
COMMIT TRANSACTION;
```

### Example

```sql
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE AccountID = 1;

COMMIT TRANSACTION;
```

**Explanation:**

- A transaction starts.
- The account balance is updated.
- `COMMIT TRANSACTION` saves the change.

## 7. ROLLBACK TRANSACTION

`ROLLBACK TRANSACTION` cancels the changes made in an active transaction.

It restores the database to the state before the transaction began, or to a savepoint when one is specified.

### Syntax

```sql
ROLLBACK TRANSACTION;
```

### Example

```sql
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE AccountID = 1;

ROLLBACK TRANSACTION;
```

**Explanation:**

- A transaction starts.
- The account balance is temporarily reduced.
- `ROLLBACK TRANSACTION` cancels the update.

**Important:** The transaction's changes are not saved.

## 8. SAVE TRANSACTION

`SAVE TRANSACTION` creates a savepoint inside an active transaction.

A savepoint allows us to roll back part of a transaction without cancelling the entire transaction.

### Syntax

```sql
BEGIN TRANSACTION;

-- First operation

SAVE TRANSACTION SavepointName;

-- Additional operations

ROLLBACK TRANSACTION SavepointName;

COMMIT TRANSACTION;
```

### Example

```sql
BEGIN TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 1000
WHERE AccountID = 1;

SAVE TRANSACTION AfterFirstUpdate;

UPDATE Accounts
SET Balance = Balance + 1000
WHERE AccountID = 2;

ROLLBACK TRANSACTION AfterFirstUpdate;

COMMIT TRANSACTION;
```

**Explanation:**

1. A transaction begins.
2. The first account is updated.
3. A savepoint is created.
4. The second account is updated.
5. The rollback returns the transaction to the savepoint.
6. The transaction is committed.

The first update remains, while the second update is undone.

**Important:** Rolling back to a savepoint does not end the transaction. SQL Server also does not support rolling back to a savepoint in a transaction that has become uncommittable.

## 9. Transaction States

A transaction can be in different states during execution.

- **Active:** The transaction is currently executing.
- **Committed:** The transaction completed successfully.
- **Rolled Back:** The transaction's changes were cancelled.
- **Uncommittable:** The transaction cannot be committed and must be rolled back.

SQL Server provides `XACT_STATE()` to check the current transaction state.

| Return value | Meaning |
|---|---|
| `1` | Active and committable transaction |
| `0` | No active user transaction |
| `-1` | Active but uncommittable transaction |

## 10. What is Exception Handling?

Exception Handling is the process of detecting and managing errors that occur during SQL execution.

It helps prevent unexpected errors from disrupting database operations.

### Why Do We Use Exception Handling?

- To detect SQL errors.
- To display useful error information.
- To control what happens after an error.
- To prevent incomplete database changes.
- To combine error handling with transactions.

## 11. TRY...CATCH in SQL Server

SQL Server provides `TRY...CATCH` blocks to handle errors.

- `BEGIN TRY` contains statements that may generate errors.
- `BEGIN CATCH` contains statements used to handle the errors.

### Syntax

```sql
BEGIN TRY

    -- SQL statements that may generate errors

END TRY
BEGIN CATCH

    -- Error handling statements

END CATCH;
```

### Example

```sql
BEGIN TRY

    SELECT 10 / 0 AS Result;

END TRY
BEGIN CATCH

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
```

**Explanation:**

- The TRY block executes the division operation.
- Division by zero generates an error.
- The CATCH block handles the error.
- `ERROR_MESSAGE()` displays the error description.

## 12. Error Handling Functions

SQL Server provides built-in error functions that can be used inside a CATCH block.

### 1. ERROR_MESSAGE()

Returns the error message describing what went wrong.

```sql
BEGIN TRY

    SELECT 10 / 0;

END TRY
BEGIN CATCH

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
```

### 2. ERROR_NUMBER()

Returns the SQL Server error number.

```sql
BEGIN TRY

    SELECT 10 / 0;

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber;

END CATCH;
```

### 3. ERROR_LINE()

Returns the line number where the error occurred.

```sql
BEGIN TRY

    SELECT 10 / 0;

END TRY
BEGIN CATCH

    SELECT ERROR_LINE() AS ErrorLine;

END CATCH;
```

### 4. ERROR_PROCEDURE()

Returns the name of the Stored Procedure or trigger where the error occurred, when applicable.

```sql
BEGIN TRY

    SELECT 10 / 0;

END TRY
BEGIN CATCH

    SELECT ERROR_PROCEDURE() AS ErrorProcedure;

END CATCH;
```

### 5. ERROR_SEVERITY()

Returns the severity level of the error.

```sql
BEGIN TRY

    SELECT 10 / 0;

END TRY
BEGIN CATCH

    SELECT ERROR_SEVERITY() AS ErrorSeverity;

END CATCH;
```

## 13. THROW Statement

`THROW` is used to raise an error or rethrow an existing error in SQL Server.

It is useful when we want to generate an application-specific error or pass an error to the calling code.

### Syntax

```sql
THROW error_number, message, state;
```

### Example

```sql
BEGIN TRY

    THROW 50001, 'Something went wrong.', 1;

END TRY
BEGIN CATCH

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
```

**Explanation:**

- `50001` is a user-defined error number.
- The message describes the error.
- `1` represents the error state.
- The CATCH block handles the raised error.

### Rethrowing an Existing Error

Inside a CATCH block, `THROW;` can rethrow the original error.

```sql
BEGIN TRY

    SELECT 10 / 0;

END TRY
BEGIN CATCH

    PRINT 'An error occurred.';

    THROW;

END CATCH;
```

## 14. Transactions with Exception Handling

Transactions and Exception Handling can be combined to manage errors safely.

If an error occurs during a transaction, the CATCH block can roll back the transaction when necessary.

### Example

```sql
BEGIN TRY

    BEGIN TRANSACTION;

    UPDATE Accounts
    SET Balance = Balance - 5000
    WHERE AccountID = 1;

    UPDATE Accounts
    SET Balance = Balance + 5000
    WHERE AccountID = 2;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    SELECT ERROR_MESSAGE() AS ErrorMessage;

END CATCH;
```

**Explanation:**

1. The TRY block begins.
2. A transaction starts.
3. The account balances are updated.
4. If all operations succeed, the transaction is committed.
5. If an error occurs, the CATCH block runs.
6. `XACT_STATE()` checks whether a transaction is still active.
7. The transaction is rolled back when necessary.
8. The error message is displayed.

## 15. XACT_STATE() Function

`XACT_STATE()` returns information about the current transaction state.

It is especially useful inside a CATCH block.

### Example

```sql
BEGIN TRY

    BEGIN TRANSACTION;

    SELECT 10 / 0;

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    SELECT
        XACT_STATE() AS TransactionState,
        ERROR_MESSAGE() AS ErrorMessage;

    IF XACT_STATE() <> 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

END CATCH;
```

**Explanation:**

- `XACT_STATE() = 1`: The transaction is active and can be committed.
- `XACT_STATE() = 0`: No active transaction exists.
- `XACT_STATE() = -1`: The transaction is active but cannot be committed.

## 16. Important Points to Remember

1. A transaction is a logical unit of database operations.
2. ACID stands for Atomicity, Consistency, Isolation and Durability.
3. `BEGIN TRANSACTION` starts a transaction.
4. `COMMIT TRANSACTION` saves transaction changes.
5. `ROLLBACK TRANSACTION` cancels transaction changes.
6. `SAVE TRANSACTION` creates a savepoint.
7. `TRY...CATCH` handles execution errors.
8. `ERROR_MESSAGE()` returns the error description.
9. `ERROR_NUMBER()` returns the error number.
10. `ERROR_LINE()` returns the error line.
11. `THROW` raises or rethrows an error.
12. `XACT_STATE()` checks the transaction state.
13. Transactions and Exception Handling can be combined to protect database operations.

## 17. Common Mistakes

- Forgetting to commit or roll back an active transaction.
- Assuming that all errors are automatically caught by TRY...CATCH.
- Forgetting to roll back an active transaction after an error.
- Attempting to commit a transaction whose state is uncommittable.
- Using `ROLLBACK TRANSACTION` without understanding which transaction is active.
- Confusing `COMMIT` with `ROLLBACK`.
- Forgetting to use `BEGIN TRY`, `END TRY`, `BEGIN CATCH` and `END CATCH` correctly.
- Using `ERROR_MESSAGE()` outside a CATCH block and expecting it to return the previous error.
- Assuming that rolling back to a savepoint ends the transaction.

## 18. Quick Revision

| SQL Statement / Function | Purpose |
|---|---|
| `BEGIN TRANSACTION` | Start a transaction |
| `COMMIT TRANSACTION` | Save transaction changes |
| `ROLLBACK TRANSACTION` | Undo transaction changes |
| `SAVE TRANSACTION` | Create a savepoint |
| `BEGIN TRY` | Start the error-monitoring block |
| `BEGIN CATCH` | Start the error-handling block |
| `ERROR_MESSAGE()` | Get the error message |
| `ERROR_NUMBER()` | Get the error number |
| `ERROR_LINE()` | Get the error line |
| `ERROR_PROCEDURE()` | Get the procedure or trigger name |
| `ERROR_SEVERITY()` | Get the error severity |
| `THROW` | Raise or rethrow an error |
| `XACT_STATE()` | Check transaction state |

## 19. Final Takeaway

Transactions help maintain database consistency by treating multiple SQL statements as one logical unit of work.

Exception Handling helps identify and manage errors during SQL execution.

By combining Transactions with TRY...CATCH, we can build safer and more reliable database operations.

