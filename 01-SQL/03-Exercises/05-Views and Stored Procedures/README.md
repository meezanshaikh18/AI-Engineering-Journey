

# SQL Exercises — Views and Stored Procedures

## Overview

This folder contains practical exercises covering Views and Stored Procedures in SQL Server.

The exercises focus on creating and managing Views, executing Stored Procedures, and working with procedures that accept input parameters.

## Topics Covered

- Creating and retrieving data from Views
- Views with WHERE conditions
- Altering and dropping Views
- Stored Procedures without Parameters
- Executing Stored Procedures
- Stored Procedures with Parameters
- Multiple Input Parameters
- Default Parameter Values
- Altering and dropping Stored Procedures

## Practice Environment

- **Database:** `IBM`
- **Table:** `dbo.VSPEmployees`
- **Tool:** SQL Server Management Studio (SSMS)
- **Language:** SQL Server (T-SQL)

## Practice Questions

### Part A — Views

**Exercise 01 — Create a View**

Create a View named `AllEmployeesView` that displays all employee records.

**Exercise 02 — Select Specific Columns**

Create a View named `EmployeeBasicDetails` that displays EmployeeID, EmployeeName, Department and Salary.

**Exercise 03 — View with WHERE Condition**

Create a View named `ITEmployeesView` that displays only employees belonging to the IT department.

**Exercise 04 — High Salary Employees**

Create a View named `HighSalaryView` that displays employees earning more than 45000.

**Exercise 05 — Alter a View**

Modify `EmployeeBasicDetails` to include the City column.

**Exercise 06 — Drop a View**

Delete `ITEmployeesView` and verify that it no longer exists.

**Solution file:** `01-Views-Exercises.sql`

### Part B — Stored Procedures Without Parameters

**Exercise 07 — Retrieve All Employees**

Create a Stored Procedure named `GetAllEmployeeRecords` that retrieves all employee records.

**Exercise 08 — Retrieve Selected Columns**

Create a Stored Procedure named `GetEmployeeNamesAndSalaries` that displays EmployeeName and Salary.

**Exercise 09 — Department-Wise Employees**

Create a Stored Procedure named `GetITEmployees` that retrieves employees belonging to the IT department.

**Exercise 10 — Alter a Stored Procedure**

Modify `GetAllEmployeeRecords` to display employees in ascending order of EmployeeID.

**Solution file:** `02-Stored-Procedures-Without-Parameters-Exercises.sql`

### Part C — Stored Procedures With Parameters

**Exercise 11 — Employee by ID**

Create a Stored Procedure named `FindEmployeeByID` that accepts EmployeeID as an input parameter and returns the matching employee.

**Exercise 12 — Employees by Department**

Create a Stored Procedure named `FindEmployeesByDepartment` that accepts a Department parameter and returns matching employees.

**Exercise 13 — Salary Range**

Create a Stored Procedure named `FindEmployeesBySalaryRange` that accepts minimum and maximum salary parameters.

**Exercise 14 — Default Parameter**

Create a Stored Procedure named `FindEmployeesByCity` with a default City parameter of Mumbai.

**Exercise 15 — Alter a Parameterized Procedure**

Modify `FindEmployeeByID` to return EmployeeID, EmployeeName, Department, Salary and City.

**Solution file:** `03-Stored-Procedures-With-Parameters-Exercises.sql`

## Practice Guidelines

- Attempt each exercise independently before checking your notes.
- Use meaningful names for Views and Stored Procedures.
- Execute every query in SQL Server Management Studio (SSMS).
- Verify the output after executing each procedure.
- Practise creating, altering and dropping database objects.
- Keep solutions organised in their respective SQL files.
- Avoid unnecessary duplication of database objects.

## Completion Checklist

### Part A — Views

- [ ] Exercise 01 — Create a View
- [ ] Exercise 02 — Select Specific Columns
- [ ] Exercise 03 — View with WHERE Condition
- [ ] Exercise 04 — High Salary Employees
- [ ] Exercise 05 — Alter a View
- [ ] Exercise 06 — Drop a View

### Part B — Stored Procedures Without Parameters

- [ ] Exercise 07 — Retrieve All Employees
- [ ] Exercise 08 — Retrieve Selected Columns
- [ ] Exercise 09 — Department-Wise Employees
- [ ] Exercise 10 — Alter a Stored Procedure

### Part C — Stored Procedures With Parameters

- [ ] Exercise 11 — Employee by ID
- [ ] Exercise 12 — Employees by Department
- [ ] Exercise 13 — Salary Range
- [ ] Exercise 14 — Default Parameter
- [ ] Exercise 15 — Alter a Parameterized Procedure

## Learning Outcome

After completing these exercises, I should be able to:

- Create and manage Views independently.
- Retrieve and filter data through Views.
- Create and execute Stored Procedures.
- Work with single and multiple input parameters.
- Use default parameter values.
- Alter and drop Views and Stored Procedures.
- Write reusable SQL code independently.

---

**End of Exercises — Views and Stored Procedures**

