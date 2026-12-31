

# SQL Exercises — Clauses and ORDER BY

## Overview

This folder contains practice exercises for SQL Clauses and the `ORDER BY` clause.

The exercises focus on sorting records, applying multiple sorting conditions, using column aliases, retrieving top records, and handling NULL values in SQL Server.

## Topics Covered

- ORDER BY Clause
- Ascending Order (`ASC`)
- Descending Order (`DESC`)
- Sorting with Multiple Columns
- ORDER BY with Column Aliases
- ORDER BY with TOP
- Sorting NULL Values
- Sorting Duplicate Values

## Practice Questions

Use the `JoinEmployees` table to solve the following exercises.

### Exercise 01 — Ascending Order

Display all employees sorted by Salary from lowest to highest.

### Exercise 02 — Descending Order

Display all employees sorted by Salary from highest to lowest.

### Exercise 03 — Sort Employee Names

Display all employees in alphabetical order by EmployeeName.

### Exercise 04 — Sort by Age

Display all employees sorted by Age from youngest to oldest.

### Exercise 05 — Multiple Column Sorting

Display employees sorted by:

1. DepartmentID in ascending order.
2. Salary in descending order within each department.

### Exercise 06 — Sort Using Column Alias

Calculate the annual salary of each employee and display the records sorted by AnnualSalary from highest to lowest.

### Exercise 07 — Three Highest-Paid Employees

Display the top three employees with the highest salaries.

### Exercise 08 — Three Lowest-Paid Employees

Display the top three employees with the lowest salaries.

### Exercise 09 — Sort NULL Values

Display EmployeeName and City, sorted by City in ascending order. Observe where NULL values appear.

### Exercise 10 — Multiple Sorting Conditions

Display all employees sorted by:

1. Salary in descending order.
2. EmployeeName in ascending order when salaries are equal.

## Practice Guidelines

- Attempt each question independently before checking your notes.
- Write clean and properly formatted SQL queries.
- Use meaningful column aliases where required.
- Execute every query in SQL Server Management Studio (SSMS).
- Check the output to verify that the sorting order is correct.
- Save your solutions in `01-ORDER-BY-Exercises.sql`.

## Completion Checklist

- [ ] Exercise 01 — Ascending Order
- [ ] Exercise 02 — Descending Order
- [ ] Exercise 03 — Sort Employee Names
- [ ] Exercise 04 — Sort by Age
- [ ] Exercise 05 — Multiple Column Sorting
- [ ] Exercise 06 — Sort Using Column Alias
- [ ] Exercise 07 — Three Highest-Paid Employees
- [ ] Exercise 08 — Three Lowest-Paid Employees
- [ ] Exercise 09 — Sort NULL Values
- [ ] Exercise 10 — Multiple Sorting Conditions

## Learning Outcome

After completing these exercises, I should be able to:

- Sort records using ascending and descending order.
- Apply multiple sorting conditions.
- Use column aliases in ORDER BY.
- Retrieve the highest and lowest records using TOP.
- Understand how SQL Server sorts NULL values.
- Write sorting queries independently.

