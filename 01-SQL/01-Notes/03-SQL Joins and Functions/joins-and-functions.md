# SQL – Joins and Functions

## 1. Introduction

In SQL, Joins and Functions are important concepts used to retrieve, combine, and manipulate data stored in relational databases.

- **Joins:** Combine records from two or more tables based on a related column.
- **Functions:** Perform operations on values and return a result.

---

# PART 1: SQL JOINS

## 2. What are SQL Joins?

A JOIN is used to combine rows from two or more tables using a related column between them.

For example, consider two tables:

### Employees Table

| EmployeeID | EmployeeName | DepartmentID |
|---|---|---|
| 1 | Amit | 101 |
| 2 | Priya | 102 |
| 3 | Rahul | 103 |
| 4 | Sneha | 104 |

### Departments Table

| DepartmentID | DepartmentName |
|---|---|
| 101 | IT |
| 102 | HR |
| 103 | Finance |
| 105 | Marketing |

The common column is `DepartmentID`.

## 3. Types of SQL Joins

The main types of joins are:

1. INNER JOIN
2. LEFT JOIN (LEFT OUTER JOIN)
3. RIGHT JOIN (RIGHT OUTER JOIN)
4. FULL OUTER JOIN
5. CROSS JOIN
6. SELF JOIN

## 3.1 INNER JOIN

An INNER JOIN returns only the records that have matching values in both tables.

### Syntax

```sql
SELECT columns
FROM Table1
INNER JOIN Table2
ON Table1.common_column = Table2.common_column;
```

### Example

```sql
SELECT
    Employees.EmployeeName,
    Departments.DepartmentName
FROM Employees
INNER JOIN Departments
ON Employees.DepartmentID = Departments.DepartmentID;
```

### Expected Output

| EmployeeName | DepartmentName |
|---|---|
| Amit | IT |
| Priya | HR |
| Rahul | Finance |

**Key point:** Only matching records from both tables are returned.

## 3.2 LEFT JOIN

A LEFT JOIN returns all records from the left table and matching records from the right table.

If there is no match, SQL Server returns NULL for the right table's columns.

### Syntax

```sql
SELECT columns
FROM Table1
LEFT JOIN Table2
ON Table1.common_column = Table2.common_column;
```

### Example

```sql
SELECT
    Employees.EmployeeName,
    Departments.DepartmentName
FROM Employees
LEFT JOIN Departments
ON Employees.DepartmentID = Departments.DepartmentID;
```

### Expected Output

| EmployeeName | DepartmentName |
|---|---|
| Amit | IT |
| Priya | HR |
| Rahul | Finance |
| Sneha | NULL |

**Key point:** All employees are returned, even if their department does not exist in the Departments table.

## 3.3 RIGHT JOIN

A RIGHT JOIN returns all records from the right table and matching records from the left table.

If there is no match, SQL Server returns NULL for the left table's columns.

### Example

```sql
SELECT
    Employees.EmployeeName,
    Departments.DepartmentName
FROM Employees
RIGHT JOIN Departments
ON Employees.DepartmentID = Departments.DepartmentID;
```

### Expected Output

| EmployeeName | DepartmentName |
|---|---|
| Amit | IT |
| Priya | HR |
| Rahul | Finance |
| NULL | Marketing |

**Key point:** All departments are returned, even if no employee belongs to them.

## 3.4 FULL OUTER JOIN

A FULL OUTER JOIN returns:

- All matching records from both tables.
- Unmatched records from the left table.
- Unmatched records from the right table.

### Example

```sql
SELECT
    Employees.EmployeeName,
    Departments.DepartmentName
FROM Employees
FULL OUTER JOIN Departments
ON Employees.DepartmentID = Departments.DepartmentID;
```

### Expected Output

| EmployeeName | DepartmentName |
|---|---|
| Amit | IT |
| Priya | HR |
| Rahul | Finance |
| Sneha | NULL |
| NULL | Marketing |

**Key point:** All records from both tables are returned.

## 3.5 CROSS JOIN

A CROSS JOIN returns the Cartesian product of two tables.

Every row from the first table is combined with every row from the second table.

### Syntax

