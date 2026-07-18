# 📚 Lecture 9 - Index Optimization

---

# 🎯 What is Index Optimization?

Index Optimization means

Creating the right indexes

↓

Removing unnecessary indexes

↓

Writing index-friendly queries

↓

Reducing query execution time.

Goal

Fast Read

+

Reasonable Write Performance

---

# Why Optimization Matters?

Suppose

Employee Table

10 Million Rows

Query

```sql
SELECT *
FROM employee
WHERE email='abc@gmail.com';
```

Without Index

↓

10 Million Rows Scan

↓

Slow

----------------------------

With Index

↓

1 Row Lookup

↓

Milliseconds

---

# Rule 1

Index Frequently Searched Columns

Good Examples

✔ email

✔ username

✔ account_number

✔ product_id

✔ order_id

Bad Examples

❌ description

❌ comments

❌ biography

Large text columns are rarely good index candidates.

---

# Rule 2

Index WHERE Columns

Example

```sql
SELECT *
FROM orders
WHERE customer_id=10;
```

Good

```sql
CREATE INDEX idx_customer
ON orders(customer_id);
```

---

# Rule 3

Index JOIN Columns

Without Index

```sql
SELECT *
FROM employee e
JOIN department d
ON e.department_id=d.id;
```

Database scans many rows.

Better

```sql
CREATE INDEX idx_department
ON employee(department_id);
```

JOIN becomes much faster.

---

# Rule 4

Index ORDER BY Columns

Query

```sql
SELECT *
FROM employee
ORDER BY salary;
```

Good

```sql
CREATE INDEX idx_salary
ON employee(salary);
```

Sorting becomes faster.

---

# Rule 5

Index GROUP BY Columns

Example

```sql
SELECT department_id,

COUNT(*)

FROM employee

GROUP BY department_id;
```

Index

```sql
department_id
```

helps grouping.

---

# Rule 6

Avoid Too Many Indexes

Suppose

Employee Table

10 Indexes

Every INSERT

↓

Update 10 Indexes

Every UPDATE

↓

Update 10 Indexes

Performance decreases.

Remember

Reads become faster

Writes become slower.

---

# Rule 7

Avoid Duplicate Indexes

Bad

```sql
INDEX(email)

INDEX(email)
```

Waste of memory.

Bad

```sql
INDEX(department_id)

INDEX(department_id,salary)
```

The first index may be unnecessary if the composite index already satisfies your query patterns.

Always review before creating indexes.

---

# Rule 8

Don't Index Low-Cardinality Columns

What is Cardinality?

Number of unique values.

Example

Gender

```
Male

Female
```

Only two values.

Poor Index Candidate.

Example

Status

```
Active

Inactive
```

Poor candidate unless used with other selective columns in a composite index.

Better Candidate

Email

Millions of unique values.

Excellent.

---

# Rule 9

Use Composite Index Carefully

Instead of

```sql
INDEX(customer_id)

INDEX(order_date)
```

Often Better

```sql
INDEX(customer_id,order_date)
```

If your application frequently filters by both columns together.

---

# Rule 10

Always Use EXPLAIN

Never assume.

Verify.

```sql
EXPLAIN

SELECT *

FROM employee

WHERE email='abc@gmail.com';
```

Check

✔ key

✔ rows

✔ type

✔ Extra

---

# Rule 11

Avoid Functions on Indexed Columns

Bad

```sql
SELECT *
FROM employee
WHERE UPPER(email)='ABC@GMAIL.COM';
```

Many databases cannot use a normal index efficiently here.

Better

```sql
SELECT *
FROM employee
WHERE email='abc@gmail.com';
```

If case-insensitive searching is required, consider appropriate collations or functional indexes (where supported).

---

# Rule 12

Avoid Leading Wildcards

Bad

```sql
SELECT *
FROM employee
WHERE name LIKE '%rahul';
```

Leading wildcard

↓

Usually prevents efficient B+Tree index usage.

Better

```sql
WHERE name LIKE 'rahul%';
```

Index can usually be used.

---

# Rule 13

Monitor Slow Queries

Production servers

↓

Enable Slow Query Log

↓

Find expensive SQL

↓

Optimize

↓

Repeat

Optimization is an ongoing process.

---

# Spring Boot Example

Repository

```java
findByDepartmentIdAndSalaryGreaterThan(
Long departmentId,
BigDecimal salary
);
```

Perfect Composite Index

```sql
(department_id,salary)
```

Repository

```java
findByEmail(String email);
```

Unique Index

```sql
(email)
```

Repository

```java
findAllByOrderBySalaryAsc();
```

Index

```sql
(salary)
```

---

# Real World Examples

Amazon

(category_id,price)

----------------------------

Bank

(account_number)

----------------------------

Hospital

(patient_id)

----------------------------

ERP

(student_id)

----------------------------

Instagram

(username)

---

# Advantages

✔ Faster Search

✔ Faster JOIN

✔ Faster ORDER BY

✔ Faster GROUP BY

✔ Better User Experience

---

# Disadvantages

❌ More Storage

❌ Slower INSERT

❌ Slower UPDATE

❌ Slower DELETE

❌ Index Maintenance Cost

---

# Best Practices

✔ Index columns used frequently.

✔ Keep indexes narrow.

✔ Use Composite Index when query patterns justify it.

✔ Check execution plans regularly.

✔ Remove unused indexes.

---

# Common Mistakes

❌ Indexing every column.

❌ Ignoring write performance.

❌ Never using EXPLAIN.

❌ Wrong column order.

❌ Duplicate indexes.

---

# Production Checklist

Before Creating an Index

□ Is this query slow?

□ Is this query executed frequently?

□ Does EXPLAIN show Full Table Scan?

□ Is column selective?

□ Is composite index better?

□ Will writes increase significantly?

If most answers are YES,

Create the index.

---

# Interview Questions

Q1. When should you create an index?

Q2. Why are too many indexes harmful?

Q3. What is Cardinality?

Q4. Should Gender be indexed?

Usually No.

Q5. Why avoid functions on indexed columns?

Q6. Why avoid leading wildcard?

Q7. Why use EXPLAIN?

Q8. Difference between read optimization and write optimization?

---

# 📌 Summary

Good Index

↓

Frequently Queried Column

↓

High Cardinality

↓

Proper Column Order

↓

Verified with EXPLAIN

↓

Fast Queries

↓

Better Production Performance