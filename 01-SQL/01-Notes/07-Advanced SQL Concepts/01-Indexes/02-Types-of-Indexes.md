# Types of Indexes in SQL Server

## 1. Introduction

SQL Server provides different types of indexes to improve data retrieval and support different database workloads.

The most commonly discussed rowstore indexes are:

1. Clustered Index
2. Nonclustered Index
3. Unique Index
4. Composite Index
5. Filtered Index

SQL Server also supports specialized indexes such as Columnstore, XML, Spatial and Full-Text indexes.

## 2. Clustered Index

A **Clustered Index** determines the logical order of the table's data rows according to its index key.

The leaf level of a clustered index contains the actual table data.

### Important characteristics

- A table can have only one clustered index.
- The leaf level stores the actual data rows.
- Clustered indexes are commonly created on primary keys.
- They can be useful for searching and retrieving ranges of records.

### Syntax

```sql
CREATE CLUSTERED INDEX IX_IndexEmployees_EmployeeID
ON IndexEmployees(EmployeeID);
```

### Example

```sql
SELECT *
FROM IndexEmployees
WHERE EmployeeID BETWEEN 1 AND 3;
```

A clustered index on `EmployeeID` can help SQL Server retrieve the required range efficiently.

**Note:** A primary key does not have to be clustered. SQL Server creates a clustered index for a primary key by default only when an appropriate clustered index does not already exist.

## 3. Nonclustered Index

A **Nonclustered Index** is a separate index structure that stores index keys and row locators pointing to the corresponding table rows.

It does not determine the physical or logical arrangement of the table's data rows.

### Important characteristics

- A table can have multiple nonclustered indexes.
- Its leaf level stores index keys and row locators.
- Additional columns can be included using the INCLUDE clause.
- It can improve queries that frequently search particular columns.

### Syntax

```sql
CREATE NONCLUSTERED INDEX IX_IndexEmployees_Department
ON IndexEmployees(Department);
```

### Example

```sql
SELECT *
FROM IndexEmployees
WHERE Department = 'IT';
```

The nonclustered index on `Department` may help SQL Server locate matching employees.

## 4. Unique Index

A **Unique Index** ensures that no two index entries have the same key value.

It prevents duplicate key values in the indexed column or combination of columns.

### Syntax

```sql
CREATE UNIQUE INDEX IX_IndexEmployees_EmployeeName
ON IndexEmployees(EmployeeName);
```

### Example

```sql
SELECT *
FROM IndexEmployees
WHERE EmployeeName = 'Amit';
```

### Important points

- A unique index enforces uniqueness.
- It can contain one or multiple key columns.
- SQL Server automatically creates a unique index to enforce a UNIQUE constraint.
- A unique index is an index property/type, not a separate alternative to clustered and nonclustered storage structures.

## 5. Composite Index

A **Composite Index** is an index created on two or more columns.

It can help queries that filter or sort using multiple columns.

### Syntax

```sql
CREATE NONCLUSTERED INDEX IX_IndexEmployees_Department_Salary
ON IndexEmployees(Department, Salary);
```

### Example

```sql
SELECT *
FROM IndexEmployees
WHERE Department = 'IT'
AND Salary > 40000;
```

### Important points

- Column order matters.
- SQL Server can generally use the leading key columns effectively.
- Choose the column order based on query patterns and selectivity.
- Do not assume that an index on `(Department, Salary)` is equally useful for queries filtering only on `Salary`.

## 6. Filtered Index

A **Filtered Index** is a nonclustered index that includes only rows satisfying a specified filter condition.

It is useful when queries frequently access a specific subset of table records.

### Syntax

```sql
CREATE NONCLUSTERED INDEX IX_IndexEmployees_IT
ON IndexEmployees(EmployeeID)
WHERE Department = 'IT';
```

### Example

```sql
SELECT *
FROM IndexEmployees
WHERE Department = 'IT';
```

