# SQL Data Types

## 1. Introduction to SQL Data Types

A data type defines the type of data that a column can store in a database table.

When creating a table, we assign an appropriate data type to each column to specify what kind of values it can contain.

For example:

- Student ID stores numerical values.
- Student Name stores character values.
- Date of Birth stores date values.

Choosing the correct data type helps maintain data consistency and use database storage efficiently.

## 2. Categories of SQL Data Types

SQL Server provides several data types. The major categories covered in this topic are:

1. Numerical Data Types
2. Character Data Types
3. Date-Time Data Types

---

## 3. Numerical Data Types

Numerical data types are used to store numeric values, such as integers and decimal numbers.

### 3.1 Integer Data Types

These data types store whole numbers without decimal places.

| Data Type | Description | Example |
|---|---|---|
| TINYINT | Stores integers from 0 to 255 | 25 |
| SMALLINT | Stores small-range integers | 1500 |
| INT | Stores standard-range integers | 50000 |
| BIGINT | Stores large-range integers | 9876543210 |

### 3.2 Decimal and Approximate Numeric Data Types

These data types are used when numerical values contain decimal places or require approximate numeric representation.

| Data Type | Description | Example |
|---|---|---|
| DECIMAL(p,s) | Stores exact decimal numbers | 1250.50 |
| NUMERIC(p,s) | Equivalent to DECIMAL in SQL Server | 99.99 |
| FLOAT | Stores approximate floating-point numbers | 45.678 |
| REAL | Stores approximate floating-point numbers with lower precision than FLOAT | 12.345 |

**Understanding DECIMAL(p,s):**

- `p` = Precision (maximum total number of digits).
- `s` = Scale (number of digits after the decimal point).

Example:

`DECIMAL(10,2)` can store up to 10 digits in total, with 2 digits after the decimal point.

Example value: `12345678.90`

### 3.3 Example

```sql
CREATE TABLE Products (
    ProductID INT,
    Quantity SMALLINT,
    Price DECIMAL(10,2),
    Weight FLOAT
);
```

---

## 4. Character Data Types

Character data types are used to store text, letters, numbers represented as text, and special characters.

### 4.1 Main Character Data Types

| Data Type | Description | Example |
|---|---|---|
| CHAR(n) | Fixed-length character data | 'ABC' |
| VARCHAR(n) | Variable-length character data | 'Rahul' |
| NCHAR(n) | Fixed-length Unicode character data | 'Hello' |
| NVARCHAR(n) | Variable-length Unicode character data | 'Mumbai' |

### 4.2 Difference Between CHAR and VARCHAR

**CHAR:**
- Stores fixed-length character data.
- Uses the defined length even when the supplied value is shorter.

**VARCHAR:**
- Stores variable-length character data.
- Uses space according to the stored value, up to the defined maximum.

Example:

```sql
CREATE TABLE Students (
    StudentID INT,
    StudentCode CHAR(10),
    StudentName VARCHAR(100)
);
```

### 4.3 Difference Between VARCHAR and NVARCHAR

- VARCHAR stores character data using the database's applicable non-Unicode encoding.
- NVARCHAR supports Unicode character data, including a wide range of international characters.

Example:

```sql
CREATE TABLE Employees (
    EmployeeName VARCHAR(100),
    EmployeeAddress NVARCHAR(200)
);
```

---

## 5. Date-Time Data Types

Date-Time data types are used to store dates, times, or both.

### 5.1 Main Date-Time Data Types

| Data Type | Description | Example |
|---|---|---|
| DATE | Stores date only | 2026-12-31 |
| TIME | Stores time only | 14:30:00 |
| DATETIME | Stores date and time | 2026-12-31 14:30:00 |
| DATETIME2 | Stores date and time with higher fractional-second precision | 2026-12-31 14:30:00.1234567 |
| SMALLDATETIME | Stores date and time with minute precision | 2026-12-31 14:30 |

### 5.2 Example

```sql
CREATE TABLE Orders (
    OrderID INT,
    OrderDate DATE,
    OrderTime TIME,
    CreatedAt DATETIME2
);
```

### 5.3 Important Differences

- DATE stores only the calendar date.
- TIME stores only the time.
- DATETIME stores both date and time.
- DATETIME2 provides greater fractional-second precision and a wider date range than DATETIME.
- SMALLDATETIME stores date and time with minute-level precision.

---

## 6. Practical Example: Choosing Data Types

Consider a Student Management Database.

| Column | Suitable Data Type | Reason |
|---|---|---|
| StudentID | INT | Stores an identification number |
| StudentName | VARCHAR(100) | Stores student names |
| Age | TINYINT | Stores whole-number age values |
| Fees | DECIMAL(10,2) | Stores monetary values |
| DateOfBirth | DATE | Stores date of birth |
| RegistrationTime | DATETIME2 | Stores date and time |

### SQL Implementation

```sql
CREATE TABLE Students (
    StudentID INT,
    StudentName VARCHAR(100),
    Age TINYINT,
    Fees DECIMAL(10,2),
    DateOfBirth DATE,
    RegistrationTime DATETIME2
);
```

---

## 7. Important Points to Remember

1. Every SQL Server table column has a data type.
2. INT is used for whole numbers.
3. DECIMAL is suitable for exact decimal values, such as financial amounts.
4. VARCHAR is used for variable-length character data.
5. NVARCHAR supports Unicode character data.
6. DATE stores only dates.
7. TIME stores only time values.
8. DATETIME2 supports higher fractional-second precision than DATETIME.
9. Selecting appropriate data types helps maintain data consistency and efficient storage.

---

## 8. Common Mistakes

- Using VARCHAR for numerical calculations instead of an appropriate numeric type.
- Using FLOAT for financial values when exact decimal representation is required.
- Confusing CHAR and VARCHAR.
- Confusing DATE and DATETIME2.
- Choosing an insufficient numeric precision or scale.
- Selecting a character length that is too small for expected values.

---

## 9. Key Takeaways

- Numerical data types store numeric values.
- Character data types store textual information.
- Date-Time data types store dates and times.
- Each data type serves a different purpose.
- Choosing the correct data type is an important part of database table design.

---

## 10. Quick Revision

**Q1.** What is a SQL data type?

**Q2.** What is the difference between INT and DECIMAL?

**Q3.** What is the difference between CHAR and VARCHAR?

**Q4.** Why is NVARCHAR used?

**Q5.** What is the difference between DATE and DATETIME2?

**Q6.** Which data type is suitable for storing product prices?

**Q7.** What do precision and scale mean in DECIMAL(p,s)?

---

**Topic:** SQL Data Types

**Database:** Microsoft SQL Server

**SQL Dialect:** T-SQLs