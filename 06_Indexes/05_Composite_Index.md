# 📚 Lecture 5 - Composite Index (Multi-Column Index)

---

# 🎯 What is a Composite Index?

A Composite Index is an index created on two or more columns.

Instead of indexing only one column,

Database indexes multiple columns together.

Example

Employee

+----+-----------+--------+
|ID  |Department |Salary  |
+----+-----------+--------+

Composite Index

(Department, Salary)

---

# Syntax

```sql
CREATE INDEX idx_department_salary
ON employee(department_id, salary);
```

This creates ONE index.

Not two indexes.

---

# Why Composite Index?

Suppose your application runs this query thousands of times.

```sql
SELECT *
FROM employee
WHERE department_id = 101
AND salary > 60000;
```

If only

department_id

is indexed,

database still scans employees of that department.

If only

salary

is indexed,

database scans everyone earning above 60000.

Composite Index

↓

Directly narrows both conditions.

Much Faster.

---

# Visualization

Without Composite Index

Department

↓

Find Employees

↓

Check Salary

↓

Return Rows

Many comparisons.

--------------------------

With Composite Index

Department

+

Salary

↓

Direct Search

↓

Return Rows

Very Few Comparisons.

---

# Example Table

Employee

+----+--------+---------------+--------+
|ID  |Name    |Department_ID  |Salary  |
+----+--------+---------------+--------+
|1   |Vijay   |101            |50000   |
|2   |Rahul   |101            |70000   |
|3   |Neha    |102            |80000   |
|4   |Aman    |102            |60000   |
|5   |Rohit   |103            |90000   |
+----+--------+---------------+--------+

Composite Index

(department_id, salary)

---

# Query 1

```sql
SELECT *
FROM employee
WHERE department_id = 101;
```

Uses Composite Index

✔ YES

---

# Query 2

```sql
SELECT *
FROM employee
WHERE department_id = 101
AND salary > 60000;
```

Uses Composite Index

✔ YES

---

# Query 3

```sql
SELECT *
FROM employee
WHERE salary > 60000;
```

Uses Composite Index?

❌ Usually No

Why?

Because the first column

department_id

was skipped.

This leads us to the most important concept.

---

# ⭐ Leftmost Prefix Rule

Database starts matching from the LEFTMOST column.

Example

Composite Index

(department_id, salary)

Database understands

department_id

↓

department_id + salary

But NOT

salary alone

---

# Visualization

Composite Index

```
(department_id, salary)

↓

101,50000

101,70000

102,60000

102,80000

103,90000
```

Searching

department_id = 101

↓

Easy

Searching

department_id =101

AND salary >60000

↓

Easy

Searching

salary>60000

↓

Cannot efficiently use the composite index alone.

---

# Column Order Matters

Index

```sql
(department_id, salary)
```

Good For

```sql
WHERE department_id=101
```

✔

```sql
WHERE department_id=101
AND salary>60000
```

✔

Not Ideal For

```sql
WHERE salary>60000
```

--------------------------

Now

```sql
(salary, department_id)
```

Good For

```sql
WHERE salary>60000
```

✔

```sql
WHERE salary>60000
AND department_id=101
```

✔

Different order

↓

Different performance.

---

# Composite Index vs Two Single Indexes

Option 1

```sql
INDEX(department_id)

INDEX(salary)
```

--------------------------

Option 2

```sql
INDEX(department_id, salary)
```

Composite Index is often better when queries commonly filter on both columns together.

The optimizer may also combine separate indexes in some cases, but a well-designed composite index is often more efficient.

---

# ORDER BY Example

```sql
SELECT *
FROM employee
WHERE department_id=101
ORDER BY salary;
```

Composite Index

(department_id, salary)

Database already has salary ordered within each department.

No extra sorting required.

Very Fast.

---

# Spring Boot Example

Repository

```java
List<Employee>

findByDepartmentIdAndSalaryGreaterThan(
Long departmentId,
BigDecimal salary
);
```

Generated SQL

```sql
SELECT *
FROM employee
WHERE department_id=?
AND salary>?;
```

Perfect candidate for

Composite Index

(department_id, salary)

---

# Real World Examples

Amazon

(category_id, price)

----------------------------

Bank

(branch_id, account_type)

----------------------------

Hospital

(department_id, doctor_name)

----------------------------

College ERP

(course_id, semester)

----------------------------

Instagram

(country, username)

---

# Best Practices

✔ Put the most selective or most commonly filtered leading column first, based on your query patterns.

✔ Analyze actual application queries before designing indexes.

✔ Use EXPLAIN to confirm index usage.

✔ Avoid creating duplicate composite indexes.

---

# Common Mistakes

❌ Wrong column order.

❌ Ignoring Leftmost Prefix Rule.

❌ Creating too many composite indexes.

❌ Never checking execution plans.

---

# Interview Questions

Q1. What is a Composite Index?

Q2. What is the Leftmost Prefix Rule?

Q3. Does column order matter?

Answer

Yes.

Very much.

Q4. Can

(department_id, salary)

help

WHERE salary>50000?

Usually not efficiently by itself.

Q5. Difference between Composite Index and two Single Indexes?

Q6. How many columns can a Composite Index have?

Multiple, though very wide indexes increase storage and maintenance costs.

Q7. How do you verify index usage?

Using

EXPLAIN.

---

# Comparison

| Feature | Single Index | Composite Index |
|----------|--------------|-----------------|
| Columns | One | Multiple |
| Multi-column Queries | Limited | Excellent |
| Leftmost Rule | Not Applicable | Important |
| ORDER BY Optimization | Limited | Better |
| Storage | Lower | Higher |

---

# 📌 Summary

Composite Index

↓

Multiple Columns

↓

One Index

↓

Better Multi-Column Search

↓

Column Order Matters

↓

Leftmost Prefix Rule

↓

Excellent for Production Queries