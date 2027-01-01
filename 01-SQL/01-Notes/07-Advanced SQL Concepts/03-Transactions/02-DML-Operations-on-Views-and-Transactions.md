# DML Operations on Views and Transactions in SQL Server

## 1. Introduction

DML stands for Data Manipulation Language.

DML operations are used to insert, update and delete data in database tables.

The main DML operations are:

- INSERT
- UPDATE
- DELETE

SQL Server allows certain views to support DML operations, subject to specific restrictions.

## 2. DML Operations on Views

A view can be updatable when SQL Server can correctly map the modification to its underlying table.

Simple views are often updatable.

Views involving grouping, aggregate functions, DISTINCT, UNION and certain joins or expressions are generally not directly updatable.

## 3. INSERT Operation on a View

Example:

```sql
CREATE VIEW EmployeeBasicDetails
AS
SELECT EmployeeID, EmployeeName, Department
FROM Employees;
```

Insert:

```sql
INSERT INTO EmployeeBasicDetails
(EmployeeID, EmployeeName, Department)
VALUES
(101, 'Amit', 'IT');
```

The inserted row is added to the underlying Employees table.

## 4. UPDATE Operation on a View

```sql
UPDATE EmployeeBasicDetails
SET Department = 'Finance'
WHERE EmployeeID = 101;
```

The corresponding underlying table row is updated.

## 5. DELETE Operation on a View

```sql
DELETE FROM EmployeeBasicDetails
WHERE EmployeeID = 101;
```

The corresponding underlying table row is deleted.

## 6. WITH CHECK OPTION

WITH CHECK OPTION ensures that INSERT and UPDATE operations performed through a view cannot create rows that fall outside the view's filtering condition.

Example:

```sql
CREATE VIEW ITEmployees
AS
SELECT EmployeeID, EmployeeName, Department
FROM Employees
WHERE Department = 'IT'
WITH CHECK OPTION;
```

Attempting to insert a row with Department = 'HR' through this view will fail.

## 7. Views with Multiple Tables

A view based on multiple tables may be updatable in some limited circumstances, but DML through join views has additional restrictions.

For example, SQL Server does not generally allow one statement to modify multiple underlying base tables through a joined view.

An INSTEAD OF trigger can be used to implement custom DML behaviour for a view when needed.

## 8. Transactions with DML Operations

Transactions can group DML operations together.

Example:

```sql
BEGIN TRANSACTION;

UPDATE Employees
SET Salary = Salary + 1000
WHERE EmployeeID = 1;

UPDATE Employees
SET Salary = Salary + 1000
WHERE EmployeeID = 2;

COMMIT TRANSACTION;
```

Both updates are committed together.

## 9. Rollback with DML

```sql
BEGIN TRANSACTION;

DELETE FROM Employees
WHERE EmployeeID = 1;

ROLLBACK TRANSACTION;
```

The delete is undone.

## 10. Combining Views and Transactions

```sql
BEGIN TRANSACTION;

UPDATE EmployeeBasicDetails
SET Department = 'HR'
WHERE EmployeeID = 101;

SELECT *
FROM EmployeeBasicDetails
WHERE EmployeeID = 101;

ROLLBACK TRANSACTION;
```

The view update is rolled back because it modifies the underlying table within the transaction.

## 11. INSTEAD OF Triggers

An INSTEAD OF trigger executes in place of the attempted INSERT, UPDATE or DELETE operation.

It can be defined on a view to implement custom modification logic.

Example:

```sql
CREATE TRIGGER trg_EmployeeView_Insert
ON EmployeeBasicDetails
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO Employees
    (EmployeeID, EmployeeName, Department)
    SELECT EmployeeID, EmployeeName, Department
    FROM inserted;
END;
```

This example assumes the base table accepts those columns and does not have additional required columns without defaults.

## 12. Important Points

- DML means INSERT, UPDATE and DELETE.
- Simple views may support DML.
- Complex views may not be directly updatable.
- WITH CHECK OPTION enforces the view's filtering condition for modifications through that view.
- Transactions can group view modifications.
- INSTEAD OF triggers can implement custom DML logic.

## 13. Common Mistakes

1. Assuming every view supports INSERT, UPDATE and DELETE.
2. Forgetting that a view's DML affects its underlying table.
3. Ignoring required columns in the underlying table.
4. Forgetting WITH CHECK OPTION when view filter enforcement is required.
5. Assuming rollback applies only to direct table operations.

## 14. Key Takeaways

DML operations can be performed through suitable views. Transactions provide a way to manage those modifications safely and consistently.

## 15. Quick Revision

| Concept | Purpose |
|---|---|
| INSERT | Add records |
| UPDATE | Modify records |
| DELETE | Remove records |
| WITH CHECK OPTION | Enforce view filtering |
| INSTEAD OF Trigger | Custom view DML behaviour |
| COMMIT | Save modifications |
| ROLLBACK | Undo uncommitted modifications |