```sql
SELECT columns
FROM Table1
CROSS JOIN Table2;
```

### Example

```sql
SELECT
    Employees.EmployeeName,
    Departments.DepartmentName
FROM Employees
CROSS JOIN Departments;
```

If the first table contains 4 records and the second contains 4 records:

Total rows = 4 × 4 = 16.

**Key point:** CROSS JOIN does not require an ON condition.

## 3.6 SELF JOIN

A SELF JOIN joins a table with itself.

It is useful when records in the same table are related to one another.

### Example

Suppose an Employees table has:

| EmployeeID | EmployeeName | ManagerID |
|---|---|---|
| 1 | Amit | NULL |
| 2 | Priya | 1 |
| 3 | Rahul | 1 |
| 4 | Sneha | 2 |

### SQL Query

```sql
SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmployeeID;
```

**Key point:** Table aliases allow the same table to be used in two roles.

---

# PART 2: SQL FUNCTIONS

## 4. What are SQL Functions?

SQL Functions are predefined operations that accept input values, perform a task, and return a result.

Functions help us:
- Perform calculations.
- Manipulate text.
- Work with dates.
- Handle NULL values.
- Summarize data.

## 5. Types of SQL Functions

Common SQL function categories:

1. String Functions
2. Numeric Functions
3. Date and Time Functions
4. Aggregate Functions
5. Conversion Functions
6. NULL Handling Functions

## 5.1 String Functions

String functions are used to manipulate character or text data.

### UPPER()

Converts text into uppercase.

```sql
SELECT UPPER('hello world') AS Result;
```

Output: `HELLO WORLD`

### LOWER()

Converts text into lowercase.

```sql
SELECT LOWER('HELLO WORLD') AS Result;
```

Output: `hello world`

### LEN()

Returns the number of characters in a string, excluding trailing spaces.

```sql
SELECT LEN('SQL Server') AS Result;
```

Output: `10`

### SUBSTRING()

Extracts a portion of a string.

```sql
SELECT SUBSTRING('DATABASE', 1, 4) AS Result;
```

Output: `DATA`

### LTRIM()

Removes spaces from the beginning of a string.

```sql
SELECT LTRIM('   SQL') AS Result;
```

Output: `SQL`

### RTRIM()

Removes spaces from the end of a string.

```sql
SELECT RTRIM('SQL   ') AS Result;
```

Output: `SQL`

### REPLACE()

Replaces specified text with another value.

```sql
SELECT REPLACE('SQL is easy', 'easy', 'powerful') AS Result;
```

Output: `SQL is powerful`

### CONCAT()

Combines two or more strings.

```sql
SELECT CONCAT('SQL', ' ', 'Server') AS Result;
```

Output: `SQL Server`

## 5.2 Numeric Functions

Numeric functions perform mathematical operations.

### ABS()

Returns the absolute value of a number.

```sql
SELECT ABS(-25) AS Result;
```

Output: `25`

### ROUND()

Rounds a number to the specified decimal places.

```sql
SELECT ROUND(125.678, 2) AS Result;
```

Output: `125.68`

### CEILING()

Returns the smallest integer greater than or equal to a number.

```sql
SELECT CEILING(12.3) AS Result;
```

Output: `13`

### FLOOR()

Returns the largest integer less than or equal to a number.

```sql
SELECT FLOOR(12.9) AS Result;
```

Output: `12`

### POWER()

Returns a number raised to a specified power.

```sql
SELECT POWER(2, 3) AS Result;
```

Output: `8`

### SQRT()

Returns the square root of a number.

```sql
SELECT SQRT(25) AS Result;
```

Output: `5`

## 5.3 Date and Time Functions

Date and time functions work with date and time values.

### GETDATE()

Returns the current database system date and time.

```sql
SELECT GETDATE() AS CurrentDateTime;
```

### SYSDATETIME()

Returns the current system date and time with greater fractional-second precision.

```sql
SELECT SYSDATETIME() AS CurrentDateTime;
```

### YEAR()

Extracts the year from a date.

```sql
SELECT YEAR('2026-12-31') AS Result;
```

Output: `2026`

### MONTH()

Extracts the month from a date.

```sql
SELECT MONTH('2026-12-31') AS Result;
```

