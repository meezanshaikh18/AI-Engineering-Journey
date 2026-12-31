

# SQL — Clauses and ORDER BY

## 1. Introduction

SQL clauses are keywords used to perform specific operations on data stored in a database.

They help retrieve, filter, group, sort and organise records.

One important SQL clause is `ORDER BY`, which is used to arrange records in ascending or descending order.

## 2. What is the ORDER BY Clause?

The `ORDER BY` clause is used to sort the records returned by a SQL query based on one or more columns.

It can sort records in:

- Ascending order (`ASC`)
- Descending order (`DESC`)

### Syntax

```sql
SELECT column1, column2
FROM table_name
ORDER BY column_name ASC | DESC;
```

**Note:** `ASC` and `DESC` are optional direction keywords. If neither is specified, SQL Server uses ascending order.

## 3. Ascending Order (ASC)

Ascending order arranges records from the smallest value to the largest value.

- Numbers: Smallest to largest.
- Text: Generally A to Z.
- Dates: Earliest to latest.

### Example

```sql
SELECT *
FROM JoinEmployees
ORDER BY Salary ASC;
```

**Explanation:**

- `ORDER BY` specifies the column used for sorting.
- `Salary` is the column being sorted.
- `ASC` arranges salaries from lowest to highest.

### Expected Output (Salary)

| EmployeeName | Salary |
|---|---:|
| Priya | 35000 |
| Arjun | 40000 |
| Amit | 45000 |
| Neha | 50000 |
| Rahul | 55000 |
| Sneha | 60000 |

**Important:** ASC is the default sorting order in SQL Server. Therefore, writing `ORDER BY Salary` is equivalent to `ORDER BY Salary ASC`.

## 4. Descending Order (DESC)

Descending order arranges records from the largest value to the smallest value.

- Numbers: Largest to smallest.
- Text: Generally Z to A.
- Dates: Latest to earliest.

### Example

```sql
SELECT *
FROM JoinEmployees
ORDER BY Salary DESC;
```

**Explanation:**

- `ORDER BY` specifies the sorting column.
- `Salary` is the column being sorted.
- `DESC` arranges salaries from highest to lowest.

### Expected Output (Salary)

| EmployeeName | Salary |
|---|---:|
| Sneha | 60000 |
| Rahul | 55000 |
| Neha | 50000 |
| Amit | 45000 |
| Arjun | 40000 |
| Priya | 35000 |

## 5. ORDER BY with Multiple Columns

SQL Server allows sorting using more than one column.

The first column is the primary sorting condition. The second column is used to sort records when the first column has equal values.

### Syntax

```sql
SELECT column1, column2
FROM table_name
ORDER BY column1 ASC, column2 DESC;
```

### Example

```sql
SELECT *
FROM JoinEmployees
ORDER BY DepartmentID ASC, Salary DESC;
```

**Explanation:**

1. First, employees are sorted by DepartmentID in ascending order.
2. Employees with the same DepartmentID are then sorted by Salary in descending order.

This is useful when you need to apply multiple sorting conditions.

## 6. ORDER BY with Column Alias

You can use a column alias in the `ORDER BY` clause.

A column alias gives a temporary name to a calculated column or an existing column in the query result.

### Example

```sql
SELECT
    EmployeeName,
    Salary * 12 AS AnnualSalary
FROM JoinEmployees
ORDER BY AnnualSalary DESC;
```

**Explanation:**

- `AnnualSalary` is an alias for `Salary * 12`.
- Records are sorted using the calculated annual salary.
- The highest annual salary appears first.

## 7. ORDER BY with TOP

In SQL Server, `TOP` can be used with `ORDER BY` to retrieve a specified number of sorted records.

### Example: Three Highest-Paid Employees

```sql
SELECT TOP 3
    EmployeeName,
    Salary
FROM JoinEmployees
ORDER BY Salary DESC;
```

**Explanation:**

- `TOP 3` returns only three records.
- `ORDER BY Salary DESC` sorts employees from highest to lowest salary.
- The result contains the three highest-paid employees.

### Example: Three Lowest-Paid Employees

```sql
SELECT TOP 3
    EmployeeName,
    Salary
FROM JoinEmployees
ORDER BY Salary ASC;
```

This returns the three employees with the lowest salaries.

