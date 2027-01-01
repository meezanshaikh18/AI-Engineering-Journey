# Transactions and Types of Transactions in SQL Server

## 1. Introduction

A Transaction is a logical unit of work consisting of one or more SQL statements.

A transaction ensures that related database operations are handled as a single unit.

For example, transferring money between two accounts requires:
1. Deducting money from the sender.
2. Adding money to the receiver.

Both operations should succeed together or be rolled back together.

## 2. ACID Properties

Transactions follow four important ACID properties.

### A. Atomicity

All operations in a transaction succeed together or are rolled back.

### B. Consistency

A transaction should preserve database rules and constraints.

### C. Isolation

Concurrent transactions should not interfere in ways that violate the selected isolation level.

### D. Durability

Once a transaction commits, its changes are durable, subject to the database's recovery guarantees.

## 3. Transaction Commands

### BEGIN TRANSACTION

Starts a transaction.

```sql
BEGIN TRANSACTION;
```

### COMMIT TRANSACTION

Permanently commits the transaction's changes.

```sql
COMMIT TRANSACTION;
```

### ROLLBACK TRANSACTION

Undoes uncommitted changes.

```sql
ROLLBACK TRANSACTION;
```

### SAVE TRANSACTION

Creates a savepoint within a transaction.

```sql
SAVE TRANSACTION SavePointName;
```

Roll back to the savepoint:

```sql
ROLLBACK TRANSACTION SavePointName;
```

## 4. Basic Transaction Example

```sql
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 5000
WHERE EmployeeID = 1;

COMMIT TRANSACTION;
```

The salary update is committed.

## 5. Rollback Example

```sql
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 5000
WHERE EmployeeID = 1;

ROLLBACK TRANSACTION;
```

The update is undone.

## 6. Types and Transaction Modes

SQL Server supports different ways of controlling transactions.

### A. Autocommit Transactions

Autocommit is the default transaction mode.

Each individual statement is treated as a transaction and is committed automatically when successful.

```sql
UPDATE Employees
SET Salary = Salary + 1000
WHERE EmployeeID = 1;
```

### B. Explicit Transactions

The developer manually starts and ends the transaction.

```sql
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 1000
WHERE EmployeeID = 1;

COMMIT TRANSACTION;
```

### C. Implicit Transactions

SQL Server automatically starts a transaction when certain statements are executed, but the developer must explicitly commit or roll back it.

Enable:

```sql
SET IMPLICIT_TRANSACTIONS ON;
```

Disable:

```sql
SET IMPLICIT_TRANSACTIONS OFF;
```

### D. Distributed Transactions

A distributed transaction coordinates operations across multiple resource managers or databases.

SQL Server can use Microsoft Distributed Transaction Coordinator (MSDTC) to coordinate supported distributed transactions.

## 7. Transaction Isolation Levels

Isolation levels control how concurrent transactions interact.

### READ UNCOMMITTED

Allows reading uncommitted changes from other transactions. Dirty reads are possible.

### READ COMMITTED

Prevents dirty reads. This is the default isolation level in SQL Server.

### REPEATABLE READ

Prevents other transactions from modifying rows already read by the current transaction until it finishes.

### SERIALIZABLE

Provides the strongest standard isolation level among these four, using range locks where necessary to prevent phantom rows.

### SNAPSHOT

Uses row versions to provide a transaction-level consistent view of data.

## 8. Checking Transaction State

SQL Server provides XACT_STATE():

| Value | Meaning |
|---|---|
| 1 | Active transaction that can be committed |
| 0 | No active transaction |
| -1 | Active but uncommittable transaction |

Example:

```sql
BEGIN TRANSACTION;

SELECT XACT_STATE() AS TransactionState;

ROLLBACK TRANSACTION;
```

## 9. Important Points

- BEGIN TRANSACTION starts an explicit transaction.
- COMMIT saves transaction changes.
- ROLLBACK undoes uncommitted changes.
- SAVE TRANSACTION creates a savepoint.
- SQL Server uses autocommit by default.
- Isolation levels control concurrent data access.
- Nested BEGIN TRANSACTION statements do not create independently manageable nested transactions.

## 10. Common Mistakes

1. Forgetting to commit or roll back an explicit transaction.
2. Assuming a savepoint can be committed independently.
3. Assuming nested transactions can independently commit.
4. Not considering concurrent transaction behaviour.
5. Leaving transactions open for too long.

## 11. Key Takeaways

Transactions help preserve data integrity by grouping related operations into a single logical unit.

ACID properties, transaction modes and isolation levels are essential to understanding SQL Server transaction management.

## 12. Quick Revision

| Concept | Meaning |
|---|---|
| ACID | Atomicity, Consistency, Isolation, Durability |
| BEGIN | Start transaction |
| COMMIT | Save changes |
| ROLLBACK | Undo uncommitted changes |
| SAVE TRANSACTION | Create savepoint |
| Autocommit | Automatic transaction completion |
| Explicit | Manually controlled transaction |
| Implicit | Automatically started, manually completed |
| Distributed | Coordinates multiple resource managers |
