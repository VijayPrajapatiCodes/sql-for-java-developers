# 📚 Lecture 8 - EXPLAIN (Query Execution Plan)

---

# 🎯 What is EXPLAIN?

EXPLAIN tells us

How MySQL will execute our query.

It does NOT execute the query.

Instead,

It shows the execution plan.

Think of it as

Database's roadmap.

---

# Why Use EXPLAIN?

Without EXPLAIN

↓

You only know

Query works.

-------------------------

With EXPLAIN

↓

You know

✔ Which Index is used

✔ How many rows will be scanned

✔ Whether Full Table Scan happens

✔ Whether Sorting is required

✔ Whether Temporary Tables are created

---

# Syntax

```sql
EXPLAIN
SELECT *
FROM employee
WHERE email='rahul@gmail.com';
```

Output (Example)

| id | select_type | table | type | possible_keys | key | rows | Extra |
|----|-------------|-------|------|---------------|-----|------|-------|
|1|SIMPLE|employee|ref|idx_email|idx_email|1|Using index|

---

# Understanding Every Column

## 1. id

Represents execution order.

Simple Query

```
id = 1
```

Subqueries

```
id = 2

↓

id = 1
```

Higher complexity

↓

Multiple IDs

---

## 2. select_type

Shows query type.

Examples

```
SIMPLE

PRIMARY

SUBQUERY

DERIVED

UNION
```

Most queries

↓

SIMPLE

---

## 3. table

Shows

Which table is being accessed.

Example

```
employee
```

---

## 4. type ⭐⭐⭐⭐⭐

Most Important Column.

Shows

How rows are accessed.

Best

↓

Worst

```
system

const

eq_ref

ref

range

index

ALL
```

Meaning

### const

One row

Primary Key

Fastest

--------------------

### ref

Uses Index

Multiple matching rows possible

Good

--------------------

### range

BETWEEN

>

<

IN

Excellent

--------------------

### index

Scans entire index.

Better than table scan.

--------------------

### ALL

Full Table Scan

Worst

Needs Optimization.

---

# Example

Good

```sql
EXPLAIN
SELECT *
FROM employee
WHERE id=5;
```

type

```
const
```

Excellent.

----------------------------

Bad

```sql
EXPLAIN
SELECT *
FROM employee;
```

type

```
ALL
```

Full Table Scan.

---

# 5. possible_keys

Indexes that MySQL COULD use.

Example

```
idx_email

idx_department
```

Possible

Not Guaranteed.

---

# 6. key

Actual Index Used.

Example

```
idx_email
```

If

NULL

↓

No Index Used.

---

# 7. rows

Estimated rows MySQL expects to examine.

Example

```
1
```

Excellent.

```
500000
```

Poor.

Needs optimization.

---

# 8. Extra

One of the most useful columns.

Common Values

---

Using index

Only Index Read.

Excellent.

---

Using where

Rows filtered after reading.

Normal.

---

Using temporary

Temporary table created.

Can slow queries.

---

Using filesort

Extra sorting required.

May indicate optimization opportunity.

---

Impossible WHERE

Condition can never match.

---

# Practical Example

Table

Employee

Index

```
email
```

Query

```sql
EXPLAIN

SELECT *

FROM employee

WHERE email='abc@gmail.com';
```

Output

|type|key|rows|Extra|
|----|---|----|-----|
|ref|idx_email|1|Using where|

Very Fast.

---

Another Query

```sql
EXPLAIN

SELECT *

FROM employee

ORDER BY salary;
```

Output

Extra

```
Using filesort
```

Meaning

No suitable index

Sorting required.

---

Range Query

```sql
EXPLAIN

SELECT *

FROM employee

WHERE salary BETWEEN 50000 AND 70000;
```

Output

```
type

range
```

Excellent.

---

Covering Index Example

```sql
EXPLAIN

SELECT name

FROM employee

WHERE email='abc@gmail.com';
```

Extra

```
Using index
```

No table lookup.

Very Fast.

---

# Spring Boot Example

Repository

```java
findByEmail(String email);
```

Generated SQL

```sql
SELECT *

FROM employee

WHERE email=?;
```

Run

EXPLAIN

to verify

```
idx_email
```

is actually used.

---

# Real World Examples

Amazon

Search Product

↓

Verify Index

↓

EXPLAIN

----------------------------

Bank

Account Lookup

↓

EXPLAIN

----------------------------

Hospital

Patient Search

↓

EXPLAIN

----------------------------

ERP

Student Search

↓

EXPLAIN

---

# Best Practices

✔ Always check EXPLAIN for slow queries.

✔ Avoid Full Table Scan (`ALL`) on large tables.

✔ Verify the expected index appears in the `key` column.

✔ Reduce the number of examined rows.

✔ Investigate `Using temporary` and `Using filesort` if performance is poor.

---

# Common Mistakes

❌ Never using EXPLAIN.

❌ Assuming an index is always used after creating it.

❌ Ignoring the `rows` estimate.

❌ Ignoring `Extra`.

---

# Interview Questions

Q1. What is EXPLAIN?

Q2. Does EXPLAIN execute the query?

Answer

No.

It shows the execution plan.

Q3. Which EXPLAIN column is most important?

Answer

type

key

rows

Extra

Q4. What does

ALL

mean?

Answer

Full Table Scan.

Q5. What does

Using index

mean?

Answer

Covering Index / Index Only Scan.

Q6. What does

Using filesort

mean?

Answer

Extra sorting operation.

Q7. What does

Using temporary

mean?

Answer

A temporary table is created during query execution.

---

# EXPLAIN Type Ranking

| Type | Performance |
|------|-------------|
| system | ⭐⭐⭐⭐⭐ |
| const | ⭐⭐⭐⭐⭐ |
| eq_ref | ⭐⭐⭐⭐⭐ |
| ref | ⭐⭐⭐⭐ |
| range | ⭐⭐⭐⭐ |
| index | ⭐⭐⭐ |
| ALL | ⭐ |

---

# 📌 Summary

EXPLAIN

↓

Execution Plan

↓

Check Index Usage

↓

Check Rows Examined

↓

Detect Full Table Scan

↓

Detect Filesort

↓

Detect Temporary Table

↓

Optimize Queries

↓

Essential Skill for Backend Developers