# SQL Indexes - Interview Questions & Answers

---

# 🟢 Beginner Level

## Q1. What is an Index?

An Index is a special data structure that helps the database find rows faster without scanning the entire table.

---

## Q2. Why do we use Indexes?

- Faster Searching
- Faster Sorting
- Faster JOIN
- Better Performance

---

## Q3. Does an Index improve INSERT speed?

No.

Indexes speed up reads but slow down INSERT, UPDATE and DELETE because indexes must also be maintained.

---

## Q4. What is Full Table Scan?

Reading every row of a table to find matching data.

---

## Q5. What is an Index Scan?

Searching data using an index instead of scanning the whole table.

---

## Q6. Which command creates an Index?

```sql
CREATE INDEX idx_name
ON employee(name);
```

---

## Q7. Which command removes an Index?

```sql
DROP INDEX idx_name
ON employee;
```

---

## Q8. How do you see all indexes?

```sql
SHOW INDEX
FROM employee;
```

---

## Q9. What is the biggest benefit of Indexes?

Fast Query Execution.

---

## Q10. Biggest disadvantage?

Extra storage and slower write operations.

---

# 🟡 Intermediate Level

## Q11. What data structure does MySQL InnoDB use?

B+Tree.

---

## Q12. Difference between B-Tree and B+Tree?

B-Tree may store data in internal nodes.

B+Tree stores actual data only in leaf nodes.

Leaf nodes are linked.

---

## Q13. Why are range queries fast?

Because leaf nodes are linked sequentially.

---

## Q14. What is Node Splitting?

When a B+Tree node becomes full, the database splits it to keep the tree balanced.

---

## Q15. What is a Clustered Index?

The index that stores the actual table rows in key order.

In MySQL InnoDB, the PRIMARY KEY acts as the clustered index.

---

## Q16. Why is only one Clustered Index allowed?

Because table rows can be physically ordered in only one way.

---

## Q17. What is a Non-Clustered Index?

A separate index structure that stores indexed values along with a row locator (InnoDB stores the primary key).

---

## Q18. What is a Bookmark Lookup?

The database uses a secondary index to find the primary key, then fetches the full row using the clustered index.

---

## Q19. What is a Composite Index?

An index built on multiple columns.

Example:

```sql
(department_id, salary)
```

---

## Q20. What is the Leftmost Prefix Rule?

A composite index is most effective when queries start with the leftmost indexed column(s).

---

## Q21. Why does column order matter?

The optimizer uses the index based on the leading columns.

Wrong order can reduce index usefulness.

---

## Q22. What is a Unique Index?

An index that prevents duplicate values while also improving search performance.

---

## Q23. Difference between PRIMARY KEY and UNIQUE?

| PRIMARY KEY | UNIQUE |
|-------------|---------|
| Only one per table | Multiple allowed |
| Cannot be NULL | MySQL generally allows multiple NULLs |
| Automatically indexed | Automatically indexed |

---

## Q24. What is a Covering Index?

An index containing all columns required for a query, allowing the database to avoid reading the table.

---

## Q25. What is an Index Only Scan?

A query answered entirely from the index without accessing table rows.

---

# 🔵 Advanced Level

## Q26. What is EXPLAIN?

A command that shows the execution plan of a query.

---

## Q27. Which EXPLAIN column is most important?

- type
- key
- rows
- Extra

---

## Q28. What does `type = ALL` mean?

Full Table Scan.

---

## Q29. What does `Using index` mean?

The query is satisfied using only the index (covering/index-only scan).

---

## Q30. What does `Using filesort` mean?

MySQL performs an extra sorting operation because it cannot satisfy the required order directly from an index.

---

## Q31. What does `Using temporary` mean?

A temporary table is created during query execution.

---

## Q32. Why can too many indexes be harmful?

Every INSERT, UPDATE and DELETE must also update all related indexes.

---

## Q33. What is Cardinality?

The number of distinct values in a column.

Higher cardinality generally makes an index more effective.

---

## Q34. Should Gender be indexed?

Usually no.

Only two values.

Low selectivity.

---

## Q35. Why avoid functions on indexed columns?

Functions like

```sql
UPPER(email)
```

may prevent efficient use of a normal index.

---

## Q36. Why avoid leading wildcards?

```sql
LIKE '%rahul'
```

usually cannot efficiently use a B+Tree index.

---

## Q37. Difference between

```sql
LIKE 'rahul%'
```

and

```sql
LIKE '%rahul'
```

The first usually uses an index.

The second usually does not.

---

## Q38. Why use Composite Index instead of multiple single indexes?

When queries frequently filter on the same combination of columns.

---

## Q39. What is Over-Indexing?

Creating unnecessary indexes that increase write cost without providing meaningful read benefits.

---

## Q40. How do you know an index is actually used?

Run

```sql
EXPLAIN
```

and inspect the `key` column.

---

# 🔴 Spring Boot Interview

## Q41. Which repository method benefits from a unique index?

```java
findByEmail(String email)
```

---

## Q42. Which repository method benefits from a composite index?

```java
findByDepartmentIdAndSalaryGreaterThan(...)
```

---

## Q43. Which annotation creates a UNIQUE constraint?

```java
@Column(unique = true)
```

---

## Q44. Why should repository queries be checked with EXPLAIN?

To confirm the database is using the expected indexes.

---

## Q45. Does JPA automatically optimize indexes?

No.

Developers must design indexes based on application queries.

---

# 🔥 Scenario-Based Questions

## Q46.

A query that took 5 ms now takes 5 seconds after the table grows from 10,000 to 10 million rows. What will you check first?

**Answer:**

- Run `EXPLAIN`
- Check whether an index is used
- Inspect `type`, `key`, `rows`, and `Extra`
- Create or adjust indexes if needed

---

## Q47.

When should you avoid creating an index?

**Answer:**

- Small tables
- Low-cardinality columns
- Rarely queried columns
- Tables with very heavy write workloads (unless necessary)

---

## Q48.

Can every query be optimized using indexes?

No.

Sometimes query rewriting, schema design, partitioning, caching, or hardware improvements are also needed.

---

## Q49.

Why do databases use B+Tree instead of Binary Search Tree?

Because B+Tree remains balanced, minimizes disk I/O, supports efficient range queries, and scales well for large datasets.

---

## Q50.

What is the first thing you do when a production query becomes slow?

**Answer:**

1. Run `EXPLAIN`
2. Analyze the execution plan
3. Check index usage
4. Optimize query or indexes
5. Measure performance again

---

# 🏆 Quick Revision

- Index → Fast Search
- B+Tree → Default MySQL Index Structure
- Clustered Index → PRIMARY KEY (InnoDB)
- Non-Clustered Index → Secondary Index
- Composite Index → Multiple Columns
- Leftmost Prefix Rule → Leading Columns Matter
- Unique Index → Prevents Duplicates
- Covering Index → No Table Lookup
- EXPLAIN → Execution Plan
- High Cardinality → Better Index Candidate
- Too Many Indexes → Slower Writes
- Always Verify → EXPLAIN