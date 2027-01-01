# GROUP BY Clause in SQL Server

## 1. Introduction

GROUP BY groups rows that contain the same values in one or more specified columns.

It is commonly used with aggregate functions such as COUNT, SUM, AVG, MIN and MAX.

## 2. Basic Syntax

```sql
SELECT column_name, aggregate_function(column_name)
FROM table_name
GROUP BY column_name;
```

## 3. GROUP BY with COUNT

```sql
SELECT
    Department,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;
```

Returns the number of employees in each department.

## 4. GROUP BY with SUM

```sql
SELECT
    Department,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;
```

## 5. GROUP BY with AVG

```sql
SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;
```

## 6. GROUP BY with Multiple Columns

```sql
SELECT
    Department,
    City,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department, City;
```

Rows are grouped by each unique combination of Department and City.

## 7. GROUP BY with ORDER BY

```sql
SELECT
    Department,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
ORDER BY AverageSalary DESC;
```

## 8. GROUP BY and NULL

Rows with NULL values in a grouping column are grouped together into one group.

For example, employees with a NULL Department value appear in the same NULL department group.

## 9. Important Points

- GROUP BY creates groups of rows.
- It is commonly used with aggregate functions.
- Every selected non-aggregated column generally needs to appear in GROUP BY.
- Multiple columns can be used for grouping.
- GROUP BY does not guarantee the final output order.

## 10. Common Mistakes

1. Selecting a non-aggregated column that is not included in GROUP BY.
2. Confusing GROUP BY with ORDER BY.
3. Using WHERE to filter aggregate results.
4. Forgetting that NULL values form a group.
5. Assuming groups are returned in a particular order without ORDER BY.

## 11. Quick Revision

| Function | Purpose |
|---|---|
| GROUP BY | Groups rows |
| COUNT | Counts rows or values |
| SUM | Calculates total |
| AVG | Calculates average |
| MIN | Finds minimum |
| MAX | Finds maximum |
