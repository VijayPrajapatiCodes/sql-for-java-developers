# 📚 Lecture 6 - Unique Index

---

# 🎯 What is a Unique Index?

A Unique Index ensures that no duplicate values exist in the indexed column.

It provides two benefits:

✔ Fast Searching

✔ Prevent Duplicate Values

---

# Real Life Example

Imagine Aadhaar Number.

Every citizen must have a unique Aadhaar Number.

Duplicate Aadhaar Numbers are not allowed.

Similarly,

Employee Email

Student Roll Number

PAN Number

Username

must be unique.

---

# Visualization

Employee Table

+----+--------+-----------------------+
|ID  |Name    |Email                  |
+----+--------+-----------------------+
|1   |Vijay   |vijay@gmail.com        |
|2   |Rahul   |rahul@gmail.com        |
|3   |Neha    |neha@gmail.com         |
+----+--------+-----------------------+

Trying to insert

rahul@gmail.com

↓

❌ Error

Duplicate Entry

---

# SQL Syntax

```sql
CREATE UNIQUE INDEX idx_email
ON employee(email);
```

Now

Duplicate email

↓

Not Allowed

---

# UNIQUE Constraint vs UNIQUE Index

Many beginners think both are different.

Actually,

UNIQUE Constraint

↓

Creates

↓

Unique Index

Automatically

Example

```sql
CREATE TABLE employee
(
id INT PRIMARY KEY,

email VARCHAR(100) UNIQUE
);
```

Database automatically creates

Unique Index

---

# Explicit Unique Index

```sql
CREATE TABLE employee
(
id INT PRIMARY KEY,

email VARCHAR(100)
);

CREATE UNIQUE INDEX idx_email
ON employee(email);
```

Both prevent duplicates.

---

# Insert Example

```sql
INSERT INTO employee
VALUES
(1,'Vijay','vijay@gmail.com');

INSERT INTO employee
VALUES
(2,'Rahul','rahul@gmail.com');
```

Works Successfully.

Now

```sql
INSERT INTO employee
VALUES
(3,'Neha','rahul@gmail.com');
```

Output

```
ERROR

Duplicate entry

'rahul@gmail.com'

for key

'idx_email'
```

---

# NULL Values

Interview Question

Can a UNIQUE Index contain NULL?

In MySQL,

Yes.

Multiple NULL values are generally allowed because NULL represents an unknown value, not an actual duplicate.

Example

```
NULL

NULL

NULL

Allowed
```

---

# Why?

Database treats

NULL

≠

NULL

This behavior is defined by SQL semantics, though details can vary across database systems.

---

# Composite Unique Index

You can create uniqueness across multiple columns.

Example

```sql
CREATE UNIQUE INDEX idx_dept_email
ON employee(department_id,email);
```

Meaning

Same Email

↓

Allowed?

Depends.

Only if

Department

is Different.

Example

|Department|Email|
|----------|------|
|101|abc@gmail.com|
|102|abc@gmail.com| ✅

But

|Department|Email|
|----------|------|
|101|abc@gmail.com|
|101|abc@gmail.com| ❌

---

# Spring Boot Example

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

Generated SQL

```sql
email

UNIQUE
```

Spring Boot automatically enforces uniqueness at the database level (when schema generation is enabled).

---

# Real World Examples

Amazon

Product SKU

↓

Unique

----------------------

Instagram

Username

↓

Unique

----------------------

Bank

Account Number

↓

Unique

----------------------

Hospital

Patient ID

↓

Unique

----------------------

College ERP

Roll Number

↓

Unique

---

# Advantages

✔ Prevents Duplicate Data

✔ Fast Searching

✔ Improves Data Integrity

✔ Excellent for Login Systems

---

# Disadvantages

❌ Slightly Slower INSERT

❌ Extra Storage

❌ Updates must also maintain the index

---

# Best Practices

✔ Email should be unique.

✔ Username should be unique.

✔ PAN Number should be unique.

✔ Aadhaar Number should be unique.

✔ Product SKU should be unique.

---

# Common Mistakes

❌ Creating a Unique Index on columns that legitimately contain duplicate values.

❌ Assuming UNIQUE means NOT NULL.

❌ Forgetting how NULL behaves in the target database.

---

# Interview Questions

Q1. What is a Unique Index?

Q2. Difference between UNIQUE Constraint and Unique Index?

Q3. Can a Unique Index improve search performance?

Yes.

Q4. Can NULL values exist in a Unique Index?

In MySQL,

Yes.

Multiple NULL values are generally allowed.

Q5. Can we create a Composite Unique Index?

Yes.

Q6. Does UNIQUE automatically create an index?

Yes, in MySQL.

Q7. Which real-world columns should have a Unique Index?

Email

Username

Account Number

PAN

Roll Number

SKU

---

# Comparison

| Feature | Normal Index | Unique Index |
|----------|--------------|--------------|
| Fast Search | ✅ | ✅ |
| Duplicate Allowed | ✅ | ❌ |
| Data Integrity | ❌ | ✅ |
| Login Systems | ❌ | ✅ |
| Email Search | Good | Excellent |

---

# 📌 Summary

Unique Index

↓

Fast Search

↓

No Duplicate Values

↓

Better Data Integrity

↓

Perfect for

Email

Username

PAN

SKU

↓

Production Ready