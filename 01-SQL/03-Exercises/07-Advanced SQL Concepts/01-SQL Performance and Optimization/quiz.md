
# SQL Performance and Optimization — Quiz

## Questions

### Q1. What is the primary purpose of an index?
A. Store duplicate records
B. Improve data retrieval performance
C. Delete unnecessary records
D. Create database backups

**Answer:** B

**Explanation:** Indexes help SQL Server locate records more efficiently.

### Q2. Which index determines the physical organization of rows in a rowstore table?
A. Nonclustered index
B. Unique index
C. Clustered index
D. Filtered index

**Answer:** C

**Explanation:** The clustered index organizes the table's data rows by its key.

### Q3. How many clustered indexes can a table have?
A. One
B. Two
C. Five
D. Unlimited

**Answer:** A

**Explanation:** A table can have only one clustered index.

### Q4. What is a nonclustered index?
A. An index that deletes rows
B. A separate index structure containing keys and row locators
C. A database backup
D. A stored procedure

**Answer:** B

### Q5. What is a composite index?
A. An index on multiple columns
B. An index on multiple databases
C. An index on duplicate records
D. An index on views only

**Answer:** A

### Q6. What does a unique index ensure?
A. All rows are deleted
B. Indexed key values are unique
C. All columns are sorted alphabetically
D. No NULL values can exist in any table column

**Answer:** B

### Q7. What is a filtered index?
A. An index containing every table row
B. An index created on a subset of rows using a filter
C. An index that filters database users
D. An index used only for deleting data

**Answer:** B

### Q8. Which SQL Server command helps inspect indexes on a table?
A. sp_helpindex
B. sp_backup
C. sp_delete
D. sp_database

**Answer:** A

### Q9. What is the purpose of an execution plan?
A. Display database users
B. Show how SQL Server executes a query
C. Create tables automatically
D. Delete unused indexes

**Answer:** B

### Q10. What does an Index Seek generally indicate?
A. SQL Server is accessing matching index entries
B. SQL Server is deleting the index
C. SQL Server is backing up a table
D. SQL Server is creating a view

**Answer:** A

### Q11. What does an Index Scan generally involve?
A. Reading index pages or entries to find qualifying rows
B. Creating a stored procedure
C. Deleting all index entries
D. Creating a database

**Answer:** A

### Q12. What is the purpose of INCLUDE in a nonclustered index?
A. Add non-key columns at the leaf level
B. Remove key columns
C. Create another table
D. Disable the index

**Answer:** A

### Q13. Which command creates an index?
A. CREATE INDEX
B. MAKE INDEX
C. ADD INDEX TABLE
D. BUILD INDEX TABLE

**Answer:** A

### Q14. What is an index maintenance concern?
A. Indexes never need maintenance
B. Index fragmentation and statistics maintenance
C. Deleting all tables
D. Renaming the database daily

**Answer:** B

### Q15. What can happen when too many indexes are created?
A. Write operations may become more expensive
B. Every query becomes faster
C. Tables stop accepting SELECT queries
D. Database backups become impossible

**Answer:** A

### Q16. Which index type is suitable for a frequently queried subset of rows?
A. Filtered index
B. Full table backup
C. Heap
D. View

**Answer:** A

### Q17. What is the leftmost-prefix consideration for a composite index?
A. Leading key columns are important for seek usability
B. Only the last column can be used
C. Column order never matters
D. Composite indexes cannot support WHERE

**Answer:** A

### Q18. What does index fragmentation describe?
A. The logical or physical ordering of index pages becoming less efficient
B. Duplicate database names
C. Missing user permissions
D. Deleted stored procedures

**Answer:** A

### Q19. Which system view contains index metadata?
A. sys.indexes
B. sys.users
C. sys.databases only
D. sys.messages

**Answer:** A

### Q20. What should you consider before creating an index?
A. Query patterns and write overhead
B. Only the table name
C. The computer wallpaper
D. The database owner’s name

**Answer:** A
