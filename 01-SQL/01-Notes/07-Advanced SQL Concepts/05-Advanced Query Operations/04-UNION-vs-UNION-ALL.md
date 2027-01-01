# UNION vs UNION ALL in SQL Server

## 1. Introduction

UNION and UNION ALL are set operators used to combine the results of two or more SELECT statements.

They combine result sets vertically, adding rows from one query to another.

## 2. UNION

UNION combines result sets and removes duplicate rows.

Syntax:

```sql
SELECT column1, column2
FROM Table1

UNION

SELECT column1, column2
FROM Table2;
```

Example:

```sql
SELECT City
FROM Employees

UNION

SELECT City
FROM Customers;
```

Duplicate city values are removed.

## 3. UNION ALL

UNION ALL combines result sets without removing duplicate rows.

Example:

```sql
SELECT City
FROM Employees

UNION ALL

SELECT City
FROM Customers;
```

Duplicate city values are retained.

## 4. Requirements for UNION and UNION ALL

The SELECT statements must:

1. Return the same number of columns.
2. Return columns in the same logical order.
3. Have compatible data types in corresponding positions.

Column names in the combined result are generally taken from the first SELECT statement.

## 5. UNION vs UNION ALL

| Feature | UNION | UNION ALL |
|---|---|---|
| Combines results | Yes | Yes |
| Removes duplicates | Yes | No |
| Duplicate rows | Removed | Retained |
| Processing | Usually requires duplicate elimination | Avoids duplicate elimination |
| Performance | Can require additional work | Often faster |

## 6. Example with Different Tables

```sql
SELECT EmployeeName AS PersonName
FROM Employees

UNION

SELECT CustomerName
FROM Customers;
```

UNION combines both sets of names and removes duplicate result rows.

## 7. ORDER BY with UNION

ORDER BY is generally placed at the end of the combined query.

```sql
SELECT City
FROM Employees

UNION

SELECT City
FROM Customers

ORDER BY City ASC;
```

## 8. Using UNION ALL with ORDER BY

```sql
SELECT City
FROM Employees

UNION ALL

SELECT City
FROM Customers

ORDER BY City ASC;
```

## 9. Important Points

- UNION removes duplicate result rows.
- UNION ALL retains duplicates.
- Corresponding columns must have compatible data types.
- Column counts must match.
- ORDER BY is placed after the combined result.
- Use UNION ALL when duplicate elimination is not required.

## 10. Common Mistakes

1. Combining SELECT statements with different column counts.
2. Combining incompatible data types.
3. Assuming UNION ALL removes duplicates.
4. Placing ORDER BY inside individual SELECT statements without an appropriate reason or syntax.
5. Assuming UNION removes duplicates based on only one column; it compares the complete selected row.

## 11. Key Takeaways

UNION and UNION ALL combine query results. The key difference is duplicate handling.

## 12. Quick Revision

| Operator | Duplicate handling |
|---|---|
| UNION | Removes duplicates |
| UNION ALL | Keeps duplicates |
