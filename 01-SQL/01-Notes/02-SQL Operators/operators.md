# SQL Operators

## 1. Introduction to SQL Operators

SQL Operators are special symbols or keywords used to perform operations on data in SQL queries.

They help us:

- Perform mathematical calculations.
- Compare values.
- Combine multiple conditions.
- Search for specific records.
- Filter and retrieve data from database tables.

Operators are commonly used with SQL statements such as `SELECT`, `WHERE`, and `HAVING`.

## 2. Types of SQL Operators

The main categories of SQL operators are:

1. Arithmetic Operators
2. Comparison Operators
3. Logical Operators
4. Special Operators

---

## 3. Arithmetic Operators

Arithmetic operators perform mathematical calculations on numerical values.

| Operator | Name | Description | Example |
|---|---|---|---|
| + | Addition | Adds two values | 10 + 5 = 15 |
| - | Subtraction | Subtracts one value from another | 10 - 5 = 5 |
| * | Multiplication | Multiplies two values | 10 * 5 = 50 |
| / | Division | Divides one value by another | 10 / 5 = 2 |
| % | Modulus | Returns the remainder | 10 % 3 = 1 |

### Example

```sql
SELECT
    10 + 5 AS Addition,
    10 - 5 AS Subtraction,
    10 * 5 AS Multiplication,
    10 / 5 AS Division,
    10 % 3 AS Modulus;
```

---

## 4. Comparison Operators

Comparison operators compare two expressions and return a Boolean result: TRUE, FALSE or UNKNOWN.

| Operator | Name | Description |
|---|---|---|
| = | Equal to | Checks whether two values are equal |
| <> | Not equal to | Checks whether two values are different |
| != | Not equal to | Alternative not-equal operator |
| > | Greater than | Checks whether one value is greater |
| < | Less than | Checks whether one value is smaller |
| >= | Greater than or equal to | Checks whether one value is greater or equal |
| <= | Less than or equal to | Checks whether one value is smaller or equal |

### Example

```sql
SELECT *
FROM Students
WHERE Age >= 18;
```

This retrieves students whose age is greater than or equal to 18.

---

## 5. Logical Operators

Logical operators combine or reverse conditions in SQL queries.

| Operator | Description |
|---|---|
| AND | Returns TRUE when both conditions are TRUE |
| OR | Returns TRUE when at least one condition is TRUE |
| NOT | Reverses a logical condition |

### A. AND Operator

Both conditions must be TRUE.

```sql
SELECT *
FROM Students
WHERE Age >= 18
AND City = 'Mumbai';
```

### B. OR Operator

At least one condition must be TRUE.

```sql
SELECT *
FROM Students
WHERE City = 'Mumbai'
OR City = 'Pune';
```

### C. NOT Operator

Reverses a condition.

```sql
SELECT *
FROM Students
WHERE NOT City = 'Mumbai';
```

---

## 6. Special SQL Operators

### A. BETWEEN

Checks whether a value falls within an inclusive range.

```sql
SELECT *
FROM Students
WHERE Age BETWEEN 18 AND 25;
```

Both boundary values are included.

### B. IN

Checks whether a value matches any value in a specified list.

```sql
SELECT *
FROM Students
WHERE City IN ('Mumbai', 'Pune', 'Nashik');
```

### C. LIKE

Searches for a specified pattern in character data.

| Wildcard | Meaning |
|---|---|
| % | Matches zero or more characters |
| _ | Matches exactly one character |
| [] | Matches one character from a specified set |
| [^] | Matches one character not in a specified set |

Example:

```sql
-- Names starting with A
SELECT *
FROM Students
WHERE StudentName LIKE 'A%';

-- Names ending with a
SELECT *
FROM Students
WHERE StudentName LIKE '%a';

-- Names containing rah
SELECT *
FROM Students
WHERE StudentName LIKE '%rah%';
```

### D. IS NULL

Checks whether a column contains a NULL value.

```sql
SELECT *
FROM Students
WHERE Email IS NULL;
```

### E. IS NOT NULL

Checks whether a column does not contain a NULL value.

```sql
SELECT *
FROM Students
WHERE Email IS NOT NULL;
```

---

## 7. Operator Precedence

Operator precedence determines the order in which SQL evaluates operators within an expression.

A simplified order for common operators is:

1. Parentheses
2. Arithmetic operators
3. Comparison operators
4. NOT
5. AND
6. OR

Example:

```sql
SELECT *
FROM Students
WHERE Age > 18
AND (City = 'Mumbai' OR City = 'Pune');
```

Parentheses ensure that the city conditions are evaluated together.

---

## 8. Important Points to Remember

1. Arithmetic operators perform mathematical calculations.
2. Comparison operators compare values.
3. Logical operators combine multiple conditions.
4. BETWEEN includes both boundary values.
5. IN checks values against a list.
6. LIKE performs pattern matching.
7. Use IS NULL instead of = NULL.
8. Parentheses can control the order of evaluation.
9. SQL Server uses three-valued logic: TRUE, FALSE and UNKNOWN.

---

## 9. Common Mistakes

- Using `= NULL` instead of `IS NULL`.
- Forgetting quotation marks around string values.
- Misunderstanding the inclusive boundaries of BETWEEN.
- Using AND when OR is required.
- Forgetting parentheses when combining multiple conditions.
- Confusing `%` in LIKE patterns with the modulus operator.

---

## 10. Key Takeaways

- Operators help perform calculations and comparisons.
- Logical operators combine conditions.
- Special operators simplify filtering.
- Operator precedence controls evaluation order.
- Operators are essential for writing effective SQL queries.

---

## 11. Quick Revision

**Q1.** What are SQL operators?

**Q2.** What is the difference between AND and OR?

**Q3.** What is the purpose of the BETWEEN operator?

**Q4.** What is the difference between IN and LIKE?

**Q5.** Why do we use IS NULL instead of = NULL?

**Q6.** What is the purpose of the modulus (%) operator?

**Q7.** What is operator precedence?

---

**Topic:** SQL Operators

**Database:** Microsoft SQL Server

**SQL Dialect:** T-SQL