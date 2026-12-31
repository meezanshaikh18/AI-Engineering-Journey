

# SQL — Views and Stored Procedures

## 1. Introduction

In SQL Server, Views and Stored Procedures are database objects used to simplify database operations, improve code organisation, and make working with data easier.

- **Views** help us retrieve data from one or more tables using a saved SQL query.
- **Stored Procedures** allow us to save and execute SQL statements whenever required.

Both are useful for organising and reusing SQL code.

## 2. What is a View?

A View is a virtual table based on the result of a SQL query.

It does not normally store the actual data itself. Instead, it stores the query definition and retrieves data from the underlying tables when the View is queried.

### Why Do We Use Views?

- To simplify complex SQL queries.
- To display selected columns from a table.
- To restrict access to specific columns or rows.
- To reuse frequently written queries.
- To organise data from multiple tables.

### Syntax

```sql
CREATE VIEW view_name AS
SELECT column1, column2
FROM table_name;
```

### Example

```sql
CREATE VIEW EmployeeView AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM JoinEmployees;
```

**Explanation:**

- `CREATE VIEW` creates a new View.
- `EmployeeView` is the name of the View.
- `SELECT` specifies the columns to display.
- `FROM JoinEmployees` specifies the source table.

### Retrieve Data from a View

After creating a View, we can retrieve its records using a normal SELECT statement.

```sql
SELECT *
FROM EmployeeView;
```

**Expected Output:**

The result displays EmployeeID, EmployeeName, and Salary from the JoinEmployees table.

## 3. Creating a View with a WHERE Condition

A View can also include a WHERE condition to display only records that match a specific condition.

### Example

```sql
CREATE VIEW HighSalaryEmployees AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary
FROM JoinEmployees
WHERE Salary > 40000;
```

**Explanation:**

This View displays only employees whose salary is greater than 40000.

To retrieve the records:

```sql
SELECT *
FROM HighSalaryEmployees;
```

## 4. Updating and Deleting Views

### Alter an Existing View

The `ALTER VIEW` statement modifies an existing View definition.

```sql
ALTER VIEW EmployeeView AS
SELECT
    EmployeeID,
    EmployeeName,
    Salary,
    DepartmentID
FROM JoinEmployees;
```

**Explanation:**

This modifies the existing EmployeeView to include the DepartmentID column.

### Delete a View

The `DROP VIEW` statement permanently removes a View definition from the database.

```sql
DROP VIEW EmployeeView;
```

**Important:** Dropping a View does not delete the data from its underlying table.

## 5. What is a Stored Procedure?

A Stored Procedure is a saved collection of one or more SQL statements stored in the database.

It can be executed whenever required.

Stored Procedures can accept parameters, perform operations, retrieve records, and return results.

### Why Do We Use Stored Procedures?

- To reuse SQL code.
- To reduce repeated query writing.
- To organise database operations.
- To accept input values through parameters.
- To perform multiple SQL operations together.
- To manage permissions and database access.

## 6. Creating a Stored Procedure Without Parameters

A Stored Procedure without parameters does not require any input value when executed.

It performs the SQL statements defined inside it.

### Syntax

```sql
CREATE PROCEDURE procedure_name
AS
BEGIN
    SQL statements;
END;
```

### Example

```sql
CREATE PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT *
    FROM JoinEmployees;
END;
```

**Explanation:**

- `CREATE PROCEDURE` creates a new Stored Procedure.
- `GetAllEmployees` is the procedure name.
- `AS` begins the procedure definition.
- `BEGIN` and `END` contain the SQL statements.
- The SELECT statement retrieves all employee records.

### Execute a Stored Procedure

Use `EXEC` or `EXECUTE` to run a Stored Procedure.

```sql
EXEC GetAllEmployees;
```

**Expected Output:**

All records from the JoinEmployees table are displayed.

## 7. Altering and Deleting Stored Procedures

### Alter an Existing Stored Procedure

The `ALTER PROCEDURE` statement modifies an existing Stored Procedure.

```sql
ALTER PROCEDURE GetAllEmployees
AS
BEGIN
    SELECT
        EmployeeID,
        EmployeeName,
        Salary
    FROM JoinEmployees;
END;
```

### Delete a Stored Procedure

The `DROP PROCEDURE` statement removes a Stored Procedure from the database.

```sql
DROP PROCEDURE GetAllEmployees;
```

**Important:** Dropping a Stored Procedure removes its definition, not the underlying table data.

## 8. Stored Procedures with Parameters

A Stored Procedure with parameters accepts input values when it is executed.

These values allow the same procedure to work with different inputs.

### Syntax

```sql
CREATE PROCEDURE procedure_name
    @parameter_name datatype
AS
BEGIN
    SQL statements;
END;
```

### Example

```sql
CREATE PROCEDURE GetEmployeeByID
    @EmployeeID INT
AS
BEGIN
    SELECT *
    FROM JoinEmployees
    WHERE EmployeeID = @EmployeeID;
END;
```

