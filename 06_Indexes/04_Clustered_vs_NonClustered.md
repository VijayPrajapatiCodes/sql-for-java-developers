# 📚 Lecture 4 - Clustered vs Non-Clustered Index

---

# 🎯 What is a Clustered Index?

A Clustered Index stores the actual table data in sorted order based on the indexed column.

Think of it as:

Index

+

Actual Data

Together.

In MySQL InnoDB,

The PRIMARY KEY acts as the Clustered Index.

---

# Real Life Example

Imagine a dictionary.

Words are already arranged alphabetically.

You don't need another structure.

The pages themselves are in sorted order.

This is similar to a Clustered Index.

---

# Visualization

Employee Table

Primary Key = id

```
1 → Aman

2 → Rahul

3 → Neha

4 → Vijay

5 → Rohit
```

Actual rows are physically organized according to the primary key.

---

# SQL Example

```sql
CREATE TABLE employee
(
    id INT PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10,2)
);
```

MySQL automatically creates a clustered index on `id`.

---

# Internal Working

Search

```sql
SELECT *
FROM employee
WHERE id = 4;
```

Execution

Query

↓

Clustered Index

↓

Row Found

↓

Return Data

No extra lookup required.

---

# What is a Non-Clustered Index?

A Non-Clustered Index is stored separately from the table.

It contains:

Indexed Value

+

Primary Key (or row locator)

It does NOT store the full table in sorted order.

---

# Visualization

Employee Table

```
ID   Name

1    Aman

2    Rahul

3    Neha

4    Vijay
```

Secondary Index on Email

```
Email

aman@gmail.com  → PK=1

rahul@gmail.com → PK=2

neha@gmail.com  → PK=3
```

Database first finds the primary key using the secondary index.

Then it fetches the complete row.

---

# SQL Example

```sql
CREATE INDEX idx_email
ON employee(email);
```

Now

```sql
SELECT *
FROM employee
WHERE email='rahul@gmail.com';
```

Execution

Email Index

↓

Primary Key

↓

Clustered Index

↓

Actual Row

---

# Bookmark Lookup (Primary Key Lookup)

Suppose

Secondary Index

```
rahul@gmail.com

↓

Primary Key = 2
```

Database performs another lookup.

```
PK = 2

↓

Employee Row
```

This second step is called

Bookmark Lookup

or

Primary Key Lookup.

---

# Why Only One Clustered Index?

Because table rows can only be physically ordered in one way.

Example

Sorted by

ID

OR

Email

OR

Salary

Not all simultaneously.

Therefore,

One Clustered Index only.

---

# Multiple Non-Clustered Indexes

Possible.

Example

```sql
CREATE INDEX idx_email
ON employee(email);

CREATE INDEX idx_salary
ON employee(salary);

CREATE INDEX idx_department
ON employee(department_id);
```

---

# Clustered vs Non-Clustered

| Feature | Clustered | Non-Clustered |
|----------|-----------|---------------|
| Stores Actual Data | ✅ | ❌ |
| Separate Structure | ❌ | ✅ |
| Default in MySQL | PRIMARY KEY | Secondary Index |
| Number Allowed | One | Many |
| Lookup Speed | Faster | Slightly Slower |
| Extra Lookup Needed | ❌ | ✅ |

---

# Example

Clustered Query

```sql
SELECT *
FROM employee
WHERE id = 5;
```

Direct Row Fetch.

---

Non-Clustered Query

```sql
SELECT *
FROM employee
WHERE email='abc@gmail.com';
```

Execution

Secondary Index

↓

Primary Key

↓

Actual Row

Two Steps.

---

# Spring Boot Example

Repository

```java
Employee findById(Long id);
```

Uses Clustered Index.

------------------------

```java
Employee findByEmail(String email);
```

Uses Secondary Index.

Then

↓

Primary Key Lookup.

---

# Performance

Clustered Index

↓

Excellent

Primary Key Search

----------------------------

Secondary Index

↓

Excellent

Searching

↓

Slightly Extra Cost

Because of Primary Key Lookup.

---

# Real World Examples

Amazon

Product ID

↓

Clustered

Product Name

↓

Secondary

------------------------

Bank

Account Number

↓

Clustered

Customer Email

↓

Secondary

------------------------

Hospital

Patient ID

↓

Clustered

Phone Number

↓

Secondary

------------------------

College ERP

Roll Number

↓

Clustered

Email

↓

Secondary

---

# Best Practices

✔ Choose a stable PRIMARY KEY.

✔ Keep PRIMARY KEY short.

✔ Create secondary indexes only when necessary.

✔ Avoid duplicate indexes.

---

# Common Mistakes

❌ Creating many unnecessary secondary indexes.

❌ Using large text columns as primary keys.

❌ Assuming every index stores full rows.

❌ Ignoring extra lookup cost.

---

# Interview Questions

Q1. What is a Clustered Index?

Q2. What is a Non-Clustered Index?

Q3. Why can there be only one Clustered Index?

Q4. Does PRIMARY KEY create a Clustered Index in InnoDB?

Yes.

Q5. What is a Bookmark Lookup?

Q6. Which is faster?

Clustered Index.

Q7. Can we have multiple Secondary Indexes?

Yes.

---

# SQL Server vs MySQL

| Feature | MySQL InnoDB | SQL Server |
|----------|--------------|------------|
| Clustered Index | PRIMARY KEY by default | Can be chosen explicitly |
| Secondary Index | Stores Primary Key | Stores Row Locator |
| Multiple Clustered Indexes | ❌ | ❌ |

---

# 📌 Summary

PRIMARY KEY

↓

Clustered Index

↓

Stores Actual Data

↓

Fastest Lookup

------------------------

Secondary Index

↓

Separate Structure

↓

Stores Key + Primary Key

↓

Needs One Extra Lookup

↓

Supports Fast Searches