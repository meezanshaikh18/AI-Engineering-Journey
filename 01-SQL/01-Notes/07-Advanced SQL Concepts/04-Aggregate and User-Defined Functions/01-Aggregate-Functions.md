# Aggregate Functions in SQL Server

## 1. Introduction

Aggregate Functions perform calculations on a set of rows and return a single result for the set or for each group.

They are commonly used in reporting, analytics and data summarization.

## 2. Common Aggregate Functions

| Function | Purpose |
|---|---|
| COUNT() | Counts rows or non-NULL values |
| SUM() | Calculates total |
| AVG() | Calculates average |
| MIN() | Finds minimum |
| MAX() | Finds maximum |

## 3. COUNT()

Counts rows or non-NULL values.

Example:

```sql
SELECT COUNT(*) AS TotalEmployees
FROM Employees;
```

COUNT(column) ignores NULL values:

```sql
SELECT COUNT(City) AS EmployeesWithCity
FROM Employees;
```

COUNT(DISTINCT column) counts distinct non-NULL values:

```sql
SELECT COUNT(DISTINCT Department) AS DepartmentCount
FROM Employees;
```

## 4. SUM()

Calculates the total of numeric values.

```sql
SELECT SUM(Salary) AS TotalSalary
FROM Employees;
```

## 5. AVG()

Calculates the average of numeric values.

```sql
SELECT AVG(Salary) AS AverageSalary
FROM Employees;
```

AVG ignores NULL values.

## 6. MIN()

Returns the smallest value.

```sql
SELECT MIN(Salary) AS MinimumSalary
FROM Employees;
```

## 7. MAX()

Returns the largest value.

```sql
SELECT MAX(Salary) AS MaximumSalary
FROM Employees;
```

## 8. GROUP BY with Aggregate Functions

GROUP BY groups rows that have the same values in specified columns.

Example:

```sql
SELECT
    Department,
    COUNT(*) AS EmployeeCount,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;
```

This produces one result row per department.

## 9. HAVING with Aggregate Functions

HAVING filters groups after aggregation.

```sql
SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 40000;
```

Only departments with an average salary greater than 40,000 are returned.

## 10. WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters groups |
| Applied before grouping | Applied after grouping |
| Does not normally use aggregate conditions directly | Commonly uses aggregate conditions |

Example:

```sql
SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
WHERE Salary > 20000
GROUP BY Department
HAVING AVG(Salary) > 40000;
```

## 11. NULL Handling

Aggregate functions generally ignore NULL values, except COUNT(*), which counts rows.

Example:

```sql
SELECT
    COUNT(*) AS TotalRows,
    COUNT(Salary) AS SalaryValues,
    SUM(Salary) AS TotalSalary
FROM Employees;
```

## 12. Important Points

- COUNT(*) counts rows.
- COUNT(column) counts non-NULL values.
- SUM and AVG work with numeric expressions.
- MIN and MAX return the smallest and largest values.
- GROUP BY creates groups.
- HAVING filters groups.
- Aggregate functions generally ignore NULL values.

## 13. Common Mistakes

1. Using an aggregate function in WHERE instead of HAVING.
2. Forgetting non-aggregated selected columns in GROUP BY.
3. Assuming COUNT(column) counts NULL values.
4. Forgetting that AVG ignores NULL values.
5. Mixing grouped and non-grouped expressions incorrectly.

## 14. Key Takeaways

Aggregate functions summarize data and are frequently combined with GROUP BY and HAVING to generate reports.

## 15. Quick Revision

| Function | Example |
|---|---|
| COUNT | COUNT(*) |
| SUM | SUM(Salary) |
| AVG | AVG(Salary) |
| MIN | MIN(Salary) |
| MAX | MAX(Salary) |
