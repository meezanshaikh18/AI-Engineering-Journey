# Views in SQL Server

## 1. Introduction

A View is a virtual table based on the result of a SELECT statement.

It presents data from one or more underlying tables without normally storing a separate copy of that data.

## 2. Why Are Views Used?

- Simplify complex SQL queries.
- Present selected columns and rows.
- Restrict access to certain data.
- Reuse query logic.
- Provide a consistent interface to underlying tables.

## 3. Creating a View

Syntax:

```sql
CREATE VIEW ViewName
AS
SELECT column1, column2
FROM TableName;
```

Example:

```sql
CREATE VIEW EmployeeDetails
AS
SELECT EmployeeID, EmployeeName, Department
FROM Employees;
```

Retrieve data:

```sql
SELECT *
FROM EmployeeDetails;
```

## 4. View with WHERE Clause

```sql
CREATE VIEW ITEmployees
AS
SELECT EmployeeID, EmployeeName, Salary
FROM Employees
WHERE Department = 'IT';
```

Retrieve:

```sql
SELECT *
FROM ITEmployees;
```

## 5. View Using Multiple Tables

```sql
CREATE VIEW EmployeeDepartmentDetails
AS
SELECT
    E.EmployeeID,
    E.EmployeeName,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;
```

## 6. Altering a View

```sql
ALTER VIEW EmployeeDetails
AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM Employees;
```

SQL Server also supports:

```sql
CREATE OR ALTER VIEW EmployeeDetails
AS
SELECT EmployeeID, EmployeeName, Department
FROM Employees;
```

## 7. Deleting a View

```sql
DROP VIEW EmployeeDetails;
```

Or:

```sql
DROP VIEW IF EXISTS EmployeeDetails;
```

## 8. Types of Views

### A. Simple View

A view generally based on one table without complex calculations or grouping.

### B. Complex View

A view that may use multiple tables, joins, aggregate functions, grouping or expressions.

### C. Indexed View

A view with a unique clustered index created on it. SQL Server physically stores the indexed view's result and maintains it as underlying data changes.

Indexed views have specific SQL Server requirements and restrictions.

## 9. Indexed View Example

A simplified example:

```sql
CREATE VIEW dbo.DepartmentEmployeeCount
WITH SCHEMABINDING
AS
SELECT
    DepartmentID,
    COUNT_BIG(*) AS EmployeeCount
FROM dbo.Employees
GROUP BY DepartmentID;
```

Create the required unique clustered index:

```sql
CREATE UNIQUE CLUSTERED INDEX
IX_DepartmentEmployeeCount
ON dbo.DepartmentEmployeeCount(DepartmentID);
```

Note: The referenced table must meet the indexed-view requirements, including using two-part object names and satisfying schema binding and determinism restrictions. This example assumes `dbo.Employees` has a non-nullable `DepartmentID` and the necessary SQL Server settings are configured.

## 10. Limitations of Views

- Views have restrictions on DML operations.
- Complex views may not be directly updatable.
- A normal view does not independently store its query result.
- Indexed views require additional storage and maintenance.
- Changes to underlying tables can affect dependent views.

## 11. Important Points

- Views are created using CREATE VIEW.
- Views are queried using SELECT.
- Views can use joins, filters and expressions.
- A normal view stores its definition, not a separate copy of its result.
- Indexed views have a unique clustered index and physically maintain their results.

## 12. Common Mistakes

1. Assuming every view is directly updatable.
2. Forgetting schema binding requirements for indexed views.
3. Creating views with unnecessary SELECT *.
4. Dropping a view that other database objects depend on.
5. Assuming a view always improves query performance.

## 13. Key Takeaways

Views simplify data access and can provide a controlled interface to database tables. Indexed views are a specialized option for certain performance requirements.

## 14. Quick Revision

| Command | Purpose |
|---|---|
| CREATE VIEW | Create a view |
| SELECT | Retrieve view data |
| ALTER VIEW | Modify a view |
| DROP VIEW | Delete a view |
| WITH SCHEMABINDING | Bind view to referenced schema |
