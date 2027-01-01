# ORDER BY Clause in SQL Server

## 1. Introduction

ORDER BY is used to sort the rows returned by a SELECT statement.

It can sort records in ascending or descending order.

## 2. ASC – Ascending Order

ASC sorts values from smallest to largest or alphabetically from A to Z.

```sql
SELECT *
FROM Employees
ORDER BY Salary ASC;
```

ASC is the default sorting direction.

## 3. DESC – Descending Order

DESC sorts values from largest to smallest or alphabetically from Z to A.

```sql
SELECT *
FROM Employees
ORDER BY Salary DESC;
```

## 4. Sorting by Multiple Columns

```sql
SELECT *
FROM Employees
ORDER BY Department ASC, Salary DESC;
```

SQL Server sorts by Department first, then by Salary within each department.

## 5. ORDER BY with Column Alias

```sql
SELECT
    EmployeeName,
    Salary * 12 AS AnnualSalary
FROM Employees
ORDER BY AnnualSalary DESC;
```

## 6. TOP with ORDER BY

```sql
SELECT TOP 3 *
FROM Employees
ORDER BY Salary DESC;
```

Returns the three highest-paid employees.

TOP WITH TIES:

```sql
SELECT TOP 3 WITH TIES *
FROM Employees
ORDER BY Salary DESC;
```

This can return more than three rows if additional rows tie with the third row's salary.

## 7. Sorting NULL Values

In SQL Server:

- NULL values appear first in ascending order.
- NULL values appear last in descending order.

## 8. Important Points

- ORDER BY sorts result rows.
- ASC means ascending.
- DESC means descending.
- ASC is the default.
- Multiple columns can be used.
- Add a unique tie-breaker when deterministic ordering is required.

## 9. Common Mistakes

1. Forgetting ASC or DESC when the intended direction matters.
2. Assuming sorting changes the stored order of the table.
3. Ignoring duplicate values when stable ordering is needed.
4. Using ORDER BY without considering performance on large datasets.

## 10. Quick Revision

| Keyword | Meaning |
|---|---|
| ORDER BY | Sort result |
| ASC | Ascending |
| DESC | Descending |
| TOP | Limit returned rows |
| WITH TIES | Include rows tied at the TOP boundary |