SQL Server can consider the filtered index for this query.

### Advantages

- Uses less storage than an equivalent unfiltered index in suitable cases.
- Can reduce index maintenance for rows outside the filter.
- Can improve queries targeting the filtered subset.

## 7. Columnstore Index

A **Columnstore Index** stores data in a column-oriented format instead of the traditional row-oriented format.

It is particularly useful for analytical queries that process large amounts of data.

### Types

- Clustered Columnstore Index
- Nonclustered Columnstore Index

### Syntax

```sql
CREATE NONCLUSTERED COLUMNSTORE INDEX
IX_IndexEmployees_Columnstore
ON IndexEmployees
(EmployeeID, Department, Salary);
```

### Common use cases

- Data warehousing
- Business intelligence
- Analytical workloads
- Large aggregations

## 8. Other Specialized Indexes

### A. XML Index

An XML index helps improve queries on XML data stored in SQL Server XML columns.

### B. Spatial Index

A Spatial Index helps improve queries involving spatial data types such as geometry and geography.

### C. Full-Text Index

A Full-Text Index supports efficient searching of words and phrases in large text columns.

### D. Hash Index

Hash indexes are used with memory-optimized tables in SQL Server. They use hash-based lookup and have different design considerations from B+ tree indexes.

## 9. Clustered vs Nonclustered Index

| Feature | Clustered Index | Nonclustered Index |
|---|---|---|
| Data arrangement | Determines logical order of table data | Separate index structure |
| Leaf level | Actual table data rows | Index keys and row locators |
| Number per table | One | Multiple |
| Storage | Organizes the table's data | Requires additional index storage |
| Common use | Range queries and primary access paths | Searches on additional columns |

## 10. Creating and Managing Indexes

### View indexes

```sql
EXEC sp_helpindex 'dbo.IndexEmployees';
```

### View index information

```sql
SELECT
    name AS IndexName,
    type_desc AS IndexType,
    is_unique AS IsUnique
FROM sys.indexes
WHERE object_id = OBJECT_ID('dbo.IndexEmployees');
```

### Delete an index

```sql
DROP INDEX IX_IndexEmployees_Department
ON dbo.IndexEmployees;
```

### Delete a unique index

```sql
DROP INDEX IX_IndexEmployees_EmployeeName
ON dbo.IndexEmployees;
```

## 11. Important Points

- Clustered indexes store the table data at the leaf level.
- Nonclustered indexes store keys and row locators.
- Only one clustered index can exist on a table.
- Multiple nonclustered indexes can exist on a table.
- Unique indexes prevent duplicate key combinations.
- Composite indexes use multiple key columns.
- Filtered indexes include only rows satisfying a condition.
- Columnstore indexes are designed for analytical workloads.

## 12. Common Mistakes

1. Creating too many indexes.
2. Ignoring the order of columns in a composite index.
3. Creating a unique index on a column that contains duplicate values.
4. Using indexes without considering INSERT, UPDATE and DELETE overhead.
5. Assuming a clustered index must always be created on the primary key.
6. Using a columnstore index without considering the workload.

## 13. Key Takeaways

- Different indexes solve different data-access problems.
- Clustered and nonclustered indexes are the fundamental rowstore index types.
- Unique, composite and filtered describe additional index properties or designs.
- Specialized indexes support analytical, text, XML and spatial workloads.
- Proper index selection improves performance and database efficiency.

## 14. Quick Revision

| Index Type | Main Purpose |
|---|---|
| Clustered | Organizes table data by index key |
| Nonclustered | Provides a separate lookup structure |
| Unique | Prevents duplicate key values |
| Composite | Indexes multiple columns |
| Filtered | Indexes a selected subset of rows |
| Columnstore | Supports analytical workloads |
| XML | Improves XML data searches |
| Spatial | Improves spatial data queries |
| Full-Text | Supports word and phrase searches |
| Hash | Supports hash-based lookups in memory-optimized tables |