**Explanation:**

- `GetEmployeeByID` is the procedure name.
- `@EmployeeID` is an input parameter.
- `INT` specifies the parameter's data type.
- The WHERE condition retrieves the employee matching the supplied ID.

### Execute the Stored Procedure with a Parameter

```sql
EXEC GetEmployeeByID @EmployeeID = 1;
```

**Expected Output:**

The query displays the employee whose EmployeeID is 1.

### Execute with a Different Parameter

```sql
EXEC GetEmployeeByID @EmployeeID = 3;
```

The same Stored Procedure now retrieves the employee whose EmployeeID is 3.

## 9. Stored Procedures with Multiple Parameters

A Stored Procedure can accept more than one parameter.

### Example

```sql
CREATE PROCEDURE GetEmployeesBySalary
    @MinSalary DECIMAL(10,2),
    @MaxSalary DECIMAL(10,2)
AS
BEGIN
    SELECT *
    FROM JoinEmployees
    WHERE Salary BETWEEN @MinSalary AND @MaxSalary;
END;
```

**Explanation:**

- `@MinSalary` represents the minimum salary.
- `@MaxSalary` represents the maximum salary.
- `BETWEEN` filters employees whose salary falls within the supplied range.

### Execute the Stored Procedure

```sql
EXEC GetEmployeesBySalary
    @MinSalary = 35000,
    @MaxSalary = 50000;
```

**Expected Output:**

Employees earning between 35000 and 50000 are displayed, including both boundary values.

## 10. Stored Procedures with Default Parameter Values

SQL Server allows parameters to have default values.

If the caller does not provide a value for a parameter, its default value is used.

### Example

```sql
CREATE PROCEDURE GetEmployeesByCity
    @City VARCHAR(50) = 'Mumbai'
AS
BEGIN
    SELECT *
    FROM JoinEmployees
    WHERE City = @City;
END;
```

### Execute Without Providing a Parameter

```sql
EXEC GetEmployeesByCity;
```

This retrieves employees from Mumbai.

### Execute with a Different Parameter

```sql
EXEC GetEmployeesByCity @City = 'Pune';
```

This retrieves employees from Pune instead.

## 11. Difference Between Views and Stored Procedures

| Views | Stored Procedures |
|---|---|
| A View is a virtual table based on a query. | A Stored Procedure is a saved collection of SQL statements. |
| Primarily used to retrieve and present data. | Can retrieve, insert, update, and delete data. |
| Created using `CREATE VIEW`. | Created using `CREATE PROCEDURE`. |
| Queried using `SELECT`. | Executed using `EXEC` or `EXECUTE`. |
| Cannot accept input parameters directly. | Can accept input parameters. |
| Does not normally store the underlying data. | Stores the procedure definition, not the result data by default. |

## 12. Important Points to Remember

1. A View is a virtual table based on a SQL query.
2. Views simplify complex queries and provide controlled access to data.
3. `CREATE VIEW` creates a View.
4. `ALTER VIEW` modifies an existing View.
5. `DROP VIEW` removes a View definition.
6. A Stored Procedure is a saved collection of SQL statements.
7. `CREATE PROCEDURE` creates a Stored Procedure.
8. `EXEC` or `EXECUTE` runs a Stored Procedure.
9. Stored Procedures can be created with or without parameters.
10. Parameters allow procedures to accept different input values.
11. Default parameter values are used when an optional parameter is omitted.
12. `ALTER PROCEDURE` modifies an existing Stored Procedure.
13. `DROP PROCEDURE` removes a Stored Procedure definition.

## 13. Common Mistakes

- Forgetting to specify the View or Stored Procedure name.
- Using `CREATE VIEW` when a View with the same name already exists.
- Forgetting to use `AS` in a View or Stored Procedure definition.
- Forgetting `BEGIN` and `END` when writing a multi-statement procedure.
- Passing a parameter with an incompatible data type.
- Forgetting to use `@` before parameter names.
- Executing a Stored Procedure without supplying a required parameter.
- Confusing `SELECT` with `EXEC` when retrieving data from a View or executing a procedure.
- Trying to use `ALTER` on an object that does not exist.

## 14. Quick Revision

| SQL Statement | Purpose |
|---|---|
| `CREATE VIEW` | Create a View |
| `SELECT * FROM ViewName` | Retrieve data from a View |
| `ALTER VIEW` | Modify an existing View |
| `DROP VIEW` | Delete a View definition |
| `CREATE PROCEDURE` | Create a Stored Procedure |
| `EXEC ProcedureName` | Execute a Stored Procedure |
| `ALTER PROCEDURE` | Modify an existing Stored Procedure |
| `DROP PROCEDURE` | Delete a Stored Procedure |
| `@ParameterName` | Declare or reference a procedure parameter |

## 15. Final Takeaway

Views simplify how we retrieve and present data, while Stored Procedures allow us to save and reuse SQL operations.

Stored Procedures can be implemented with or without parameters, making them useful for handling different database operations efficiently.