**Important:** If multiple employees have the same salary at the cutoff, use `WITH TIES` if you want to include all employees sharing that salary.

```sql
SELECT TOP 3 WITH TIES
    EmployeeName,
    Salary
FROM JoinEmployees
ORDER BY Salary DESC;
```

## 8. ORDER BY with NULL Values

SQL Server treats `NULL` as the lowest value when sorting.

Therefore:

- In ascending order (`ASC`), NULL values appear first.
- In descending order (`DESC`), NULL values appear last.

### Example

```sql
SELECT
    EmployeeName,
    City
FROM JoinEmployees
ORDER BY City ASC;
```

**Explanation:**

Employees whose City value is NULL will appear before the non-NULL city values.

**Important:** NULL represents a missing or unknown value. It is not the same as zero or an empty string.

## 9. Sorting and Duplicate Values

When multiple records have the same value in the sorting column, SQL Server does not guarantee their relative order unless additional sorting conditions are specified.

### Example

```sql
SELECT *
FROM JoinEmployees
ORDER BY Salary DESC, EmployeeName ASC;
```

**Explanation:**

1. Employees are sorted by Salary from highest to lowest.
2. If two employees have the same salary, their names are sorted alphabetically.

Adding a second sorting column makes the output more predictable.

## 10. Logical Processing Order of SQL Queries

SQL Server logically processes query clauses in an order that is different from how they are written.

A simplified logical processing order is:

1. `FROM`
2. `WHERE`
3. `GROUP BY`
4. `HAVING`
5. `SELECT`
6. `DISTINCT`
7. `ORDER BY`
8. `TOP` (conceptually applied to the ordered result when used with ORDER BY)

**Why is this important?**

- SQL Server identifies the source tables first.
- It filters and groups records where required.
- It produces the selected result.
- It sorts the result using `ORDER BY`.

This also explains why a column alias defined in the SELECT list can generally be referenced in ORDER BY.

## 11. Important Points to Remember

1. `ORDER BY` sorts query results.
2. `ASC` means ascending order.
3. `DESC` means descending order.
4. `ASC` is the default sorting order.
5. Multiple columns can be used for sorting.
6. Sorting conditions are applied in the order in which columns are listed.
7. `ORDER BY` can use column names and valid column aliases.
8. `TOP` can be combined with `ORDER BY` to retrieve the highest or lowest records.
9. NULL values appear first in ascending order and last in descending order in SQL Server.
10. Records with equal sorting values need additional sorting columns for predictable ordering.

## 12. Common Mistakes

- Forgetting to write the column name after `ORDER BY`.
- Confusing `ASC` and `DESC`.
- Assuming the database always returns records in a particular order without `ORDER BY`.
- Forgetting that sorting by multiple columns follows the order in which the columns are listed.
- Expecting records with identical sorting values to always appear in the same relative order.
- Confusing NULL values with zero or empty strings.
- Using `TOP` without `ORDER BY` when a specific highest or lowest result is required.

## 13. Quick Revision

| SQL Syntax | Purpose |
|---|---|
| `ORDER BY Salary ASC` | Lowest to highest salary |
| `ORDER BY Salary DESC` | Highest to lowest salary |
| `ORDER BY EmployeeName ASC` | A to Z |
| `ORDER BY EmployeeName DESC` | Z to A |
| `ORDER BY DepartmentID, Salary DESC` | Sort by multiple columns |
| `SELECT TOP 3 ... ORDER BY Salary DESC` | Retrieve three highest salaries |
| `SELECT TOP 3 ... ORDER BY Salary ASC` | Retrieve three lowest salaries |
| `ORDER BY Salary DESC, EmployeeName ASC` | Sort by salary, then name |

## 14. Quick Revision — Key Takeaways

- `ORDER BY` is used to arrange records in a specific order.
- Use `ASC` for ascending and `DESC` for descending.
- You can sort using multiple columns.
- You can sort using calculated column aliases.
- Combine `TOP` with `ORDER BY` to retrieve the highest or lowest records.
- SQL Server sorts NULL values first in ascending order and last in descending order.
- Add additional sorting columns when predictable ordering is important.

**Final Takeaway:** The ORDER BY clause helps arrange SQL query results in a meaningful and predictable order using ASC or DESC.

