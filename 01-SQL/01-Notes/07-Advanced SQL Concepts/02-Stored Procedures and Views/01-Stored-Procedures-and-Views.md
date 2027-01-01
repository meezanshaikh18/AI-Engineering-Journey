# Stored Procedures and Views in SQL Server

## 1. Introduction

Stored Procedures and Views are database objects in SQL Server that help organize, reuse and manage SQL queries.

Both are stored in the database, but they serve different purposes.

- **Stored Procedure:** A collection of SQL statements saved in the database that can be executed when required.
- **View:** A virtual table based on the result of a SQL query.

## 2. Why Are They Important?

They help to:

- Reuse SQL logic.
- Reduce repeated query writing.
- Organize database operations.
- Simplify complex queries.
- Improve maintainability.
- Control access to underlying database objects.

## 3. Stored Procedure vs View

| Feature | Stored Procedure | View |
|---|---|---|
| Purpose | Execute SQL operations | Present query results |
| Parameters | Supports parameters | Does not accept procedure-style parameters |
| DML operations | Can execute DML | Some views support DML |
| Return | Can return result sets and status codes | Presents a tabular result |
| Execution | Called using EXEC | Queried using SELECT |
| Stored in database | Yes | Yes |

## 4. Stored Procedure Example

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

## 5. View Example

```sql
CREATE VIEW EmployeeDetails
AS
SELECT EmployeeID, EmployeeName, Department
FROM Employees;
```

Retrieve:

```sql
SELECT *
FROM EmployeeDetails;
```

## 6. Important Points

- Stored procedures can contain multiple SQL statements.
- Views are based on SELECT queries.
- A view normally does not store its own copy of the underlying data.
- Both are database objects.
- Views can simplify access to complex queries.
- Stored procedures can accept input and output parameters.

## 7. Common Mistakes

1. Confusing a view with a physical table.
2. Forgetting to execute a stored procedure using EXEC.
3. Assuming views can accept parameters like stored procedures.
4. Creating objects without checking whether they already exist.
5. Using SELECT * in permanent database objects when explicit columns would be more maintainable.

## 8. Key Takeaways

- Stored procedures execute reusable SQL logic.
- Views present data through reusable queries.
- Both help organize database development.
- They have different purposes and capabilities.

## 9. Quick Revision

| Object | SQL command |
|---|---|
| Create Procedure | CREATE PROCEDURE |
| Execute Procedure | EXEC |
| Create View | CREATE VIEW |
| Read View | SELECT |
| Modify Procedure | ALTER PROCEDURE |
| Modify View | ALTER VIEW |
