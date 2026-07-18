# 📚 Lecture 7 - Covering Index

---

# 🎯 What is a Covering Index?

A Covering Index is an index that contains all the columns required to answer a query.

Because everything is already available in the index,

Database does NOT need to access the actual table.

---

# Why is it called "Covering"?

Because

The Index

"Covers"

The entire query.

Everything needed is already inside the index.

---

# Normal Query Execution

Suppose

```sql
SELECT name
FROM employee
WHERE email='rahul@gmail.com';
```

Index

↓

Find Email

↓

Primary Key

↓

Go To Table

↓

Read Name

↓

Return Result

Table access required.

---

# Covering Index Execution

Suppose Index

```
(email, name)
```

Now

```sql
SELECT name
FROM employee
WHERE email='rahul@gmail.com';
```

Database

↓

Index

↓

Email Found

↓

Name Already Inside Index

↓

Return Result

Table never accessed.

---

# Visualization

Without Covering Index

```
Query

↓

Index

↓

Primary Key

↓

Employee Table

↓

Return Data
```

With Covering Index

```
Query

↓

Index

↓

Return Data

Done
```

---

# SQL Example

Employee

```text
ID

Name

Email

Salary
```

Create Index

```sql
CREATE INDEX idx_email_name
ON employee(email,name);
```

Query

```sql
SELECT name
FROM employee
WHERE email='rahul@gmail.com';
```

Everything exists inside index.

No table lookup.

---

# Another Example

Index

```sql
(department_id,salary)
```

Query

```sql
SELECT department_id,salary

FROM employee

WHERE department_id=101;
```

Database reads only the index.

Table access avoided.

---

# When is it NOT Covering?

Suppose

Index

```sql
(email)
```

Query

```sql
SELECT salary
FROM employee
WHERE email='rahul@gmail.com';
```

Salary is NOT inside index.

Database

↓

Index

↓

Primary Key

↓

Employee Table

↓

Salary

Not a Covering Index.

---

# Internal Working

Normal Index

```
Index

↓

Primary Key

↓

Table

↓

Data
```

Covering Index

```
Index

↓

Data

Done
```

---

# Why is it Faster?

Disk Access

↓

Reduced

I/O

↓

Reduced

CPU Work

↓

Reduced

Performance

↓

Improved

---

# EXPLAIN

```sql
EXPLAIN

SELECT name

FROM employee

WHERE email='rahul@gmail.com';
```

Sometimes you may see

```
Using index
```

This indicates MySQL can satisfy the query using only the index (an index-only scan).

---

# Spring Boot Example

Repository

```java
List<EmployeeProjection>

findByDepartmentId(Long id);
```

Projection

```java
public interface EmployeeProjection{

String getName();

String getEmail();

}
```

Generated SQL

```sql
SELECT name,email

FROM employee

WHERE department_id=?;
```

Composite Index

```sql
(department_id,name,email)
```

Perfect Covering Index.

---

# Real World Examples

Amazon

Search Product

↓

Return

Name

Price

Rating

Composite Covering Index

--------------------------------

Bank

Search Account Number

↓

Return

Name

Balance

--------------------------------

Hospital

Search Patient ID

↓

Return

Name

Blood Group

--------------------------------

College ERP

Search Roll Number

↓

Return

Name

Semester

---

# Advantages

✔ Faster Queries

✔ Less Disk Reads

✔ Less I/O

✔ Better Performance

✔ Excellent for Reporting

---

# Disadvantages

❌ Larger Index Size

❌ Slower INSERT

❌ Slower UPDATE

❌ More Storage

---

# Best Practices

✔ Create Covering Indexes only for frequently executed queries.

✔ Keep indexes as small as possible.

✔ Verify usage using EXPLAIN.

✔ Avoid unnecessary extra columns.

---

# Common Mistakes

❌ Adding every column to an index.

❌ Never checking EXPLAIN.

❌ Assuming every composite index is a covering index.

---

# Interview Questions

Q1. What is a Covering Index?

Q2. Why is it faster?

Q3. What is an Index Only Scan?

Q4. How do you verify a Covering Index?

Answer

Using

EXPLAIN

Look for

Using index

Q5. Does every composite index become a covering index?

No.

Only if it contains all required columns for that query.

Q6. What is the main benefit?

Avoids table lookup.

---

# Comparison

| Feature | Normal Index | Covering Index |
|----------|--------------|----------------|
| Uses Table Lookup | ✅ | ❌ |
| Reads Only Index | ❌ | ✅ |
| Disk I/O | More | Less |
| Query Speed | Fast | Faster |
| Storage | Smaller | Larger |

---

# 📌 Summary

Covering Index

↓

Contains All Required Columns

↓

No Table Access

↓

Index Only Scan

↓

Less Disk I/O

↓

Very Fast Queries

↓

Excellent For Read-Heavy Systems