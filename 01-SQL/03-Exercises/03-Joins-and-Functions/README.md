# SQL Joins and Functions — Exercises

## Overview

This folder contains practical exercises based on SQL Joins and Functions. These exercises are designed to improve SQL query-writing skills and understanding of relational databases through hands-on practice.

**Database:** Microsoft SQL Server
**Tool:** SQL Server Management Studio (SSMS)

**Practice Tables:**

- `JoinEmployees`
- `JoinDepartments`

Use the sample data created in `01-Sample-Data.sql` from the Joins and Functions query folder.

---

## 1. SQL Joins Exercises

### Exercise 01 — INNER JOIN

Display employee names and their corresponding department names. Only show employees who have a matching department.

### Exercise 02 — LEFT JOIN

Display all employees along with their department names. Include employees who do not belong to any department.

### Exercise 03 — RIGHT JOIN

Display all departments along with their employee names. Include departments that do not have any employees.

### Exercise 04 — FULL OUTER JOIN

Display all employees and all departments, including records that do not have matching values in the other table.

### Exercise 05 — CROSS JOIN

Display every possible combination of employees and departments.

### Exercise 06 — SELF JOIN

Display each employee's name along with their manager's name.

### Exercise 07 — Find Employees Without a Department

Display only those employees who do not have a matching department.

### Exercise 08 — Find Departments Without Employees

Display only those departments that do not have any employees.

---

## 2. SQL Functions Exercises

### Exercise 01 — UPPER()

Display all employee names in uppercase.

### Exercise 02 — LOWER()

Display all employee names in lowercase.

### Exercise 03 — LEN()

Display each employee's name and the number of characters in it.

### Exercise 04 — SUBSTRING()

Display the first three characters of every employee name.

### Exercise 05 — Salary Calculation

Calculate each employee's annual salary by multiplying their salary by 12.

### Exercise 06 — Highest and Lowest Salary

Find the highest and lowest employee salaries.

### Exercise 07 — Average Salary

Calculate the average salary of all employees.

### Exercise 08 — Current Date and Time

Display the current system date and time.

### Exercise 09 — Date Extraction

Extract the year, month and day from a given date.

### Exercise 10 — ISNULL()

Replace NULL city values with `Not Available`.

### Exercise 11 — CAST()

Convert employee salary values into VARCHAR.

### Exercise 12 — COUNT()

Count the number of employees in each department.

---

## 3. Practice Guidelines

1. Read each exercise carefully.
2. Identify the SQL JOIN or function required.
3. Write the query independently.
4. Execute the query in SSMS.
5. Verify the output.
6. Correct any errors and understand the reason.
7. Save the completed query in the appropriate SQL exercise file.

---

## 4. Completion Checklist

- [ ] Completed all JOIN exercises.
- [ ] Completed all Function exercises.
- [ ] Executed all queries successfully in SSMS.
- [ ] Verified query outputs.
- [ ] Corrected and understood mistakes.
- [ ] Saved all solutions in the respective SQL files.

**Goal:** Develop the ability to write SQL queries independently and confidently using Joins and Functions.
