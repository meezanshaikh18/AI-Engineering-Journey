# HAVING Clause in SQL Server

## 1. Introduction

HAVING is used to filter groups created by GROUP BY.

It is commonly used with aggregate functions to filter grouped results.

## 2. Basic Syntax

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name
HAVING condition;
```

## 3. HAVING with COUNT

```sql
SELECT
    Department,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;
```

Returns departments having more than two employees.

## 4. HAVING with AVG

```sql
SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 40000;
```

## 5. HAVING with SUM

```sql
SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department
HAVING SUM(Salary) > 100000;
```

## 6. WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters groups |
| Applied before grouping | Applied after grouping |
| Does not normally allow aggregate conditions | Commonly allows aggregate conditions |

## 7. Using WHERE and HAVING Together

```sql
SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
WHERE Salary > 20000
GROUP BY Department
HAVING AVG(Salary) > 40000;
```

Here:

1. WHERE removes employees whose salary is 20,000 or less.
2. GROUP BY groups the remaining employees by department.
3. AVG calculates each department's average salary.
4. HAVING keeps groups whose average is above 40,000.

## 8. HAVING Without GROUP BY

HAVING can also be used without an explicit GROUP BY.

In that case, the query treats the filtered input as one group.

Example:

```sql
SELECT COUNT(*) AS TotalEmployees
FROM Employees
HAVING COUNT(*) > 5;
```

## 9. Important Points

- HAVING filters groups.
- HAVING is often used with GROUP BY.
- Aggregate functions are commonly used in HAVING.
- WHERE filters rows before grouping.
- HAVING can be used without an explicit GROUP BY.

## 10. Common Mistakes

1. Using HAVING when WHERE is more appropriate.
2. Confusing row filtering and group filtering.
3. Forgetting GROUP BY when selecting non-aggregated columns.
4. Misunderstanding the effect of WHERE before aggregation.

## 11. Quick Revision

| Clause | Purpose |
|---|---|
| WHERE | Filter rows |
| GROUP BY | Create groups |
| HAVING | Filter groups |
| ORDER BY | Sort results |
