# 📚 Lecture 1 - Introduction to Indexes

---

# 🎯 What is an Index?

An Index is a special data structure that helps the database find data quickly without scanning the entire table.

Think of it like the index page of a book.

Without an index:

You read every page until you find the topic.

With an index:

You directly jump to the required page.

Exactly the same happens inside a database.

---

# Real Life Example

Imagine a phone book.

Without names sorted alphabetically:

Rahul's number find karne ke liye
10 lakh entries dekhni padengi.

With alphabetical order:

Directly "R" section me jaoge.

Time saved.

Database bhi isi principle par kaam karta hai.

---

# Visualization

Without Index

Employee Table

+----+--------+
| ID | Name   |
+----+--------+
|1   |Aman    |
|2   |Neha    |
|3   |Rahul   |
|4   |Vijay   |
|5   |Rohit   |
...
10,00,000 Rows

Searching

WHERE id = 999999

↓

Database

↓

Row1

↓

Row2

↓

Row3

↓

...

↓

Row999999

↓

Found

This is called

FULL TABLE SCAN

---

With Index

Employee Index

1

2

3

4

5

...

999999

↓

Database

↓

Direct Jump

↓

Row999999

↓

Found

This is called

INDEX LOOKUP

---

# Why are Indexes Needed?

Imagine a table

Employee

10 Rows

Searching

1 row

Very Fast

No problem.

Now imagine

Employee

1 Crore Rows

Searching

WHERE email='abc@gmail.com'

Without Index

↓

1 Crore Comparisons

With Index

↓

Few Comparisons

Huge Performance Improvement

---

# SQL Example

Without Index

```sql
SELECT *
FROM employee
WHERE email='rahul@gmail.com';
```

If email has no index

↓

Database checks every row.

---

With Index

```sql
CREATE INDEX idx_employee_email
ON employee(email);
```

Now

```sql
SELECT *
FROM employee
WHERE email='rahul@gmail.com';
```

Database uses the index.

Much Faster.

---

# Internal Working

Without Index

Employee Table

↓

Sequential Scan

↓

Match?

↓

Continue

↓

Found

-------------------------

With Index

Index Structure

↓

Find Key

↓

Pointer

↓

Actual Row

↓

Done

---

# Full Table Scan

Database reads

Row1

↓

Row2

↓

Row3

↓

...

↓

Last Row

Time Complexity

O(n)

---

# Index Lookup

Database searches index

↓

Finds pointer

↓

Reads row

Time Complexity

Approximately O(log n) for B-Tree indexes.

---

# Where Should We Create Indexes?

✔ Primary Keys

✔ Foreign Keys

✔ Email

✔ Username

✔ Mobile Number

✔ Frequently Searched Columns

✔ WHERE Clause Columns

✔ JOIN Columns

✔ ORDER BY Columns

✔ GROUP BY Columns (depending on workload)

---

# Where Should We Avoid Indexes?

❌ Very Small Tables

Example

10 rows

Index overhead is unnecessary.

----------------------------

❌ Columns changing frequently

Example

Salary updated every second.

Indexes must also be updated.

----------------------------

❌ Low Selectivity Columns

Example

Gender

Only

Male

Female

Searching

WHERE gender='Male'

Database may still scan many rows.

---

# Advantages

✔ Faster SELECT queries.

✔ Better JOIN performance.

✔ Faster ORDER BY.

✔ Faster GROUP BY.

✔ Faster Searching.

✔ Better Reporting.

---

# Disadvantages

Indexes are not free.

They consume:

✔ Extra Disk Space

✔ Memory

✔ Insert Time

✔ Update Time

✔ Delete Time

Because every change must also update the index.

---

# Real World Example

Amazon

Search Product by Product ID

↓

Indexed

----------------------------

Google

Search by URL

↓

Indexed

----------------------------

Bank

Account Number

↓

Indexed

----------------------------

Hospital

Patient ID

↓

Indexed

----------------------------

College

Student Roll Number

↓

Indexed

---

# Spring Boot Connection

Entity

```java
@Entity
public class Employee{

    @Id
    private Long id;

    @Column(unique=true)
    private String email;

}
```

Database

```sql
CREATE UNIQUE INDEX idx_email
ON employee(email);
```

Repository

```java
Employee findByEmail(String email);
```

Without Index

↓

Slow Search

With Index

↓

Fast Search

---

# Best Practices

✔ Index columns used in WHERE.

✔ Index JOIN columns.

✔ Index foreign keys.

✔ Keep indexes selective.

✔ Review indexes periodically.

---

# Common Mistakes

❌ Creating indexes on every column.

❌ Ignoring write performance.

❌ Creating duplicate indexes.

❌ Forgetting to analyze execution plans.

---

# Interview Questions

Q1. What is an Index?

Q2. Why do we need indexes?

Q3. What is Full Table Scan?

Q4. What is Index Lookup?

Q5. Do indexes improve INSERT?

Answer

No.

Usually they make INSERT slightly slower because the index must also be updated.

Q6. Do indexes consume storage?

Yes.

Q7. Which queries benefit the most?

SELECT queries with filtering, joins, sorting, and grouping.

---

# Summary

Index

↓

Special Data Structure

↓

Fast Searching

↓

Avoids Full Table Scan

↓

Improves SELECT Performance

↓

Consumes Extra Space

↓

Slightly Slows INSERT/UPDATE/DELETE

↓

Essential for Production Databases