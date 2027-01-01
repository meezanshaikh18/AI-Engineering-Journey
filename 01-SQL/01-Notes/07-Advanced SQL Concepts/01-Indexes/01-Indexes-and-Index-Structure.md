# Indexes and Index Structure in SQL Server

## 1. Introduction to Indexes

An **Index** in SQL Server is a database object that helps retrieve records from a table more efficiently.

It works similarly to the index of a book. Instead of checking every page to find a particular topic, we use the index to locate the required page.

In SQL Server, indexes help the database engine locate rows without necessarily scanning the entire table.

### Example

Consider an `Employees` table containing thousands of records.

```sql
SELECT *
FROM Employees
WHERE EmployeeID = 5000;
```

Without a suitable index, SQL Server may need to examine many rows to find the employee.

With a suitable index, SQL Server can locate the required record more efficiently.

## 2. Why Do We Need Indexes?

Indexes are useful because they can:

- Improve data retrieval performance.
- Reduce the number of pages SQL Server needs to read.
- Help SQL Server perform searches efficiently.
- Improve the performance of joins.
- Help with sorting and grouping operations.
- Enforce uniqueness when a unique index is created.

### Important consideration

Indexes are not free. They:

- Consume additional storage.
- Require maintenance when data changes.
- Can increase the cost of INSERT, UPDATE and DELETE operations.

Therefore, indexes should be created based on actual query requirements.

## 3. How Does an Index Work?

SQL Server indexes generally use a tree-based structure called a **B+ tree** for rowstore indexes.

A B+ tree organizes index entries into multiple levels, allowing SQL Server to navigate toward the required data.

Instead of checking every row, SQL Server can navigate through the index structure to find the relevant entry.

## 4. Index Structure

A typical rowstore index contains three main levels:

### A. Root Node

- The topmost level of the index.
- Contains navigation information.
- Directs SQL Server toward the appropriate intermediate page or leaf page.

### B. Intermediate Nodes

- Located between the root and leaf levels.
- Contain index entries and pointers to lower-level pages.
- Help SQL Server navigate through the index.

### C. Leaf Nodes

The leaf level is the bottom level of the B+ tree.

Its contents depend on the index type:

**Clustered Index:**
- Leaf pages contain the actual table data rows.

**Nonclustered Index:**
- Leaf pages contain index keys and row locators used to find the corresponding table rows.
- They can also contain additional included columns.

## 5. Understanding the Index Structure

The simplified structure looks like this:

```text
                 ROOT NODE
                     |
          -----------------------
          |                     |
    INTERMEDIATE           INTERMEDIATE
       NODE                   NODE
          |                     |
       --------              --------
       |      |              |      |
      LEAF   LEAF           LEAF   LEAF
       NODE   NODE           NODE   NODE
          |
     DATA ROWS
```

This is a simplified illustration. Actual index structures can have multiple pages at each level.

## 6. Index Seek vs Index Scan

### Index Seek

An Index Seek navigates through an index to find matching rows or a range of rows.

It is generally efficient when a query selects a relatively small portion of the table using suitable indexed columns.

### Index Scan

An Index Scan reads all or a substantial portion of an index.

It may be appropriate when a query needs a large percentage of the data.

### Table Scan

A Table Scan reads the data pages of a heap table, which is a table without a clustered index.

A clustered index scan reads the leaf level of the clustered index.

## 7. Index Example in SQL Server

Create a sample table:

```sql
CREATE TABLE IndexEmployees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
```

Insert sample records:

```sql
INSERT INTO IndexEmployees
(EmployeeID, EmployeeName, Department, Salary)
VALUES
(1, 'Amit', 'IT', 45000),
(2, 'Priya', 'HR', 35000),
(3, 'Rahul', 'Finance', 55000),
(4, 'Sneha', 'IT', 60000),
(5, 'Arjun', 'HR', 40000);
```

Search for an employee:

```sql
SELECT *
FROM IndexEmployees
WHERE EmployeeID = 3;
```

Because `EmployeeID` is a primary key, SQL Server automatically creates a unique index to enforce the primary key constraint. In this example, it is a clustered index by default because no clustered index already exists and no different index type was specified.

## 8. Important Points

- An index improves data access when it matches the query pattern.
- SQL Server rowstore indexes generally use B+ tree structures.
- The root node is the top level.
- Intermediate nodes help navigation.
- Leaf nodes contain data rows in a clustered index.
- Leaf nodes contain keys and row locators in a nonclustered index.
- A table without a clustered index is called a heap.
- Indexes can improve SELECT performance but add overhead to data modifications.

## 9. Common Mistakes

1. Creating too many unnecessary indexes.
2. Assuming every index always makes a query faster.
3. Creating indexes without examining query execution plans.
4. Ignoring index maintenance and storage costs.
5. Confusing an Index Scan with a Table Scan.
6. Assuming an index guarantees a particular execution plan.

## 10. Key Takeaways

- An index helps SQL Server retrieve data efficiently.
- A B+ tree is the common structure used by rowstore indexes.
- Root and intermediate levels guide navigation.
- Leaf-level contents depend on the index type.
- Index design should be based on workload and query requirements.

## 11. Quick Revision

| Term | Meaning |
|---|---|
| Index | Database object used to improve data access |
| B+ Tree | Tree-based index structure |
| Root Node | Top level of the index |
| Intermediate Node | Navigation level |
| Leaf Node | Bottom level of the index |
| Index Seek | Navigates to matching index entries |
| Index Scan | Reads all or a substantial part of an index |
| Heap | Table without a clustered index |