Output: `12`

### DAY()

Extracts the day from a date.

```sql
SELECT DAY('2026-12-31') AS Result;
```

Output: `31`

### DATEADD()

Adds a specified time interval to a date.

```sql
SELECT DATEADD(DAY, 7, '2026-12-31') AS Result;
```

### DATEDIFF()

Returns the difference between two dates in the specified unit.

```sql
SELECT DATEDIFF(DAY, '2026-12-01', '2026-12-31') AS Result;
```

Output: `30`

## 5.4 Aggregate Functions

Aggregate functions perform calculations on a set of rows and return a single result per group.

### COUNT()

Counts rows.

```sql
SELECT COUNT(*) AS TotalEmployees
FROM Employees;
```

### SUM()

Returns the total of numeric values.

```sql
SELECT SUM(Salary) AS TotalSalary
FROM Employees;
```

### AVG()

Returns the average of numeric values.

```sql
SELECT AVG(Salary) AS AverageSalary
FROM Employees;
```

### MAX()

Returns the highest value.

```sql
SELECT MAX(Salary) AS HighestSalary
FROM Employees;
```

### MIN()

Returns the lowest value.

```sql
SELECT MIN(Salary) AS LowestSalary
FROM Employees;
```

**Important:** Except for COUNT(*), aggregate functions generally ignore NULL values.

## 5.5 Conversion Functions

Conversion functions change a value from one data type to another.

### CAST()

Converts an expression into a specified data type.

```sql
SELECT CAST(125.75 AS INT) AS Result;
```

Output: `125`

### CONVERT()

Converts an expression into a specified data type, with optional formatting styles.

```sql
SELECT CONVERT(VARCHAR(10), GETDATE(), 103) AS Result;
```

Returns the date in `dd/mm/yyyy` format.

## 5.6 NULL Handling Functions

These functions help manage NULL values.

### ISNULL()

Replaces NULL with a specified replacement value in SQL Server.

```sql
SELECT ISNULL(NULL, 0) AS Result;
```

Output: `0`

### COALESCE()

Returns the first non-NULL expression from a list.

```sql
SELECT COALESCE(NULL, NULL, 'SQL', 'Python') AS Result;
```

Output: `SQL`

---

# 6. Important Points to Remember

1. INNER JOIN returns matching records from both tables.
2. LEFT JOIN preserves all records from the left table.
3. RIGHT JOIN preserves all records from the right table.
4. FULL OUTER JOIN preserves records from both tables.
5. CROSS JOIN returns every possible combination of rows.
6. SELF JOIN joins a table with itself.
7. String functions manipulate text.
8. Numeric functions perform mathematical calculations.
9. Date functions manipulate or extract date information.
10. Aggregate functions summarize multiple rows.
11. CAST and CONVERT change data types.
12. ISNULL and COALESCE help handle NULL values.

# 7. Common Mistakes

- Forgetting the ON condition in joins that require it.
- Joining unrelated columns.
- Confusing LEFT JOIN with RIGHT JOIN.
- Using `=` instead of `IS NULL`.
- Forgetting that aggregate functions generally ignore NULL values.
- Confusing LEN() with functions from other SQL database systems.
- Using CROSS JOIN without understanding the number of resulting rows.

# 8. Quick Revision

| Concept | Purpose |
|---|---|
| INNER JOIN | Matching rows from both tables |
| LEFT JOIN | All left-table rows |
| RIGHT JOIN | All right-table rows |
| FULL OUTER JOIN | All rows from both tables |
| CROSS JOIN | All combinations |
| SELF JOIN | Table joined with itself |
| UPPER() | Uppercase text |
| LOWER() | Lowercase text |
| LEN() | String length |
| ROUND() | Round numbers |
| GETDATE() | Current date and time |
| DATEDIFF() | Difference between dates |
| COUNT() | Count rows |
| SUM() | Total |
| AVG() | Average |
| MAX() | Highest value |
| MIN() | Lowest value |
| CAST() | Convert data type |
| ISNULL() | Replace NULL |

**Final takeaway:** SQL Joins help combine information from multiple tables, while SQL Functions help manipulate, calculate, transform, and summarize data.