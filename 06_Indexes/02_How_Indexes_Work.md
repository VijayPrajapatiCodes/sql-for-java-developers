# 📚 Lecture 2 - How Indexes Work Internally

---

# 🎯 Before Understanding Indexes

Suppose Employee table contains

10,00,000 Rows

You execute

```sql
SELECT *
FROM employee
WHERE id=856234;
```

Question

How will MySQL find this row?

There are two possibilities.

1.

Read every row.

OR

2.

Jump directly.

Index allows Option 2.

---

# Without Index

Employee Table

+------+-------+
| ID   | Name  |
+------+-------+
|1     |Aman   |
|2     |Neha   |
|3     |Rahul  |
|4     |Rohit  |
|5     |Vijay  |
...
|856234|Ankit  |
+------+-------+

Searching

WHERE id=856234

Database starts

↓

Row1

↓

Not Match

↓

Row2

↓

Not Match

↓

Row3

↓

...

↓

856234

↓

Found

This is called

FULL TABLE SCAN

---

# Time Complexity

Rows

10

↓

10 Comparisons

Rows

1000

↓

1000 Comparisons

Rows

10 Lakh

↓

10 Lakh Comparisons

Time Complexity

O(n)

Means

More Data

↓

More Time

---

# With Index

Database first searches

INDEX

Instead of

TABLE

Visualization

Employee Index

1

2

3

4

5

...

856234

↓

Pointer

↓

Actual Row

Database doesn't check every row.

It directly reaches the required record.

---

# What is a Pointer?

An Index does NOT store the complete row.

It stores

Search Key

+

Location of Row

Example

Index

+-----------+----------+
| Email     | Pointer  |
+-----------+----------+
|a@gmail.com| Row 12   |
|b@gmail.com| Row 48   |
|c@gmail.com| Row 91   |
+-----------+----------+

Database

↓

Search Email

↓

Find Pointer

↓

Jump to Row

Done.

---

# Internal Flow

Query

↓

Optimizer

↓

Check Available Indexes

↓

Best Index Selected

↓

Search Index

↓

Find Pointer

↓

Read Actual Row

↓

Return Result

---

# What Does the Query Optimizer Do?

Before executing your query,

MySQL's Optimizer asks

"Is there an index available?"

If

YES

↓

Estimate Cost

↓

Choose Best Index

If

NO

↓

Full Table Scan

---

# Example

```sql
SELECT *
FROM employee
WHERE email='rahul@gmail.com';
```

Optimizer checks

Is email indexed?

YES

↓

Use Index

NO

↓

Table Scan

---

# Binary Search Concept

Imagine numbers

10

20

30

40

50

60

70

80

90

Searching

70

Without Binary Search

10

20

30

40

50

60

70

7 Comparisons

Binary Search

Middle

↓

50

70 > 50

Go Right

Middle

↓

70

Found

Only

2 Comparisons

Indexes use tree-based structures (such as B-Tree), which provide search efficiency similar to logarithmic search rather than scanning every row.

---

# Why Not Store Data Sorted?

Many beginners ask

"Why not simply sort the table?"

Because

New Rows

Update

Delete

Happen Continuously.

Sorting entire table again would be extremely expensive.

Indexes solve this problem efficiently.

---

# Example

Employee

+------+-------+
| ID   | Name  |
+------+-------+
|4     |Vijay  |
|1     |Aman   |
|7     |Neha   |
|2     |Rahul  |
+------+-------+

Index

1

↓

2

↓

4

↓

7

Table remains unchanged.

Index keeps searchable structure separately.

---

# Primary Key Index

When you create

```sql
PRIMARY KEY(id)
```

MySQL automatically creates an index.

Example

```sql
CREATE TABLE employee
(
id INT PRIMARY KEY,
name VARCHAR(100)
);
```

No need to manually create an index on id.

---

# Secondary Index

Example

```sql
CREATE INDEX idx_email
ON employee(email);
```

Now

Email

also becomes searchable.

---

# Why Searching Becomes Fast?

Without Index

↓

Read Every Row

With Index

↓

Read Tiny Index

↓

Jump To Data

Much Less Work

---

# Spring Boot Example

Repository

```java
Employee findByEmail(String email);
```

SQL Generated

```sql
SELECT *
FROM employee
WHERE email=?;
```

If email has an index

↓

Fast Query

Else

↓

Slow Query

---

# Real World Examples

Amazon

Search Product ID

↓

Indexed

----------------------

Instagram

Search Username

↓

Indexed

----------------------

Bank

Account Number

↓

Indexed

----------------------

Hospital

Patient ID

↓

Indexed

----------------------

College ERP

Roll Number

↓

Indexed

---

# Best Practices

✔ Index frequently searched columns.

✔ Use indexes for JOIN columns.

✔ Keep indexes selective.

✔ Use EXPLAIN to verify index usage.

---

# Common Mistakes

❌ Thinking every query uses an index.

❌ Creating indexes on every column.

❌ Ignoring the optimizer.

❌ Forgetting index maintenance costs.

---

# Interview Questions

Q1. How does an index work internally?

Q2. What is a pointer in an index?

Q3. Does an index store the complete row?

Answer

Usually no.

It stores the indexed key and information that helps locate the row.

Q4. What is Full Table Scan?

Q5. What does the Optimizer do?

Q6. Why is an index faster?

Q7. Does PRIMARY KEY create an index automatically?

Yes.

---

# Summary

Query

↓

Optimizer

↓

Index Available?

↓

YES

↓

Search Index

↓

Find Pointer

↓

Read Row

↓

Return Result

----------------------------

No Index

↓

Read Every Row

↓

Slow Query